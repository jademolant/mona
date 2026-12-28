// SPDX-FileCopyrightText: 2026 Délia Cheminot <delia@cheminot.net>
// SPDX-FileCopyrightText: 2026 Alice Lorido "yakissa" <alice@lori.do>
// SPDX-FileContributor: Jade M.
//
// SPDX-License-Identifier: AGPL-3.0-only AND LicenseRef-Proxy AND LicenseRef-Digital-storefront-exception-1.2

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:m3e_core/m3e_core.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:mona/i18n/build_context_extensions.dart';

class ChartDateButtons extends StatelessWidget {
  final DateTime startDate;
  final ValueChanged<DateTime> onStartDateChanged;
  final VoidCallback onReset;
  final bool uncertaintyBandEnabled;
  final ValueChanged<bool> onUncertaintyBandToggled;

  /// Smaller buttons, for when the screen is short.
  final bool compact;

  const ChartDateButtons({
    super.key,
    required this.startDate,
    required this.onStartDateChanged,
    required this.onReset,
    required this.uncertaintyBandEnabled,
    required this.onUncertaintyBandToggled,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final size = compact ? M3EButtonSize.xs : M3EButtonSize.md;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        M3EButton(
          style: M3EButtonStyle.tonal,
          size: size,
          onPressed: () => _selectDate(context),
          child:
              Text(DateFormat.yMMMd(context.intlLanguageTag).format(startDate)),
        ),
        const SizedBox(width: 8),
        M3EButton(
          style: M3EButtonStyle.filled,
          size: size,
          decoration: M3EButtonDecoration.styleFrom(
            haptic: M3EHapticFeedback.light,
            backgroundColor: theme.colorScheme.secondary,
            foregroundColor: theme.colorScheme.onSecondary,
          ),
          onPressed: onReset,
          child: const Icon(Symbols.today_rounded),
        ),
        const SizedBox(width: 8),
        // Blurred when the band is shown, sharp when it is not.
        M3EButton(
          style: uncertaintyBandEnabled
              ? M3EButtonStyle.filled
              : M3EButtonStyle.tonal,
          size: size,
          decoration: M3EButtonDecoration.styleFrom(
            haptic: M3EHapticFeedback.light,
          ),
          onPressed: () => onUncertaintyBandToggled(!uncertaintyBandEnabled),
          child: Icon(
            uncertaintyBandEnabled
                ? Symbols.blur_on_rounded
                : Symbols.blur_off_rounded,
          ),
        ),
      ],
    );
  }

  Future<void> _selectDate(BuildContext context) async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: startDate,
      firstDate: DateTime(1900),
      lastDate: DateTime(2100),
    );

    if (picked != null) {
      picked = DateTime(picked.year, picked.month, picked.day, startDate.hour,
          startDate.minute);
      onStartDateChanged(picked);
    }
  }
}
