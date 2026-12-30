// SPDX-FileCopyrightText: 2026 Délia Cheminot <delia@cheminot.net>
// SPDX-FileContributor: Lesley Caramella "vani11agirl"
// SPDX-FileContributor: Jade M.
//
// SPDX-License-Identifier: AGPL-3.0-only

import 'package:clock/clock.dart';
import 'package:decimal/decimal.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:m3e_core/m3e_core.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:mona/controllers/slots_builder.dart';
import 'package:mona/data/model/hormone.dart';
import 'package:mona/data/model/level_entry.dart';
import 'package:mona/data/model/medication_intake.dart';
import 'package:mona/data/model/units.dart';
import 'package:mona/data/providers/blood_test_provider.dart';
import 'package:mona/data/providers/medication_intake_provider.dart';
import 'package:mona/data/providers/medication_schedule_provider.dart';
import 'package:mona/i18n/build_context_extensions.dart';
import 'package:mona/i18n/helpers/units_l10n.dart';
import 'package:mona/i18n/translations.g.dart';
import 'package:mona/services/home_widget_levels.dart';
import 'package:mona/services/preferences_service.dart';
import 'package:mona/ui/constants/dimensions.dart';
import 'package:mona/ui/extensions/estradiol_unit_precision.dart';
import 'package:mona/ui/views/levels/blood_test_chart_page/blood_tests_chart_page.dart';
import 'package:mona/ui/views/levels/chart_time_axis.dart';
import 'package:mona/ui/views/levels/forecast_window.dart';
import 'package:mona/ui/views/levels/graph_calculator.dart';
import 'package:mona/ui/views/levels/level_calibration.dart';
import 'package:mona/ui/views/levels/level_entry_spots.dart';
import 'package:mona/ui/views/levels/levels_page/baby_bar_chart_graph.dart';
import 'package:mona/ui/views/levels/levels_page/baby_main_chart_graph.dart';
import 'package:mona/ui/views/levels/main_graph_page/chart_page.dart';
import 'package:mona/ui/widgets/main_page_wrapper.dart';
import 'package:mona/ui/widgets/minute_ticker.dart';
import 'package:provider/provider.dart';

