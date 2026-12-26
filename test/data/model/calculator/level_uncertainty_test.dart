// SPDX-FileCopyrightText: 2026 Jade M.
//
// SPDX-License-Identifier: AGPL-3.0-only

import 'package:flutter_test/flutter_test.dart';
import 'package:mona/data/model/calculator/intake_params.dart';
import 'package:mona/data/model/calculator/level_uncertainty.dart';
import 'package:mona/data/model/calculator/posterior_samples.dart';
import 'package:mona/data/model/ester.dart';

import '../../../fixtures.dart';

void main() {
  final valerate = defaultInjectionParams[Ester.valerate]!;

  /// A sample whose valerate levels are [scale] times the default ones.
  PosteriorSample sampleScaledBy(double scale) => PosteriorSample(
        injections: {
          Ester.valerate: IntakeParams(
            f: valerate.f,
            auc: scale * valerate.auc,
            k1: valerate.k1,
            k2: valerate.k2,
            k3: valerate.k3,
          ),
        },
        patchTwiceWeekly: patchTwiceWeeklyParams,
        patchOnceWeekly: patchOnceWeeklyParams,
      );

  group('LevelUncertainty', () {
    test('spans the lowest to the highest of a few samples, over the median',
        () {
      // Arrange
      final uncertainty = LevelUncertainty(
        [aSimulatedInjection(ester: Ester.valerate)],
        [sampleScaledBy(2.0), sampleScaledBy(0.5), sampleScaledBy(1.0)],
      );

      // Act
      final band = uncertainty.relativeBandAt(simulationDay(2.0));

      // Assert
      expect(band.low, closeTo(0.5, 1e-9));
      expect(band.high, closeTo(2.0, 1e-9));
    });

    test('has no spread when every sample agrees', () {
      // Arrange
      final uncertainty = LevelUncertainty(
        [aSimulatedInjection(ester: Ester.valerate)],
        [sampleScaledBy(1.0), sampleScaledBy(1.0)],
      );

      // Act & Assert
      expect(uncertainty.relativeBandAt(simulationDay(2.0)), noSpread);
    });

    test('has no spread while nothing is in the blood', () {
      // Arrange
      final uncertainty = LevelUncertainty(
        [aSimulatedInjection(ester: Ester.valerate)],
        [sampleScaledBy(0.5), sampleScaledBy(2.0)],
      );

      // Act & Assert
      expect(uncertainty.relativeBandAt(simulationDay(-1.0)), noSpread);
    });

    test('has no spread without samples', () {
      // Arrange
      final uncertainty =
          LevelUncertainty([aSimulatedInjection(ester: Ester.valerate)], []);

      // Act & Assert
      expect(uncertainty.relativeBandAt(simulationDay(2.0)), noSpread);
    });

    test('an ester without samples adds no spread', () {
      // Arrange
      final uncertainty = LevelUncertainty(
        [aSimulatedInjection(ester: Ester.benzoate)],
        [sampleScaledBy(0.5), sampleScaledBy(1.0), sampleScaledBy(2.0)],
      );

      // Act
      final band = uncertainty.relativeBandAt(simulationDay(0.5));

      // Assert
      expect(band.low, closeTo(1.0, 1e-9));
      expect(band.high, closeTo(1.0, 1e-9));
    });
  });

  group('posteriorSamples', () {
    test('brackets the level of each ester they cover', () {
      for (final ester in posteriorSamples.first.injections.keys) {
        // Arrange
        final uncertainty = LevelUncertainty(
          [aSimulatedInjection(ester: ester)],
          posteriorSamples,
        );

        // Act
        final band = uncertainty.relativeBandAt(simulationDay(3.0));

        // Assert
        expect(band.low, inExclusiveRange(0.0, 1.0), reason: ester.name);
        expect(band.high, greaterThan(1.0), reason: ester.name);
      }
    });

    test('brackets the level of patches', () {
      // Arrange
      final uncertainty =
          LevelUncertainty([aSimulatedPatch(day: 0.0)], posteriorSamples);

      // Act
      final band = uncertainty.relativeBandAt(simulationDay(2.0));

      // Assert
      expect(band.low, inExclusiveRange(0.0, 1.0));
      expect(band.high, greaterThan(1.0));
    });
  });
}
