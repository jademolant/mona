// SPDX-FileCopyrightText: 2026 Jade M.
//
// SPDX-License-Identifier: AGPL-3.0-only

import 'dart:convert';

import 'package:mona/data/model/administration_route.dart';
import 'package:mona/data/model/date.dart';
import 'package:mona/data/model/intake_slot.dart';
import 'package:mona/data/model/medication_intake.dart';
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

/// The moment of the next injection the schedules ask for, if one is still
/// to come. A late one is due today; one without a time is due at midday.
DateTime? nextScheduledInjection(List<IntakeSlot> slots) {
  DateTime? next;
  for (final slot in slots) {
    final route = slot.schedule.administrationRoute;
    if (route != AdministrationRoute.injection) continue;

    final day = _dayStillToCome(slot);
    if (day == null) continue;

    final time = slot.time;
    final moment = time == null ? day.toDateTime() : day.toDateTimeAt(time);
    if (next == null || moment.isBefore(next)) next = moment;
  }
  return next;
}

Date? _dayStillToCome(IntakeSlot slot) {
  switch (slot.status) {
    case ScheduleStatus.asNeeded:
      return null;
    case ScheduleStatus.taken:
      return _dayAfterToday(slot);
    case ScheduleStatus.overdue:
    case ScheduleStatus.todayOverdue:
    case ScheduleStatus.todayEarly:
    case ScheduleStatus.today:
    case ScheduleStatus.upcoming:
      return slot.date.isBeforeToday ? Date.today() : slot.date;
  }
}

/// Today's intake is done: the one after it is the next.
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
/// reads to draw its chart. [nowLabel] has `{}` where the level goes, and
/// [nextInjection] is marked on the curve.
String levelsWidgetData({
  required DateTime now,
  required List<MedicationIntake> intakes,
  required EstradiolUnit unit,
  required double factor,
  required String unitName,
  required String nowLabel,
  required DecimalSeparator separator,
  DateTime? nextInjection,
}) {
  final start = now.subtract(levelsWidgetPast);
  final end = now.add(levelsWidgetFuture);
  final steps = end.difference(start).inMinutes ~/ levelsWidgetStep.inMinutes;
  final spots = GraphCalculator().generateLevelsSpots(
    intakes,
    unit,
    factor: factor,
    tMin: start,
    tMax: end,
    numPoints: steps,
  );
  final levels = [
    for (final spot in spots) spot.y.isFinite ? spot.y : 0.0,
  ];

  return jsonEncode({
    'start': start.millisecondsSinceEpoch,
    'step': levelsWidgetStep.inMilliseconds,
    'levels': levels,
    'unit': unitName,
    'now': nowLabel,
    'decimals': unit.decimalsToDisplay,
    'mark': separator.mark,
    if (nextInjection != null)
      'nextInjection': nextInjection.millisecondsSinceEpoch,
  });
}
