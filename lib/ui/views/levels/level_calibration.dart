// SPDX-FileCopyrightText: 2026 Alice Lorido "yakissa" <alice@lori.do>
// SPDX-FileContributor: Jade M.
//
// SPDX-License-Identifier: AGPL-3.0-only AND LicenseRef-Proxy AND LicenseRef-Digital-storefront-exception-1.2

import 'package:mona/data/model/blood_test.dart';
import 'package:mona/data/model/calculator/calibration.dart';
import 'package:mona/data/model/calculator/hormone_simulation.dart';
import 'package:mona/data/model/calculator/intake_params.dart';
import 'package:mona/data/model/hormone.dart';
import 'package:mona/data/model/medication_intake.dart';

/// What the simulated levels are multiplied by to agree with the [labs],
/// leaving out those in [switchedOff].
double calculateFactor(
  List<BloodTest> labs,
  List<MedicationIntake> intakes,
  bool doCalibration, {
  Set<int> switchedOff = const {},
}) {
  final inUse = [
    for (final lab in labs)
      if (!switchedOff.contains(lab.id)) lab,
  ];
  if (inUse.isEmpty || !doCalibration) return 1.0;

  return _calibrate(inUse, intakes).factor;
}

/// Why each of the [labs] that cannot calibrate the levels is left out, by
/// the id of the test.
Map<int, LabExclusion> labExclusions(
  List<BloodTest> labs,
  List<MedicationIntake> intakes,
) {
  return {
    for (final (lab, exclusion) in _calibrate(labs, intakes).excluded)
      lab.id: exclusion,
  };
}

RatioCalibration _calibrate(
  List<BloodTest> labs,
  List<MedicationIntake> intakes,
) {
  final simulation = HormoneSimulation(intakes, defaultInjectionParams);
  return fitRatio(
    labs,
    (t) => simulation.levelAt(Hormone.estradiol, t),
    minModel: 10.0,
  );
}
