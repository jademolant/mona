// SPDX-FileCopyrightText: 2026 Jade M.
//
// SPDX-License-Identifier: AGPL-3.0-only

import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mona/data/model/administration_route.dart';
import 'package:mona/data/model/calculator/calibration.dart';
import 'package:mona/data/model/ester.dart';
import 'package:mona/data/model/units.dart';
import 'package:mona/ui/views/levels/level_calibration.dart';

import '../../../fixtures.dart';

void main() {
  final injected = DateTime.utc(2026, 7, 1, 12);
  final intakes = [
    aMedicationIntake(
      dose: Decimal.fromInt(5),
      takenDateTime: injected,
      administrationRoute: AdministrationRoute.injection,
      ester: Ester.valerate,
    ),
  ];
  final low = aBloodTest(
    id: 1,
    dateTime: injected.add(const Duration(days: 2)),
    estradiolLevel: Decimal.fromInt(20),
  );
  final high = aBloodTest(
    id: 2,
    dateTime: injected.add(const Duration(days: 2)),
    estradiolLevel: Decimal.fromInt(2000),
  );
  final beforeAnyIntake = aBloodTest(
    id: 3,
    dateTime: injected.subtract(const Duration(days: 30)),
    estradiolLevel: Decimal.fromInt(268),
  );

  group('calculateFactor', () {
    test('counts every test in, whatever its age', () {
      final alone = calculateFactor([low], intakes, true);
      final both = calculateFactor([high, low], intakes, true);

      expect(alone, lessThan(1));
      expect(both, greaterThan(alone));
    });

    test('leaves out the tests switched off', () {
      final alone = calculateFactor([low], intakes, true);
      final tests = [high, low];

      expect(calculateFactor(tests, intakes, true, switchedOff: {2}), alone);
      expect(calculateFactor(tests, intakes, true, switchedOff: {1, 2}), 1);
    });

    test('is not changed by a test with no intakes before it', () {
      final alone = calculateFactor([low], intakes, true);

      expect(calculateFactor([low, beforeAnyIntake], intakes, true), alone);
    });
  });

  group('labExclusions', () {
    test('says why a test cannot calibrate the levels', () {
      final notExact = aBloodTest(
        id: 4,
        dateTime: injected.add(const Duration(days: 2)),
        estradiolLevel: Decimal.fromInt(20),
        estradiolComparison: ValueComparison.below,
      );

      expect(
        labExclusions([low, beforeAnyIntake, notExact], intakes),
        {3: LabExclusion.lowModel, 4: LabExclusion.notExact},
      );
    });
  });
}
