// SPDX-FileCopyrightText: 2026 Délia Cheminot <delia@cheminot.net>
// SPDX-FileContributor: Jade M.
//
// SPDX-License-Identifier: AGPL-3.0-only AND LicenseRef-Proxy AND LicenseRef-Digital-storefront-exception-1.2

import 'package:mona/util/fractional_days.dart';

final _axisOrigin = DateTime(2000);

double chartX(DateTime instant) =>
    instant.difference(_axisOrigin).inFractionalDays; // limitation: ignores DST

DateTime chartDate(double x) => _axisOrigin.add(durationFromDays(x));

/// Spacing in days between the labels of the time axis when the window is
/// short enough to tell the hours apart; null when days are labelled instead.
double? timeAxisInterval(double spanDays) {
  const maxLabels = 8;
  const hourSteps = [1, 2, 3, 6, 12];

  if (spanDays >= 3) return null;
  bool fits(int step) => spanDays * Duration.hoursPerDay / step <= maxLabels;
  final hours = hourSteps.firstWhere(fits, orElse: () => hourSteps.last);
  return hours / Duration.hoursPerDay;
}
