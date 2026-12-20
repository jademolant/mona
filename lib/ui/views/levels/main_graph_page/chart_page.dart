// SPDX-FileCopyrightText: 2026 Alice Lorido "yakissa" <alice@lori.do>
// SPDX-FileContributor: Délia Cheminot <delia@cheminot.net>
// SPDX-FileContributor: Jade M.
//
// SPDX-License-Identifier: AGPL-3.0-only AND LicenseRef-Proxy AND LicenseRef-Digital-storefront-exception-1.2

import 'package:clock/clock.dart';
import 'package:flutter/material.dart';

import 'package:mona/data/providers/medication_intake_provider.dart';
import 'package:mona/i18n/translations.g.dart';
import 'package:mona/ui/constants/dimensions.dart';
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

  @override
  Widget build(BuildContext context) {
    // No range is selected once the window has been pinched to another width.
    final duration = LevelDuration.values
        .where((duration) => _windowOf(duration, _viewport)
            .hasWindow(_viewport.daysBefore, _viewport.daysAfter))
        .firstOrNull;

    return LiquidGlassBottomClamp(
      child: Scaffold(
        appBar: AppBar(title: Text(t.estradiolLevelsTitle)),
        body: Consumer<MedicationIntakeProvider>(
            builder: (context, medicationIntakeProvider, child) {
          return SafeArea(
            child: MainPageWrapper(
              isLoading: medicationIntakeProvider.isLoading,
              isEmpty: medicationIntakeProvider.plottableIntakes.isEmpty,
              emptyMessage: "",
              child: Column(
                children: [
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
                      onViewportUpdate: (update) => setState(() {
                        _viewport = update(_viewport);
                      }),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(
                        top: 8.0,
                        left: borderPadding,
                        right: borderPadding,
                        bottom: 24),
                    child: ChartDateButtons(
                      startDate: chartDate(_viewport.targetX),
                      onStartDateChanged: (newTargetDate) => setState(() {
                        _viewport =
                            _viewport.withTarget(chartX(newTargetDate));
                      }),
                      onReset: () => setState(() {
                        _viewport = _viewport
                            .withTarget(chartX(clock.now()))
                            .withFittedY();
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
