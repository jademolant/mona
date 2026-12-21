// SPDX-FileCopyrightText: 2026 Jade M.
//
// SPDX-License-Identifier: AGPL-3.0-only

import 'dart:convert';

import 'package:mona/data/model/medication_intake.dart';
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

/// The estradiol levels around [now], as the text the home screen widget
/// reads to draw its chart. [nowLabel] has `{}` where the level goes.
String levelsWidgetData({
  required DateTime now,
  required List<MedicationIntake> intakes,
  required EstradiolUnit unit,
  required double factor,
  required String unitName,
  required String nowLabel,
  required DecimalSeparator separator,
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
  });
}
