// SPDX-FileCopyrightText: 2026 Jade M.
//
// SPDX-License-Identifier: AGPL-3.0-only

import 'package:flutter/material.dart';
import 'package:mona/services/preferences_service.dart';
import 'package:mona/ui/widgets/dose_amount_box.dart';
import 'package:provider/provider.dart';

/// The taken amount of an injection, with the vial of its schedule and the
/// syringe it was drawn up with, both remembered between intakes.
class InjectionDoseField extends StatelessWidget {
  const InjectionDoseField({
    super.key,
    required this.mgController,
    required this.scheduleId,
    required this.syringeId,
    required this.onChanged,
    this.errorText,
  });

  final TextEditingController mgController;

  /// Null for an intake that belongs to no schedule.
  final int? scheduleId;

  /// Null when no syringe of the supplies is used.
  final int? syringeId;
  final VoidCallback onChanged;
  final String? errorText;

  @override
  Widget build(BuildContext context) {
    final preferences = context.watch<PreferencesService>();

    return DoseAmountBox(
      mgController: mgController,
      concentration: preferences.vialConcentration(scheduleId),
      tick: preferences.syringeTick(syringeId),
      separator: preferences.decimalSeparator,
      onChanged: onChanged,
      onConcentrationChanged: (typed) {
        preferences.setVialConcentration(scheduleId, typed);
      },
      onTickChanged: (typed) => preferences.setSyringeTick(syringeId, typed),
      errorText: errorText,
    );
  }
}
