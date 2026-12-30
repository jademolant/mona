// SPDX-FileCopyrightText: 2026 Jade M.
//
// SPDX-License-Identifier: AGPL-3.0-only

import 'dart:convert';

import 'package:clock/clock.dart';
import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart' show TimeOfDay;
import 'package:flutter_test/flutter_test.dart';
import 'package:mona/data/model/administration_route.dart';
import 'package:mona/data/model/date.dart';
import 'package:mona/data/model/ester.dart';
import 'package:mona/data/model/intake_slot.dart';
import 'package:mona/data/model/medication_intake.dart';
import 'package:mona/data/model/scheduling_strategy.dart';
import 'package:mona/data/model/units.dart';
import 'package:mona/services/home_widget_levels.dart';
import 'package:mona/util/decimal_separator.dart';

import '../fixtures.dart';

void main() {
  final now = DateTime.utc(2026, 6, 15, 12);

  Map<String, dynamic> dataFor(List<MedicationIntake> intakes) {
    final text = levelsWidgetData(
      now: now,
      intakes: intakes,
      unit: EstradiolUnit.pg_mL,
      factor: 1,
      unitName: 'pg/mL',
      nowLabel: 'Now {}',
      separator: DecimalSeparator.comma,
    );
    return jsonDecode(text) as Map<String, dynamic>;
  }

  group('levelsWidgetData', () {
    final injection = aMedicationIntake(
      dose: Decimal.fromInt(4),
      takenDateTime: now.subtract(const Duration(days: 2)),
      administrationRoute: AdministrationRoute.injection,
      ester: Ester.valerate,
    );

    test('covers the days before and after now, one level every step', () {
      final data = dataFor([injection]);
      final levels = data['levels'] as List<dynamic>;
      final start = now.subtract(levelsWidgetPast);
      final end = now.add(levelsWidgetFuture);
      final steps = end.difference(start).inHours ~/ levelsWidgetStep.inHours;

      expect(data['start'], start.millisecondsSinceEpoch);
      expect(data['step'], levelsWidgetStep.inMilliseconds);
      expect(levels, hasLength(steps + 1));
    });

    test('has a level where the injection is acting and none before', () {
      final levels = dataFor([injection])['levels'] as List<dynamic>;
      final stepsToNow = levelsWidgetPast.inHours ~/ levelsWidgetStep.inHours;

      expect(levels[stepsToNow] as num, greaterThan(0));
      expect(levels.first as num, 0);
    });

    test('says how the level is written', () {
      final data = dataFor([injection]);

      expect(data['unit'], 'pg/mL');
      expect(data['now'], 'Now {}');
      expect(data['decimals'], isA<int>());
      expect(data['mark'], ',');
    });

    test('has no levels without intakes', () {
      expect(dataFor([])['levels'], isEmpty);
    });

    test('says when the next injection is, and what it leads to', () {
      final next = aMedicationIntake(
        dose: Decimal.fromInt(4),
        takenDateTime: now.add(const Duration(days: 3)),
        administrationRoute: AdministrationRoute.injection,
        ester: Ester.valerate,
      );
      final text = levelsWidgetData(
        now: now,
        intakes: [injection],
        unit: EstradiolUnit.pg_mL,
        factor: 1,
        unitName: 'pg/mL',
        nowLabel: 'Now {}',
        separator: DecimalSeparator.point,
        nextInjection: next,
      );
      final data = jsonDecode(text) as Map<String, dynamic>;

      final levels = data['levels'] as List<dynamic>;
      final forecast = data['forecast'] as List<dynamic>;
      final untilNext = levelsWidgetPast + const Duration(days: 3);
      final stepsToNext = untilNext.inHours ~/ levelsWidgetStep.inHours;
      final twoDaysLater = stepsToNext + 48 ~/ levelsWidgetStep.inHours;

      expect(
        data['nextInjection'],
        next.takenDateTime!.millisecondsSinceEpoch,
      );
      expect(forecast, hasLength(levels.length));
      expect(forecast[stepsToNext], closeTo(levels[stepsToNext] as num, 1e-9));
      expect(
        forecast[twoDaysLater] as num,
        greaterThan(levels[twoDaysLater] as num),
      );
    });

    test('has no forecast without a next injection', () {
      final data = dataFor([injection]);

      expect(data.containsKey('nextInjection'), isFalse);
      expect(data.containsKey('forecast'), isFalse);
    });
  });

  group('nextScheduledInjection', () {
    // A morning: midday is still to come.
    final morning = DateTime(2026, 6, 15, 9);

    IntakeSlot slot(
      ScheduleStatus status,
      Date date, {
      AdministrationRoute route = AdministrationRoute.injection,
      Ester? ester = Ester.valerate,
      SchedulingStrategy? scheduling,
      Date? startDate,
    }) {
      return IntakeSlot(
        schedule: aMedicationSchedule(
          scheduling: scheduling,
          startDate: startDate,
          administrationRoute: route,
          ester: ester,
          dose: Decimal.fromInt(4),
        ),
        status: status,
        date: date,
      );
    }

    Date inDays(int days) => Date.today().add(Duration(days: days));

    DateTime? momentOf(List<IntakeSlot> slots) {
      return nextScheduledInjection(slots)?.takenDateTime;
    }

    test('is the soonest injection still to come, at midday', () {
      withClock(Clock.fixed(morning), () {
        final slots = [
          slot(ScheduleStatus.upcoming, inDays(5)),
          slot(ScheduleStatus.upcoming, inDays(2)),
        ];

        expect(momentOf(slots), inDays(2).toDateTime().toUtc());
      });
    });

    test('is the intake the schedule asks for, as if taken', () {
      withClock(Clock.fixed(morning), () {
        final slots = [slot(ScheduleStatus.upcoming, inDays(2))];
        final next = nextScheduledInjection(slots)!;

        expect(next.takenDose, Decimal.fromInt(4));
        expect(next.ester, Ester.valerate);
        expect(next.isTaken, isTrue);
        expect(isStillToCome(next), isTrue);
        expect(isStillToCome(aMedicationIntake()), isFalse);
      });
    });

    test('ignores what is not injected', () {
      withClock(Clock.fixed(morning), () {
        const oral = AdministrationRoute.oral;
        final slots = [
          slot(ScheduleStatus.upcoming, inDays(1), route: oral),
          slot(ScheduleStatus.upcoming, inDays(4)),
        ];

        expect(momentOf(slots), inDays(4).toDateTime().toUtc());
      });
    });

    test('ignores an injection whose level is not simulated', () {
      withClock(Clock.fixed(morning), () {
        final slots = [slot(ScheduleStatus.upcoming, inDays(1), ester: null)];

        expect(nextScheduledInjection(slots), isNull);
      });
    });

    test('is today for a late one counted from the last intake', () {
      withClock(Clock.fixed(morning), () {
        const everyFiveDays = DynamicIntervalSchedule(intervalDays: 5);
        final slots = [
          slot(
            ScheduleStatus.overdue,
            inDays(-3),
            scheduling: everyFiveDays,
          ),
        ];

        expect(momentOf(slots), Date.today().toDateTime().toUtc());
      });
    });

    test('is the next weekday for a weekly one that was missed', () {
      withClock(Clock.fixed(morning), () {
        // The morning is a Monday.
        const onWednesdays = WeeklySchedule(daysOfWeek: [DateTime.wednesday]);
        final slots = [
          slot(
            ScheduleStatus.overdue,
            inDays(-5),
            scheduling: onWednesdays,
            startDate: inDays(-30),
          ),
        ];

        expect(momentOf(slots), inDays(2).toDateTime().toUtc());
      });
    });

    test('is the next day of a fixed interval that was missed', () {
      withClock(Clock.fixed(morning), () {
        const everyWeek = IntervalDaysSchedule(intervalDays: 7);
        final slots = [
          slot(
            ScheduleStatus.overdue,
            inDays(-3),
            scheduling: everyWeek,
            startDate: inDays(-10),
          ),
        ];

        expect(momentOf(slots), inDays(4).toDateTime().toUtc());
      });
    });

    test('is now for an injection whose moment has passed', () {
      final afternoon = DateTime(2026, 6, 15, 15);
      withClock(Clock.fixed(afternoon), () {
        final slots = [slot(ScheduleStatus.today, inDays(0))];

        expect(momentOf(slots), afternoon.toUtc());
      });
    });

    test('is nothing without a schedule that asks for one', () {
      withClock(Clock.fixed(morning), () {
        final slots = [slot(ScheduleStatus.asNeeded, inDays(0))];

        expect(nextScheduledInjection(slots), isNull);
        expect(nextScheduledInjection([]), isNull);
      });
    });
  });

  group('injectionsToCome', () {
    // A Monday morning.
    final morning = DateTime(2026, 6, 15, 9);

    Date inDays(int days) => Date.today().add(Duration(days: days));

    IntakeSlot slot(
      SchedulingStrategy scheduling,
      ScheduleStatus status,
      Date date, {
      TimeOfDay? time,
    }) {
      return IntakeSlot(
        schedule: aMedicationSchedule(
          administrationRoute: AdministrationRoute.injection,
          ester: Ester.valerate,
          scheduling: scheduling,
          startDate: inDays(-30),
        ),
        status: status,
        date: date,
        time: time,
      );
    }

    /// In how many days each injection of [slots] is, for the [days] ahead.
    List<int> daysAhead(List<IntakeSlot> slots, {int days = 14}) {
      final until = morning.add(Duration(days: days));
      final injections = injectionsToCome(slots, until: until);
      return [
        for (final injection in injections)
          injection.takenDateTime!.difference(morning.toUtc()).inDays,
      ];
    }

    const everyFiveDays = DynamicIntervalSchedule(intervalDays: 5);
    const onWednesdays = WeeklySchedule(daysOfWeek: [DateTime.wednesday]);

    test('go on from the next one, counted from it', () {
      withClock(Clock.fixed(morning), () {
        final slots = [
          slot(everyFiveDays, ScheduleStatus.upcoming, inDays(2)),
        ];

        expect(daysAhead(slots), [2, 7, 12]);
      });
    });

    test('start today when the next one is late', () {
      withClock(Clock.fixed(morning), () {
        final slots = [
          slot(everyFiveDays, ScheduleStatus.overdue, inDays(-3)),
        ];

        expect(daysAhead(slots), [0, 5, 10]);
      });
    });

    test('keep to the days of the week', () {
      withClock(Clock.fixed(morning), () {
        final slots = [
          slot(onWednesdays, ScheduleStatus.overdue, inDays(-5)),
        ];

        expect(daysAhead(slots, days: 20), [2, 9, 16]);
      });
    });

    test('are those of every schedule, in order', () {
      withClock(Clock.fixed(morning), () {
        final slots = [
          slot(everyFiveDays, ScheduleStatus.upcoming, inDays(4)),
          slot(onWednesdays, ScheduleStatus.upcoming, inDays(2)),
        ];

        expect(daysAhead(slots, days: 10), [2, 4, 9, 9]);
      });
    });

    test('are not repeated for a daily one missed yesterday', () {
      withClock(Clock.fixed(morning), () {
        const time = TimeOfDay(hour: 20, minute: 0);
        const daily = DailySchedule(intakeTimes: [time]);
        final slots = [
          slot(daily, ScheduleStatus.today, inDays(0), time: time),
          slot(daily, ScheduleStatus.overdue, inDays(-1), time: time),
        ];

        expect(daysAhead(slots, days: 3), [0, 1, 2]);
      });
    });

    test('are the next one alone without an end', () {
      withClock(Clock.fixed(morning), () {
        final slots = [
          slot(everyFiveDays, ScheduleStatus.upcoming, inDays(2)),
        ];

        expect(injectionsToCome(slots), hasLength(1));
      });
    });

    test('have the next one even if it comes after the end', () {
      withClock(Clock.fixed(morning), () {
        final slots = [
          slot(everyFiveDays, ScheduleStatus.upcoming, inDays(4)),
        ];

        expect(daysAhead(slots, days: 1), [4]);
      });
    });
  });

  group('withNextInjection', () {
    final taken = aMedicationIntake(takenDateTime: now);

    test('adds the next injection to the intakes', () {
      final next = aMedicationIntake(
        takenDateTime: now.add(const Duration(days: 1)),
      );

      expect(withNextInjection([taken], next), [taken, next]);
    });

    test('is the intakes alone without one', () {
      expect(withNextInjection([taken], null), [taken]);
    });
  });
}
