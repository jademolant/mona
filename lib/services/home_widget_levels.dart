// SPDX-FileCopyrightText: 2026 Jade M.
//
// SPDX-License-Identifier: AGPL-3.0-only

import 'dart:convert';
import 'dart:math' as math;

import 'package:clock/clock.dart';
import 'package:collection/collection.dart';
import 'package:mona/data/model/administration_route.dart';
import 'package:mona/data/model/calculator/hormone_simulation.dart';
import 'package:mona/data/model/date.dart';
import 'package:mona/data/model/intake_slot.dart';
import 'package:mona/data/model/medication_intake.dart';
import 'package:mona/data/model/medication_schedule.dart';
import 'package:mona/data/model/scheduling_strategy.dart';
import 'package:mona/data/model/units.dart';
import 'package:mona/ui/extensions/estradiol_unit_precision.dart';
import 'package:mona/ui/views/levels/graph_calculator.dart';
import 'package:mona/util/decimal_separator.dart';

/// How far back the levels handed to the home screen widget go: a little more
/// than the days the widget draws before now.
const Duration levelsWidgetPast = Duration(days: 12);

/// How far ahead they go: the widget draws the days around the moment it is
/// looked at, which may be long after the app was last opened.
const Duration levelsWidgetFuture = Duration(days: 30);

const Duration levelsWidgetStep = Duration(hours: 3);

/// The next injection the schedules ask for, if there is one.
MedicationIntake? nextScheduledInjection(List<IntakeSlot> slots) {
  return injectionsToCome(slots).firstOrNull;
}

/// The next injection the schedules ask for and, with [until], those that
/// come after it up to then: each as the intake it will be once taken, if its
/// level can be simulated.
///
/// One without a time is due at midday, and one whose moment has passed is
/// due now, unless its schedule has days of its own: then it waits for the
/// next of them.
List<MedicationIntake> injectionsToCome(
  List<IntakeSlot> slots, {
  DateTime? until,
}) {
  final now = clock.now();
  final injections = <MedicationIntake>[];
  for (final slot in slots) {
    final time = slot.time;
    for (final day in _daysToCome(slot, until ?? now)) {
      final due = time == null ? day.toDateTime() : day.toDateTimeAt(time);
      final intake = _asTaken(slot.schedule, due.isBefore(now) ? now : due);
      final route = intake.administrationRoute;
      if (route != AdministrationRoute.injection) continue;
      if (!isSimulated(intake)) continue;

      injections.add(intake);
    }
  }
  // A stable sort: of two due at once, the first schedule goes first.
  mergeSort(injections, compare: _compareMoments);

  final next = injections.firstOrNull;
  if (next == null || until == null) return [if (next != null) next];

  final later = injections.skip(1);
  return [next, ...later.where((it) => !it.takenDateTime!.isAfter(until))];
}

/// [intakes] and the injection that comes next, if there is one: what the
/// levels will be made of.
List<MedicationIntake> withNextInjection(
  List<MedicationIntake> intakes,
  MedicationIntake? nextInjection,
) {
  return [...intakes, if (nextInjection != null) nextInjection];
}

/// Whether [intake] is an injection still to come and not one taken.
bool isStillToCome(MedicationIntake intake) => intake.id == _idToCome;

const int _idToCome = -1;

MedicationIntake _asTaken(MedicationSchedule schedule, DateTime moment) {
  return MedicationIntake(
    id: _idToCome,
    takenDose: schedule.dose,
    takenDateTime: moment.toUtc(),
    takenTimeZone: 'UTC',
    scheduleId: schedule.id,
    molecule: schedule.molecule,
    administrationRoute: schedule.administrationRoute,
    ester: schedule.ester,
    dosingBasis: schedule.dosingBasis,
  );
}

int _compareMoments(MedicationIntake a, MedicationIntake b) {
  return a.takenDateTime!.compareTo(b.takenDateTime!);
}

