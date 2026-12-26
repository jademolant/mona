// SPDX-FileCopyrightText: 2026 Jade M.
//
// SPDX-License-Identifier: AGPL-3.0-only

import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:mona/i18n/translations.g.dart';
import 'package:mona/ui/views/home/settings/schedules/schedules_page.dart';

/// Opens the schedules of the settings, from a page that shows what they lead
/// to.
class SchedulesButton extends StatelessWidget {
  const SchedulesButton({super.key});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: const Icon(Symbols.event_repeat_rounded),
      tooltip: t.schedules,
      onPressed: () {
        Navigator.of(context).push(
          MaterialPageRoute<void>(builder: (context) => SchedulesPage()),
        );
      },
    );
  }
}
