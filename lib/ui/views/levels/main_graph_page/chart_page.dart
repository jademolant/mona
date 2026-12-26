// SPDX-FileCopyrightText: 2026 Alice Lorido "yakissa" <alice@lori.do>
// SPDX-FileContributor: Délia Cheminot <delia@cheminot.net>
// SPDX-FileContributor: Jade M.
//
// SPDX-License-Identifier: AGPL-3.0-only AND LicenseRef-Proxy AND LicenseRef-Digital-storefront-exception-1.2

import 'package:clock/clock.dart';
import 'package:flutter/material.dart';

import 'package:material_symbols_icons/symbols.dart';
import 'package:mona/data/providers/medication_intake_provider.dart';
import 'package:mona/i18n/translations.g.dart';
import 'package:mona/services/preferences_service.dart';
import 'package:mona/ui/constants/dimensions.dart';
import 'package:mona/ui/views/home/settings/schedules/schedules_page.dart';
import 'package:mona/ui/views/levels/chart_time_axis.dart';
import 'package:mona/ui/views/levels/main_graph_page/chart_date_buttons.dart';
import 'package:mona/ui/views/levels/main_graph_page/chart_graph.dart';
import 'package:mona/ui/views/levels/main_graph_page/chart_range_selector.dart';
import 'package:mona/ui/views/levels/main_graph_page/chart_viewport.dart';
import 'package:mona/ui/widgets/liquid_glass_bottom_clamp.dart';
import 'package:mona/ui/widgets/main_page_wrapper.dart';
import 'package:mona/ui/widgets/minute_ticker.dart';
import 'package:provider/provider.dart';

class ChartPage extends StatefulWidget {
  @override
  State<ChartPage> createState() => _ChartPageState();
}

class _ChartPageState extends State<ChartPage> with MinuteTicker {
  ChartViewport _viewport = _windowOf(
    LevelDuration.twoWeeks,
    ChartViewport(
      targetX: chartX(clock.now().subtract(const Duration(days: 2))),
      daysBefore: 0,
      daysAfter: 0,
    ),
  );

  // The date picked in the calendar, until the chart goes back to today.
  double? _pickedX;

  @override
  Widget build(BuildContext context) {
    // No range is selected once the window has been pinched to another width.
    final duration = LevelDuration.values.where(_isShown).firstOrNull;

    final preferences = context.watch<PreferencesService>();
    // A phone held sideways is short: the chart gets all the room it can.
    final isShort = MediaQuery.orientationOf(context) == Orientation.landscape;

    return LiquidGlassBottomClamp(
      child: Scaffold(
        appBar: AppBar(
          title: Text(t.estradiolLevelsTitle),
          actions: [
            IconButton(
              icon: Icon(Symbols.event_repeat_rounded),
              tooltip: t.schedules,
              onPressed: _openSchedules,
            ),
          ],
        ),
        body: Consumer<MedicationIntakeProvider>(
            builder: (context, medicationIntakeProvider, child) {
          return SafeArea(
            child: MainPageWrapper(
              isLoading: medicationIntakeProvider.isLoading,
              isEmpty: medicationIntakeProvider.plottableIntakes.isEmpty,
              emptyMessage: "",
              child: Column(
                children: [
                  if (!isShort)
                    Padding(
                      padding: EdgeInsets.symmetric(
                          vertical: 8.0, horizontal: borderPadding),
                      child: ChartRangeSelector(
                        index: duration?.index,
                        onIndexChanged: (index) => setState(() {
                          _viewport =
                              _windowOf(LevelDuration.values[index], _viewport);
                        }),
                      ),
                    ),
                  Expanded(
                    child: MainGraph(
                      viewport: _viewport,
                      pickedX: _pickedX,
                      onViewportUpdate: (update) => setState(() {
                        _viewport = update(_viewport);
                      }),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(
                      top: isShort ? 0.0 : 8.0,
                      left: borderPadding,
                      right: borderPadding,
                      bottom: isShort ? 4.0 : 24.0,
                    ),
                    child: ChartDateButtons(
                      compact: isShort,
                      uncertaintyBandEnabled:
                          preferences.uncertaintyBandEnabled,
                      onUncertaintyBandToggled:
                          preferences.setUncertaintyBandEnabled,
                      startDate: chartDate(_viewport.targetX),
                      onStartDateChanged: (newTargetDate) => setState(() {
                        final picked = chartX(newTargetDate);
                        _pickedX = picked;
                        _viewport = _viewport.withTarget(picked);
                      }),
                      onReset: () => setState(() {
                        final now = chartX(clock.now());
                        _pickedX = null;
                        _viewport = _viewport.withTarget(now).withFittedY();
                      }),
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }

  /// The schedules say which injection the forecast counts in.
  void _openSchedules() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (context) => SchedulesPage()),
    );
  }

  bool _isShown(LevelDuration duration) {
    final window = _windowOf(duration, _viewport);
    return window.hasWindow(_viewport.daysBefore, _viewport.daysAfter);
  }

  /// The window a range shows around the target, fitted to the data.
  static ChartViewport _windowOf(
      LevelDuration duration, ChartViewport viewport) {
    final (daysBefore, daysAfter) = switch (duration) {
      LevelDuration.week => (3.0, 3.0),
      LevelDuration.twoWeeks => (7.0, 6.0),
      LevelDuration.month => (15.0, 14.0),
      LevelDuration.threeMonths => (45.0, 44.0),
      LevelDuration.sixMonths => (90.0, 89.0),
      LevelDuration.year => (182.0, 182.0),
    };

    return viewport.withWindow(daysBefore, daysAfter);
  }
}
