// SPDX-FileCopyrightText: 2026 Délia Cheminot <delia@cheminot.net>
// SPDX-FileContributor: Jade M.
//
// SPDX-License-Identifier: AGPL-3.0-only AND LicenseRef-Proxy AND LicenseRef-Digital-storefront-exception-1.2

import 'package:decimal/decimal.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mona/data/model/administration_route.dart';
import 'package:mona/data/model/calculator/level_uncertainty.dart';
import 'package:mona/data/model/calculator/posterior_samples.dart';
import 'package:mona/data/model/dosing_basis.dart';
import 'package:mona/data/model/ester.dart';
import 'package:mona/data/model/medication_intake.dart';
import 'package:mona/data/model/molecule.dart';
import 'package:mona/data/model/units.dart';
import 'package:mona/ui/views/levels/chart_time_axis.dart';
import 'package:mona/ui/views/levels/graph_calculator.dart';

import '../../../fixtures.dart';

void main() {
  final calculator = GraphCalculator();
  const unit = EstradiolUnit.pg_mL;

  MedicationIntake intakeAt(double day) =>
      aSimulatedInjection(day: day, dose: Decimal.fromInt(5));

  group('totalConcentrationAtTime', () {
    test('is zero before the injection', () {
      // Act
      final concentration = calculator.totalConcentrationAtTime(
          simulationDay(-1.0), [intakeAt(0.0)], unit);

      // Assert
      expect(concentration, 0.0);
    });

    test('returns zero for an empty intake list', () {
      // Act
      final concentration =
          calculator.totalConcentrationAtTime(simulationDay(2.0), [], unit);

      // Assert
      expect(concentration, 0.0);
    });

    test('sums the contribution of multiple injections', () {
      // Act
      final single = calculator.totalConcentrationAtTime(
          simulationDay(2.0), [intakeAt(0.0)], unit);
      final two = calculator.totalConcentrationAtTime(
          simulationDay(2.0), [intakeAt(0.0), intakeAt(0.0)], unit);

      // Assert
      expect(two, closeTo(2 * single, 1e-6));
    });
  });

  group('expected levels', () {
    final cases = [
      (ester: Ester.enanthate, day: 4.9913, level: 37.584),
      (ester: Ester.enanthate, day: 7.0, level: 35.467),
      (ester: Ester.valerate, day: 1.6922, level: 73.509),
      (ester: Ester.valerate, day: 7.0, level: 27.130),
      (ester: Ester.benzoate, day: 0.4919, level: 260.064),
      (ester: Ester.benzoate, day: 7.0, level: 9.669),
      (ester: Ester.cypionate, day: 3.3899, level: 24.999),
      (ester: Ester.cypionate, day: 7.0, level: 20.476),
      (ester: Ester.cypionateSuspension, day: 0.6513, level: 53.516),
      (ester: Ester.cypionateSuspension, day: 7.0, level: 29.284),
      (ester: Ester.undecylate, day: 0.25, level: 1.654),
      (ester: Ester.undecylate, day: 2.7737, level: 4.912),
      (ester: Ester.undecylate, day: 7.0, level: 4.542),
    ];

    for (final c in cases) {
      test('1 mg ${c.ester.name} is ${c.level} pg/mL on day ${c.day}', () {
        // Arrange
        final intake = aSimulatedInjection(ester: c.ester);

        // Act
        final concentration = calculator.totalConcentrationAtTime(
            simulationDay(c.day), [intake], unit);

        // Assert
        expect(concentration, closeTo(c.level, 1e-3));
      });
    }

    test('1 mg valerate is 269.852 pmol/L at its peak', () {
      // Arrange
      final intake = aSimulatedInjection(ester: Ester.valerate);

      // Act
      final concentration = calculator.totalConcentrationAtTime(
          simulationDay(1.6922), [intake], EstradiolUnit.pmol_L);

      // Assert
      expect(concentration, closeTo(269.852, 1e-3));
    });
  });

  group('generateLevelsSpots', () {
    test('returns an empty list for no intakes', () {
      // Act
      final spots = calculator.generateLevelsSpots([], unit,
          tMin: simulationDay(0.0), tMax: simulationDay(10.0));

      // Assert
      expect(spots, isEmpty);
    });

    test('produces numPoints + 1 spots', () {
      // Act
      final spots = calculator.generateLevelsSpots([intakeAt(0.0)], unit,
          tMin: simulationDay(0.0), tMax: simulationDay(10.0), numPoints: 10);

      // Assert
      expect(spots.length, 11);
    });

    test('ends sampling at tMax', () {
      // Act
      final spots = calculator.generateLevelsSpots([intakeAt(0.0)], unit,
          tMin: simulationDay(0.0), tMax: simulationDay(10.0), numPoints: 10);

      // Assert
      expect(spots.last.x, chartX(simulationDay(10.0)));
    });

    test('starts sampling at tMin', () {
      // Act
      final spots = calculator.generateLevelsSpots([intakeAt(0.0)], unit,
          tMin: simulationDay(5.0), tMax: simulationDay(10.0), numPoints: 10);

      // Assert
      expect(spots.first.x, chartX(simulationDay(5.0)));
    });

    test('a window after the injection still reflects the earlier intake', () {
      // Arrange
      final intakes = [
        aSimulatedInjection(dose: Decimal.fromInt(5), ester: Ester.valerate)
      ];

      // Act
      final spots = calculator.generateLevelsSpots(intakes, unit,
          tMin: simulationDay(5.0), tMax: simulationDay(10.0), numPoints: 10);

      // Assert
      expect(spots.every((s) => s.y > 0.0), isTrue);
    });
  });

  group('generateBandSpots', () {
    final intakes = [intakeAt(0.0)];
    final uncertainty = LevelUncertainty(intakes, posteriorSamples);

    test('returns an empty band for no intakes', () {
      // Act
      final band = calculator.generateBandSpots(
        [],
        unit,
        LevelUncertainty([], posteriorSamples),
        tMin: simulationDay(0.0),
        tMax: simulationDay(10.0),
      );

      // Assert
      expect(band.low, isEmpty);
      expect(band.high, isEmpty);
    });

    test('samples both bounds from tMin to tMax', () {
      // Act
      final band = calculator.generateBandSpots(
        intakes,
        unit,
        uncertainty,
        tMin: simulationDay(1.0),
        tMax: simulationDay(10.0),
        numPoints: 9,
      );

      // Assert
      expect(band.low.length, 10);
      expect(band.high.length, 10);
      for (var i = 0; i < 10; i++) {
        final x = chartX(simulationDay(1.0 + i));
        expect(band.low[i].x, closeTo(x, 1e-9));
        expect(band.high[i].x, closeTo(x, 1e-9));
      }
    });

    test('surrounds the level curve', () {
      // Act
      final band = calculator.generateBandSpots(
        intakes,
        unit,
        uncertainty,
        tMin: simulationDay(1.0),
        tMax: simulationDay(10.0),
        numPoints: 9,
      );
      final levels = calculator.generateLevelsSpots(
        intakes,
        unit,
        tMin: simulationDay(1.0),
        tMax: simulationDay(10.0),
        numPoints: 9,
      );

      // Assert
      for (var i = 0; i < levels.length; i++) {
        expect(band.low[i].y, lessThan(levels[i].y));
        expect(band.high[i].y, greaterThan(levels[i].y));
      }
    });

    test('scales with the calibration factor', () {
      // Act
      final band = calculator.generateBandSpots(
        intakes,
        unit,
        uncertainty,
        tMin: simulationDay(1.0),
        tMax: simulationDay(10.0),
        numPoints: 9,
      );
      final calibrated = calculator.generateBandSpots(
        intakes,
        unit,
        uncertainty,
        factor: 2.0,
        tMin: simulationDay(1.0),
        tMax: simulationDay(10.0),
        numPoints: 9,
      );

      // Assert
      expect(calibrated.low[4].y, closeTo(2 * band.low[4].y, 1e-9));
      expect(calibrated.high[4].y, closeTo(2 * band.high[4].y, 1e-9));
    });
  });

  group('generateIntakeMarkers', () {
    test('marks each simulated intake at its time, on the level curve', () {
      // Arrange
      final intakes = [intakeAt(0.0), intakeAt(7.0)];

      // Act
      final markers = calculator.generateIntakeMarkers(
        intakes,
        unit,
        tMin: simulationDay(-1.0),
        tMax: simulationDay(10.0),
      );

      // Assert
      expect(markers.map((m) => m.intake), intakes);
      expect(
        markers.map((m) => m.spot.x),
        [chartX(simulationDay(0.0)), chartX(simulationDay(7.0))],
      );
      expect(markers.first.spot.y, 0.0);
      expect(
        markers.last.spot.y,
        calculator.totalConcentrationAtTime(simulationDay(7.0), intakes, unit),
      );
    });

    test('applies the calibration factor to the marker level', () {
      // Arrange
      final intakes = [intakeAt(0.0), intakeAt(7.0)];

      // Act
      final markers = calculator.generateIntakeMarkers(
        intakes,
        unit,
        factor: 2.0,
        tMin: simulationDay(-1.0),
        tMax: simulationDay(10.0),
      );

      // Assert
      final calibrated = calculator.totalConcentrationAtTime(
        simulationDay(7.0),
        intakes,
        unit,
        factor: 2.0,
      );
      expect(markers.last.spot.y, calibrated);
    });

    test('keeps only intakes taken within the tMin/tMax range', () {
      // Arrange
      final intakes = [intakeAt(0.0), intakeAt(5.0), intakeAt(9.0)];

      // Act
      final markers = calculator.generateIntakeMarkers(
        intakes,
        unit,
        tMin: simulationDay(1.0),
        tMax: simulationDay(8.0),
      );

      // Assert
      expect(markers.map((m) => m.intake), [intakes[1]]);
    });

    test('skips intakes that are not part of the simulation', () {
      // Arrange
      final notTaken = MedicationIntake(
        takenDose: Decimal.one,
        molecule: KnownMolecules.estradiol,
        administrationRoute: AdministrationRoute.injection,
        ester: Ester.valerate,
        dosingBasis: DosingBasis.mass,
      );

      // Act
      final markers = calculator.generateIntakeMarkers(
        [notTaken],
        unit,
        tMin: simulationDay(-1.0),
        tMax: simulationDay(10.0),
      );

      // Assert
      expect(markers, isEmpty);
    });
  });

  group('generateBloodSpots', () {
    test('maps each blood test to a spot at (chartX(dateTime), level)', () {
      // Act
      final spots = calculator.generateBloodSpots([
        aBloodTest(
            dateTime: simulationDay(1.5), estradiolLevel: Decimal.parse('120'))
      ], unit, tMin: simulationDay(0.0), tMax: simulationDay(10.0));

      // Assert
      expect(
          spots.single,
          isA<FlSpot>()
              .having((s) => s.x, 'x', chartX(simulationDay(1.5)))
              .having((s) => s.y, 'y', 120.0));
    });

    test('keeps only blood tests within the tMin/tMax range', () {
      // Arrange
      final tests = [
        aBloodTest(
            dateTime: simulationDay(1.0), estradiolLevel: Decimal.parse('100')),
        aBloodTest(
            dateTime: simulationDay(5.0), estradiolLevel: Decimal.parse('200')),
        aBloodTest(
            dateTime: simulationDay(9.0), estradiolLevel: Decimal.parse('300')),
      ];

      // Act
      final spots = calculator.generateBloodSpots(tests, unit,
          tMin: simulationDay(2.0), tMax: simulationDay(8.0));

      // Assert
      expect(spots.single.y, 200.0);
    });

    test('includes blood tests exactly on the range bounds', () {
      // Arrange
      final tests = [
        aBloodTest(
            dateTime: simulationDay(2.0), estradiolLevel: Decimal.parse('100')),
        aBloodTest(
            dateTime: simulationDay(8.0), estradiolLevel: Decimal.parse('300')),
      ];

      // Act
      final spots = calculator.generateBloodSpots(tests, unit,
          tMin: simulationDay(2.0), tMax: simulationDay(8.0));

      // Assert
      expect(spots.length, 2);
    });
  });

  group('comparisonAt', () {
    final bloodTests = [
      aBloodTest(
          dateTime: simulationDay(1.0), estradiolLevel: Decimal.parse('200')),
      aBloodTest(
          dateTime: simulationDay(4.5),
          estradiolLevel: Decimal.parse('5'),
          estradiolComparison: ValueComparison.below),
    ];

    final cases = [
      (day: 4.5, expected: ValueComparison.below),
      (day: 2.0, expected: ValueComparison.equal),
    ];

    for (final c in cases) {
      test('on day ${c.day} is ${c.expected.name}', () {
        // Act
        final comparison =
            bloodTests.comparisonAt(chartX(simulationDay(c.day)));

        // Assert
        expect(comparison, c.expected);
      });
    }
  });
}
