// SPDX-FileCopyrightText: 2026 Jade M.
//
// SPDX-License-Identifier: AGPL-3.0-only

import 'dart:convert';

import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mona/data/model/administration_route.dart';
import 'package:mona/data/model/ester.dart';
import 'package:mona/data/model/medication_intake.dart';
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
  });
}
