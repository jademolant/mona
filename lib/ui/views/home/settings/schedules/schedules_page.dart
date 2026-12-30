// SPDX-FileCopyrightText: 2026 Délia Cheminot <delia@cheminot.net>
// SPDX-FileContributor: Jade M.
//
// SPDX-License-Identifier: AGPL-3.0-only AND LicenseRef-Proxy AND LicenseRef-Digital-storefront-exception-1.2

import 'package:flutter/material.dart';
import 'package:m3e_core/m3e_core.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:mona/data/model/medication_schedule.dart';
import 'package:mona/data/providers/medication_schedule_provider.dart';
import 'package:mona/i18n/helpers/medication_schedule_l10n.dart';
import 'package:mona/i18n/translations.g.dart';
import 'package:mona/services/preferences_service.dart';
import 'package:mona/ui/constants/dimensions.dart';
import 'package:mona/ui/views/home/settings/schedules/edit_schedule/edit_schedule_main_info.dart';
import 'package:mona/ui/widgets/nested_navigator.dart';
import 'package:mona/ui/widgets/switch_tile.dart';
import 'package:mona/ui/widgets/tappable_list_tile.dart';
import 'package:provider/provider.dart';

import 'new_schedule_main_info_page.dart';

class SchedulesPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final medicationScheduleProvider =
        context.watch<MedicationScheduleProvider>();
    final schedules = medicationScheduleProvider.allSchedules;

    void setEnabled(MedicationSchedule schedule, bool isEnabled) {
      medicationScheduleProvider.setEnabled(schedule, isEnabled);
    }

    if (medicationScheduleProvider.isLoading) {
      return Scaffold(
        appBar: AppBar(
          title: Text(t.schedules),
        ),
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    final list = M3EReorderableSegmentedList(
      margin: EdgeInsets.zero,
      padding: EdgeInsets.zero,
      listPadding: pagePadding +
          EdgeInsets.only(bottom: MediaQuery.paddingOf(context).bottom),
      keyBuilder: (index) => ValueKey(schedules[index].id),
      onReorder: (oldIndex, newIndex) =>
          medicationScheduleProvider.reorder(oldIndex, newIndex),
      children: [
        for (final schedule in schedules)
          TappableListTile(
            title: schedule.name,
            subtitle: schedule.localizedSummaryWithFrequency,
            leading: CircleAvatar(
              child: Icon(
                schedule.administrationRoute.icon,
              ),
            ),
            trailing: Switch(
              value: medicationScheduleProvider.isEnabled(schedule),
              onChanged: (isEnabled) => setEnabled(schedule, isEnabled),
            ),
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (context) =>
                      EditScheduleMainInfoPage(schedule: schedule),
                ),
              );
            },
          ),
      ],
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(t.schedules),
      ),
      body: schedules.isEmpty
          ? SafeArea(
              child: Center(
                child: Text(t.addScheduleToGetStarted),
              ),
            )
          : Column(
              children: [
                Padding(
                  padding: pagePadding + EdgeInsets.only(bottom: borderPadding),
                  child: const _SimulationSwitches(),
                ),
                Expanded(child: list),
              ],
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).push(MaterialPageRoute<void>(
            fullscreenDialog: true,
            builder: (context) =>
                const NestedNavigator(initialPage: NewScheduleMainInfoPage()),
          ));
        },
        tooltip: t.addSchedule,
        child: Icon(Symbols.add_rounded),
      ),
    );
  }
}

/// Whether the levels are simulated with the intakes the schedules ask for.
class _SimulationSwitches extends StatelessWidget {
  const _SimulationSwitches();

  @override
  Widget build(BuildContext context) {
    final preferences = context.watch<PreferencesService>();
    final isSimulated = preferences.futureIntakeSimulated;

    return M3ESegmentedColumn(
      padding: EdgeInsets.zero,
      children: [
        SwitchTile(
          title: t.simulateFutureIntake,
          value: isSimulated,
          onChanged: preferences.setFutureIntakeSimulated,
        ),
        SwitchTile(
          title: t.simulateRecurringIntakes,
          value: preferences.recurringIntakesSimulated,
          tintEnabled: isSimulated,
          onChanged:
              isSimulated ? preferences.setRecurringIntakesSimulated : null,
        ),
      ],
    );
  }
}