class LevelsPage extends StatelessWidget {
  const LevelsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Consumer3<MedicationIntakeProvider, BloodTestProvider,
        PreferencesService>(
      builder: (context, medicationIntakeProvider, bloodTestProvider,
          preferences, child) {
        final estradiolLevel =
            bloodTestProvider.latestEstradiolLevel(preferences.estradiolUnit);
        final testosteroneLevel = bloodTestProvider
            .latestTestosteroneLevel(preferences.testosteroneUnit);
        final levelRows = [
          if (estradiolLevel != null)
            (
              hormone: Hormone.estradiol,
              label: t.estradiol,
              value: estradiolLevel.displayValue,
              unit: estradiolLevel.unit.localizedName,
              entries: bloodTestProvider.levelEntries(Hormone.estradiol,
                  preferences.estradiolUnit, preferences.testosteroneUnit),
            ),
          if (testosteroneLevel != null)
            (
              hormone: Hormone.testosterone,
              label: t.testosterone,
              value: testosteroneLevel.displayValue,
              unit: testosteroneLevel.unit.localizedName,
              entries: bloodTestProvider.levelEntries(Hormone.testosterone,
                  preferences.estradiolUnit, preferences.testosteroneUnit),
            ),
        ];

        return MainPageWrapper(
          isLoading:
              medicationIntakeProvider.isLoading || bloodTestProvider.isLoading,
          isEmpty: medicationIntakeProvider.plottableIntakes.isEmpty &&
              levelRows.isEmpty,
          emptyMessage: t.empty_levels,
          child: SingleChildScrollView(
            padding: pagePadding,
            child: Column(
              children: [
                if (medicationIntakeProvider.plottableIntakes.isNotEmpty)
                  M3ESegmentedColumn(
                    padding: const EdgeInsets.only(top: 16),
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    color: colorScheme.surface,
                    onTap: (_) => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (context) => ChartPage(),
                      ),
                    ),
                    children: const [
                      _GraphTile(),
                    ],
                  ),
                if (levelRows.isNotEmpty)
                  M3ESegmentedColumn(
                    padding: const EdgeInsets.all(16),
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    color: colorScheme.surface,
                    onTap: (index) => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (context) => BloodTestsChartPage(
                          hormone: levelRows[index].hormone,
                        ),
                      ),
                    ),
                    children: [
                      for (final row in levelRows)
                        _LevelTile(
                          label: row.label,
                          value: row.value,
                          unit: row.unit,
                          entries: row.entries,
                        ),
                    ],
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _GraphTile extends StatefulWidget {
  const _GraphTile();

  @override
  State<_GraphTile> createState() => _GraphTileState();
}

class _GraphTileState extends State<_GraphTile> with MinuteTicker {
  static const Duration _previewSpan = Duration(days: 14);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final intakeProvider = context.watch<MedicationIntakeProvider>();
    final bloodTestProvider = context.watch<BloodTestProvider>();
    final preferencesProvider = context.watch<PreferencesService>();
    final scheduleProvider = context.watch<MedicationScheduleProvider>();
    final unit = preferencesProvider.estradiolUnit;
    final separator = preferencesProvider.decimalSeparator;
    final doCalibration = preferencesProvider.calibrationEnabled;
    final intakes = intakeProvider.intakes;
    final bloodTests = bloodTestProvider.estradiolTestsSortedDesc;
    final now = clock.now();
    final factor = calculateFactor(
      bloodTests,
      intakes,
      doCalibration,
      switchedOff: preferencesProvider.disabledBloodTestIds,
    );
    final calculator = GraphCalculator();
    // After the next injection, the levels are a forecast that counts it in.
    final slots = SlotsBuilder(intakeProvider, scheduleProvider).intakeSlots();
    final nextInjection = preferencesProvider.futureIntakeSimulated
        ? nextScheduledInjection(slots)
        : null;
    final nextMoment = nextInjection?.takenDateTime;
    final simulated = withNextInjection(intakes, nextInjection);

    List<FlSpot> levels(
      List<MedicationIntake> taken,
      DateTime from,
      DateTime to,
    ) {
      return calculator.generateLevelsSpots(
        taken,
        unit,
        factor: factor,
        tMin: from,
        tMax: to,
      );
    }

    // Now sits where it does on the home screen widget: it leaves room for
    // the peak the next injection leads to.
    final nowX = chartX(now);
    final nextX = nextMoment == null ? null : chartX(nextMoment);
    double? shownUntil;
    if (nextX != null) {
      final far = now.add(levelsWidgetFuture);
      final withoutIt = levels(intakes, now, far);
      final withIt = levels(simulated, now, far);
      shownUntil = forecastShownUntil(withoutIt, withIt, nextX);
    }
    final share = nowShare(
      nowX,
      _previewSpan.inDays.toDouble(),
      nextX: nextX,
      shownUntilX: shownUntil,
    );
    final start = now.subtract(_previewSpan * share);
    final end = start.add(_previewSpan);
    final previewSpots = levels(simulated, start, end);
    final nowLevel = calculator.totalConcentrationAtTime(
      now,
      intakes,
      unit,
      factor: factor,
    );
    FlSpot? nextSpot;
    if (nextMoment != null && nextX != null && !nextMoment.isAfter(end)) {
      final nextLevel = calculator.totalConcentrationAtTime(
        nextMoment,
        simulated,
        unit,
        factor: factor,
      );
      nextSpot = FlSpot(nextX, nextLevel);
    }
    // value meaningless under 10 pg/mL
    final showPreview = previewSpots.peakY >=
        EstradiolUnit.pg_mL.convert(Decimal.fromInt(10), unit).toDouble();
    // The level is written above where now sits.
    final levelWidthFactor = (share + 0.1).clamp(0.5, 1.0);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              Icon(Symbols.trending_up_rounded, color: colorScheme.onSurface),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  t.estradiolLevelsTitle,
                  style: theme.textTheme.titleMedium,
                ),
              ),
              Icon(Symbols.chevron_right_rounded, color: colorScheme.onSurface),
            ],
          ),
        ),
        if (showPreview) ...[
          const SizedBox(height: 16),
          FractionallySizedBox(
            widthFactor: levelWidthFactor,
            alignment: Alignment.centerLeft,
            child: Align(
              alignment: Alignment.centerRight,
              child: Text.rich(
                TextSpan(
                  text: separator.write(
                    nowLevel.toStringAsFixed(unit.decimalsToDisplay),
                  ),
                  style: theme.textTheme.headlineSmall
                      ?.copyWith(color: colorScheme.tertiary),
                  children: [
                    TextSpan(
                      text: ' ${unit.localizedName}',
                      style: theme.textTheme.bodyMedium
                          ?.copyWith(color: colorScheme.tertiary),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 160,
            child: Padding(
              padding: const EdgeInsets.only(right: 16),
              child: BabyMainChartGraph(
                spots: previewSpots,
                minX: chartX(start),
                maxX: chartX(end),
                decimals: unit.decimalsToDisplay,
                separator: separator,
                nowX: nowX,
                nowY: nowLevel,
                nextSpot: nextSpot,
              ),
            ),
          ),
        ] else
          const SizedBox(height: 16),
      ],
    );
  }
}

class _LevelTile extends StatelessWidget {
  _LevelTile({
    required this.label,
    required this.value,
    required this.unit,
    required this.entries,
  }) : assert(entries.isNotEmpty, 'entries must not be empty');

  final String label;
  final String value;
  final String unit;
  final List<LevelEntry> entries;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Icon(Symbols.water_drop_rounded, color: colorScheme.onSurface),
            const SizedBox(width: 8),
            Expanded(
              child: Text(label, style: theme.textTheme.titleMedium),
            ),
            Text(
                entries.first.localDate
                    .format(DateFormat.MMMd(context.intlLanguageTag)),
                style: theme.textTheme.bodyMedium),
            const SizedBox(width: 8),
            Icon(Symbols.chevron_right_rounded, color: colorScheme.onSurface),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text.rich(
              TextSpan(
                text: value,
                style: theme.textTheme.headlineSmall,
                children: [
                  TextSpan(
                    text: ' $unit',
                    style: theme.textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
            const Spacer(),
            SizedBox(
              width: 96,
              height: 48,
              child: BabyBarChartGraph(spots: entries.lastFiveSpots()),
            ),
          ],
        ),
      ],
    );
  }
}
