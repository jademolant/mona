// SPDX-FileCopyrightText: 2026 Jade M.
//
// SPDX-License-Identifier: AGPL-3.0-only

import 'dart:convert';

import 'package:clock/clock.dart';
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

/// The next injection the schedules ask for, as the intake it will be once
/// taken, if its level can be simulated. One without a time is due at midday,
/// and one whose moment has passed is due now, unless its schedule has days of
/// its own: then it waits for the next of them.
MedicationIntake? nextScheduledInjection(List<IntakeSlot> slots) {
  final now = clock.now();
  MedicationIntake? next;
  for (final slot in slots) {
    final day = _dayStillToCome(slot);
    if (day == null) continue;

    final time = slot.time;
    final due = time == null ? day.toDateTime() : day.toDateTimeAt(time);
    final intake = _asTaken(slot.schedule, due.isBefore(now) ? now : due);
    final route = intake.administrationRoute;
    if (route != AdministrationRoute.injection) continue;
    if (!isSimulated(intake)) continue;

    final isSooner = next == null || _isTakenBefore(intake, next);
    if (isSooner) next = intake;
  }
  return next;
}

/// [intakes] and the injection that comes next, if there is one: what the
/// levels will be made of.
List<MedicationIntake> withNextInjection(
  List<MedicationIntake> intakes,
  MedicationIntake? nextInjection,
) {
  return [...intakes, if (nextInjection != null) nextInjection];
}

/// Whether [intake] is the injection that comes next and not one taken.
bool isStillToCome(MedicationIntake intake) => intake.id == _nextInjectionId;

const int _nextInjectionId = -1;

MedicationIntake _asTaken(MedicationSchedule schedule, DateTime moment) {
  return MedicationIntake(
    id: _nextInjectionId,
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

bool _isTakenBefore(MedicationIntake intake, MedicationIntake other) {
  return intake.takenDateTime!.isBefore(other.takenDateTime!);
}

Date? _dayStillToCome(IntakeSlot slot) {
  switch (slot.status) {
    case ScheduleStatus.asNeeded:
      return null;
    case ScheduleStatus.taken:
      return _dayAfterToday(slot);
    case ScheduleStatus.overdue:
      // Days counted from the last intake wait for it to be taken.
      final waits = slot.schedule.scheduling is DynamicIntervalSchedule;
      return waits ? Date.today() : _dayAfterToday(slot);
    case ScheduleStatus.todayOverdue:
    case ScheduleStatus.todayEarly:
    case ScheduleStatus.today:
    case ScheduleStatus.upcoming:
      return slot.date.isBeforeToday ? Date.today() : slot.date;
  }
}

/// Nothing is left to take today: the next day of the schedule.
Date? _dayAfterToday(IntakeSlot slot) {
  final startDate = slot.schedule.startDate;
  final days = switch (slot.schedule.scheduling) {
    final IntervalDaysSchedule every => every.getNextDates(startDate, 2),
    final DailySchedule daily => daily.getNextDates(startDate, 2),
    final WeeklySchedule weekly => weekly.getNextDates(startDate, 2),
    final MonthlySchedule monthly => monthly.getNextDates(startDate, 2),
    DynamicIntervalSchedule() => [slot.date],
    AsNeededSchedule() => const <Date>[],
  };
  for (final day in days) {
    if (day.isAfterToday) return day;
  }
  return null;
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