/// The first day still to come of [slot], whenever it is, and the days its
/// schedule goes on with up to [until].
List<Date> _daysToCome(IntakeSlot slot, DateTime until) {
  final first = _dayStillToCome(slot);
  if (first == null) return const [];

  final daysAhead = until.difference(clock.now()).inDays;
  final count = math.max(daysAhead, 0) + 2;
  final scheduling = slot.schedule.scheduling;
  final days = switch (scheduling) {
    // Each one is taken when it is due, so the next is counted from it.
    DynamicIntervalSchedule(:final intervalDays) => [
        for (var index = 0; index < count; index++)
          first.add(Duration(days: index * intervalDays)),
      ],
    _ => _ownDays(slot.schedule, count),
  };
  bool isShown(Date day) {
    return day.isAfter(first) && !day.toDateTime().isAfter(until);
  }

  return [first, ...days.where(isShown)];
}

Date? _dayStillToCome(IntakeSlot slot) {
  switch (slot.status) {
    case ScheduleStatus.asNeeded:
      return null;
    case ScheduleStatus.taken:
      return _dayAfterToday(slot);
    case ScheduleStatus.overdue:
      return switch (slot.schedule.scheduling) {
        // Days counted from the last intake wait for it to be taken.
        DynamicIntervalSchedule() => Date.today(),
        // Yesterday's intake: those of today have slots of their own.
        DailySchedule() => null,
        _ => _dayAfterToday(slot),
      };
    case ScheduleStatus.todayOverdue:
    case ScheduleStatus.todayEarly:
    case ScheduleStatus.today:
    case ScheduleStatus.upcoming:
      return slot.date.isBeforeToday ? Date.today() : slot.date;
  }
}

/// Nothing is left to take today: the next day of the schedule.
Date? _dayAfterToday(IntakeSlot slot) {
  final days = switch (slot.schedule.scheduling) {
    DynamicIntervalSchedule() => [slot.date],
    _ => _ownDays(slot.schedule, 2),
  };
  return days.where((day) => day.isAfterToday).firstOrNull;
}

/// The first [count] days from today on of a schedule that has days of its
/// own, whatever was taken.
List<Date> _ownDays(MedicationSchedule schedule, int count) {
  final startDate = schedule.startDate;
  return switch (schedule.scheduling) {
    final IntervalDaysSchedule every => every.getNextDates(startDate, count),
    final DailySchedule daily => daily.getNextDates(startDate, count),
    final WeeklySchedule weekly => weekly.getNextDates(startDate, count),
    final MonthlySchedule monthly => monthly.getNextDates(startDate, count),
    DynamicIntervalSchedule() || AsNeededSchedule() => const [],
  };
}

/// The estradiol levels around [now], as the text the home screen widget
/// reads to draw its chart. [nowLabel] has `{}` where the level goes. With a
/// [nextInjection], the levels it will lead to are given as a forecast.
String levelsWidgetData({
  required DateTime now,
  required List<MedicationIntake> intakes,
  required EstradiolUnit unit,
  required double factor,
  required String unitName,
  required String nowLabel,
  required DecimalSeparator separator,
  MedicationIntake? nextInjection,
}) {
  final start = now.subtract(levelsWidgetPast);
  final end = now.add(levelsWidgetFuture);
  final steps = end.difference(start).inMinutes ~/ levelsWidgetStep.inMinutes;

  List<double> levelsOf(List<MedicationIntake> simulated) {
    final spots = GraphCalculator().generateLevelsSpots(
      simulated,
      unit,
      factor: factor,
      tMin: start,
      tMax: end,
      numPoints: steps,
    );
    return [for (final spot in spots) spot.y.isFinite ? spot.y : 0.0];
  }

  final nextMoment = nextInjection?.takenDateTime;

  return jsonEncode({
    'start': start.millisecondsSinceEpoch,
    'step': levelsWidgetStep.inMilliseconds,
    'levels': levelsOf(intakes),
    'unit': unitName,
    'now': nowLabel,
    'decimals': unit.decimalsToDisplay,
    'mark': separator.mark,
    if (nextMoment != null) ...{
      'nextInjection': nextMoment.millisecondsSinceEpoch,
      'forecast': levelsOf(withNextInjection(intakes, nextInjection)),
    },
  });
}
