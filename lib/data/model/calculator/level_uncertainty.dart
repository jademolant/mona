// SPDX-FileCopyrightText: 2026 Jade M.
//
// SPDX-License-Identifier: AGPL-3.0-only

import 'package:mona/data/model/calculator/hormone_simulation.dart';
import 'package:mona/data/model/calculator/intake_params.dart';
import 'package:mona/data/model/calculator/posterior_samples.dart';
import 'package:mona/data/model/hormone.dart';
import 'package:mona/data/model/medication_intake.dart';

/// How far below and above a level the plausible levels reach, as shares of
/// that level: (low: 0.8, high: 1.3) reads "from 20% less to 30% more".
typedef RelativeBand = ({double low, double high});

const RelativeBand noSpread = (low: 1.0, high: 1.0);

/// How uncertain the simulated levels are, given how uncertain the fitted
/// parameters are.
///
/// Each sample simulates the same intakes with another plausible set of
/// parameters. The band spans the 5th to the 95th percentile of those
/// simulations, relative to their median. It says nothing about how one
/// person differs from the people the fits were made on.
///
/// Esters without samples are simulated with [defaultInjectionParams] in every
/// sample, so they add to the level but not to the spread.
class LevelUncertainty {
  static const double lowQuantile = 0.05;
  static const double highQuantile = 0.95;

  final List<HormoneSimulation> _simulations;

  LevelUncertainty(List<MedicationIntake> intakes, List<PosteriorSample> draws)
      : _simulations = _simulate(intakes, draws);

  static List<HormoneSimulation> _simulate(
    List<MedicationIntake> intakes,
    List<PosteriorSample> samples,
  ) {
    final simulations = <HormoneSimulation>[];
    for (final sample in samples) {
      final simulation = HormoneSimulation(
        intakes,
        {...defaultInjectionParams, ...sample.injections},
        patchTwiceWeekly: sample.patchTwiceWeekly,
        patchOnceWeekly: sample.patchOnceWeekly,
      );
      simulations.add(simulation);
    }
    return simulations;
  }

  RelativeBand relativeBandAt(DateTime t) {
    if (_simulations.isEmpty) return noSpread;

    final levels = <double>[];
    for (final simulation in _simulations) {
      levels.add(simulation.levelAt(Hormone.estradiol, t));
    }
    levels.sort();
    final median = _quantile(levels, 0.5);
    if (median <= 0) return noSpread;

    return (
      low: _quantile(levels, lowQuantile) / median,
      high: _quantile(levels, highQuantile) / median,
    );
  }
}

double _quantile(List<double> sorted, double quantile) =>
    sorted[((sorted.length - 1) * quantile).round()];
