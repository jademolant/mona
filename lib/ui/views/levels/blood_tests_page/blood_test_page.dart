// SPDX-FileCopyrightText: 2026 Alice Lorido "yakissa" <alice@lori.do>
// SPDX-FileCopyrightText: 2026 Délia Cheminot <delia@cheminot.net>
// SPDX-FileCopyrightText: 2026 Eva Tatarka "evant" <eva@tatarka.me>
// SPDX-FileContributor: Jade M.
//
// SPDX-License-Identifier: AGPL-3.0-only

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:m3e_core/m3e_core.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:mona/data/model/blood_test.dart';
import 'package:mona/data/model/calculator/calibration.dart';
import 'package:mona/data/model/medication_intake.dart';
import 'package:mona/data/providers/blood_test_provider.dart';
import 'package:mona/data/providers/medication_intake_provider.dart';
import 'package:mona/i18n/build_context_extensions.dart';
import 'package:mona/i18n/helpers/units_l10n.dart';
import 'package:mona/i18n/translations.g.dart';
import 'package:mona/services/preferences_service.dart';
import 'package:mona/ui/constants/dimensions.dart';
import 'package:mona/ui/extensions/estradiol_unit_precision.dart';
import 'package:mona/ui/views/levels/blood_tests_page/edit_blood_test_page.dart';
import 'package:mona/ui/views/levels/blood_tests_page/new_blood_test_page.dart';
import 'package:mona/ui/views/levels/graph_calculator.dart';
import 'package:mona/ui/views/levels/level_calibration.dart';
import 'package:mona/ui/widgets/main_page_wrapper.dart';
import 'package:mona/ui/widgets/tappable_list_tile.dart';
import 'package:provider/provider.dart';

class BloodTestPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final bloodTestProvider = context.watch<BloodTestProvider>();
    final preferences = context.watch<PreferencesService>();
    final intakes = context.watch<MedicationIntakeProvider>().intakes;

    List<BloodTest> bloodtests = bloodTestProvider.bloodTestsSortedDesc;
    final exclusions = labExclusions(bloodtests, intakes);

    return Scaffold(
      appBar: AppBar(title: Text(t.bloodTestsTitle)),
      body: Consumer<BloodTestProvider>(
          builder: (context, bloodTestProvider, child) {
        return MainPageWrapper(
          isLoading: bloodTestProvider.isLoading,
          isEmpty: bloodtests.isEmpty,
          emptyMessage: t.empty_blood_tests,
          child: M3ESegmentedList.builder(
            key: const ValueKey('bloodTestsList'),
            listPadding: EdgeInsets.only(
              left: borderPadding,
              right: borderPadding,
              top: borderPadding,
              // fab height + 2 * fab margin == 88
              bottom: 88 + MediaQuery.viewPaddingOf(context).bottom,
            ),
            padding: EdgeInsets.zero,
            itemCount: bloodtests.length,
            itemBuilder: (context, index) {
              final bloodtest = bloodtests[index];
              return _buildBloodTestTile(
                context,
                preferences,
                bloodtest,
                intakes,
                exclusions[bloodtest.id],
              );
            },
          ),
        );
      }),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).push(MaterialPageRoute<void>(
            fullscreenDialog: true,
            builder: (context) => NewBloodTestPage(),
          ));
        },
        tooltip: t.addBloodTest,
        child: Icon(Symbols.add_rounded),
      ),
    );
  }

  /// The level the intakes alone give at the time of [bloodtest]: what the
  /// calibration compares it with.
  String _simulatedLevel(
    PreferencesService preferences,
    BloodTest bloodtest,
    List<MedicationIntake> intakes,
  ) {
    final unit = preferences.estradiolUnit;
    final level = GraphCalculator().totalConcentrationAtTime(
      bloodtest.dateTime,
      intakes,
      unit,
    );
    final digits = level.toStringAsFixed(unit.decimalsToDisplay);
    final value = preferences.decimalSeparator.write(digits);
    return '${t.bloodTestSimulated} : $value ${unit.localizedName}';
  }

  String? _exclusionText(LabExclusion? exclusion) {
    return switch (exclusion) {
      LabExclusion.lowModel => t.bloodTestMissingIntakes,
      LabExclusion.notExact => t.bloodTestNotExact,
      LabExclusion.notPositive || null => null,
    };
  }

  Widget _buildBloodTestTile(
    BuildContext context,
    PreferencesService preferences,
    BloodTest bloodtest,
    List<MedicationIntake> intakes,
    LabExclusion? exclusion,
  ) {
    // Only the estradiol levels calibrate the simulation.
    final canCalibrate = bloodtest.estradiolLevels != null;
    final isEnabled = !preferences.disabledBloodTestIds.contains(bloodtest.id);
    final dateText = DateFormat.yMMMd(context.intlLanguageTag)
        .format(bloodtest.localDateTime);
    return TappableListTile(
      title: dateText,
      trailing: canCalibrate
          ? Switch(
              value: isEnabled,
              onChanged: (isEnabled) {
                preferences.setBloodTestEnabled(bloodtest.id, isEnabled);
              },
            )
          : Icon(Symbols.chevron_right_rounded),
      subtitle: [
        if (bloodtest.notes case final notes?) notes,
        if (bloodtest.estradiolLevels case final e?)
          '${t.estradiol} : ${e.displayValue} ${e.unit.localizedName}',
        if (bloodtest.testosteroneLevels case final l?)
          '${t.testosterone} : ${l.displayValue} ${l.unit.localizedName}',
        if (canCalibrate) _simulatedLevel(preferences, bloodtest, intakes),
        if (_exclusionText(exclusion) case final text?) text,
      ].join('\n'),
      onTap: () {
        Navigator.of(context).push(MaterialPageRoute<void>(
          fullscreenDialog: true,
          builder: (context) => EditBloodTestPage(bloodtest: bloodtest),
        ));
      },
    );
  }
}
