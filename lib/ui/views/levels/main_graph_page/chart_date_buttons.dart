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

  const ChartDateButtons({
    super.key,
    required this.startDate,
    required this.onStartDateChanged,
    required this.onReset,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        M3EButton(
          style: M3EButtonStyle.tonal,
          size: M3EButtonSize.md,
          onPressed: () => _selectDate(context),
          child:
              Text(DateFormat.yMMMd(context.intlLanguageTag).format(startDate)),
        ),
        const SizedBox(width: 8),
        M3EButton(
          style: M3EButtonStyle.filled,
          size: M3EButtonSize.md,
          decoration: M3EButtonDecoration.styleFrom(
            haptic: M3EHapticFeedback.light,
            backgroundColor: theme.colorScheme.secondary,
            foregroundColor: theme.colorScheme.onSecondary,
          ),
          onPressed: onReset,
          child: const Icon(Symbols.today_rounded),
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
