// SPDX-FileCopyrightText: 2026 Alice Lorido "yakissa" <alice@lori.do>
// SPDX-FileContributor: Délia Cheminot <delia@cheminot.net>
// SPDX-FileContributor: Lesley Caramella "vani11agirl"
// SPDX-FileContributor: Jade M.
//
// SPDX-License-Identifier: AGPL-3.0-only

import 'dart:math' as math;

import 'package:clock/clock.dart';
import 'package:decimal/decimal.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart' hide TextDirection;
import 'package:mona/controllers/slots_builder.dart';
import 'package:mona/data/model/blood_test.dart';
import 'package:mona/data/model/calculator/level_uncertainty.dart';
import 'package:mona/data/model/calculator/posterior_samples.dart';
import 'package:mona/data/model/medication_intake.dart';
import 'package:mona/data/model/units.dart';
import 'package:mona/data/providers/blood_test_provider.dart';
import 'package:mona/data/providers/medication_intake_provider.dart';
import 'package:mona/data/providers/medication_schedule_provider.dart';
import 'package:mona/i18n/build_context_extensions.dart';
import 'package:mona/i18n/helpers/molecule_l10n.dart';
import 'package:mona/i18n/helpers/placement_l10n.dart';
import 'package:mona/i18n/helpers/units_l10n.dart';
import 'package:mona/i18n/translations.g.dart';
import 'package:mona/services/home_widget_levels.dart';
import 'package:mona/services/preferences_service.dart';
import 'package:mona/ui/constants/dimensions.dart';
import 'package:mona/ui/extensions/estradiol_unit_precision.dart';
import 'package:mona/ui/views/levels/chart_time_axis.dart';
import 'package:mona/ui/views/levels/forecast_style.dart';
import 'package:mona/ui/views/levels/graph_calculator.dart';
import 'package:mona/ui/views/levels/level_calibration.dart';
import 'package:mona/ui/views/levels/main_graph_page/chart_viewport.dart';
import 'package:mona/util/decimal_separator.dart';
import 'package:provider/provider.dart';

class _ChartConstants {
  static const double maxYPadding = 1.1;
  static const int maxYClampPgMl = 50;
  static const double labelFontSize = 12;
  static const double titleFontSize = 14;
  static const double axesPadding = 8.0;
  static const double bottomReservedSize = 40;
  static const double leftReservedSize = 30;
  static const double borderWidth = 1;
  static const Duration animation = Duration(milliseconds: 150);
  static const double lineBarWidth = 3;
  static const double intakeDotRadius = 4;
  static const double intakeDotStrokeWidth = 2;
  static const double tooltipPadding = 6;
  static const double tooltipRadius = 8;
}

/// A change to apply to the viewport as it is when the change arrives.
typedef ViewportUpdate = ChartViewport Function(ChartViewport current);

class MainGraph extends StatefulWidget {
  final ChartViewport viewport;
  final ValueChanged<ViewportUpdate> onViewportUpdate;

  /// The date picked in the calendar, marked with a line of its own.
  final double? pickedX;

  const MainGraph({
    super.key,
    required this.viewport,
    required this.onViewportUpdate,
    this.pickedX,
  });

  @override
  State<MainGraph> createState() => _MainGraphState();
}

class _MainGraphState extends State<MainGraph> {
  YRange? _lastFit;
  ChartSelection? _selection;

  // Where the chart last drew the next injection.
  double? _nextX;

  // Where each finger on the chart is.
  final Map<int, Offset> _fingers = {};
  Offset? _lastFocalPoint;
  Offset? _lastFingerSpans;
  bool _zoomsX = false;
  bool _zoomsY = false;

  // A finger put down on the curve follows the level instead of panning.
  bool _isScrubbing = false;
  Offset? _downPosition;

  // What the chart last drew, for the fingers to be read against.
  ChartProjection? _projection;
  List<FlSpot> _levels = const [];

  DecimalSeparator _separator = PreferencesService.defaultDecimalSeparator;

  bool get _isGesturing => _fingers.isNotEmpty;

  /// A level with [decimals] decimals and the chosen decimal mark.
  String _fixed(double level, int decimals) {
    return _separator.write(level.toStringAsFixed(decimals));
  }

  @override
  Widget build(BuildContext context) {
    final medicationIntakeProvider = context.watch<MedicationIntakeProvider>();
    final scheduleProvider = context.watch<MedicationScheduleProvider>();
    final preferencesProvider = context.watch<PreferencesService>();
    _separator = preferencesProvider.decimalSeparator;
    final doCalibration = preferencesProvider.calibrationEnabled;
    final bloodTestProvider = context.watch<BloodTestProvider>();
    final theme = Theme.of(context);
    final unit = preferencesProvider.estradiolUnit;

    if (medicationIntakeProvider.plottableIntakes.isEmpty) {
      return SizedBox.shrink();
    }

    final viewport = widget.viewport;
    final DateTime now = clock.now();
    final double tNow = chartX(now);
    final double tMin = viewport.minX;
    final double tMax = viewport.maxX;
    final DateTime startDate = chartDate(tMin);
    final DateTime endDate = chartDate(tMax);

    final intakes = medicationIntakeProvider.intakes;
    List<BloodTest> bloodTests = bloodTestProvider.estradiolTestsSortedDesc;
    final factor = calculateFactor(
      bloodTests,
      intakes,
      doCalibration,
      switchedOff: preferencesProvider.disabledBloodTestIds,
    );
    // After the next injection, the levels are a forecast that counts it in.
    final slots = SlotsBuilder(
      medicationIntakeProvider,
      scheduleProvider,
    ).intakeSlots();
    final toCome = <MedicationIntake>[];
    if (preferencesProvider.futureIntakeSimulated) {
      final goesOn = preferencesProvider.recurringIntakesSimulated;
      final until = goesOn ? endDate : null;
      toCome.addAll(injectionsToCome(slots, until: until));
    }
    final nextMoment = toCome.firstOrNull?.takenDateTime;
    final nextX = nextMoment == null ? null : chartX(nextMoment);
    _selection = followNextInjection(_selection, from: _nextX, to: nextX);
    _nextX = nextX;
    final simulated = [...intakes, ...toCome];
    final List<FlSpot> spots = GraphCalculator().generateLevelsSpots(
      simulated,
      unit,
      factor: factor,
      tMin: startDate,
      tMax: endDate,
    );
    final List<FlSpot> bloodSpots = GraphCalculator().generateBloodSpots(
      bloodTests,
      unit,
      tMin: startDate,
      tMax: endDate,
    );
    final intakeMarkers = GraphCalculator().generateIntakeMarkers(
      simulated,
      unit,
      factor: factor,
      tMin: startDate,
      tMax: endDate,
    );
    final intakeSpots = intakeMarkers.map((marker) => marker.spot).toList();
    final uncertainty = preferencesProvider.uncertaintyBandEnabled
        ? LevelUncertainty(simulated, posteriorSamples)
        : null;
    BandSpots? band;
    // The band is costly to draw: it waits for the fingers to lift.
    if (uncertainty != null && !_isGesturing) {
      band = GraphCalculator().generateBandSpots(
        simulated,
        unit,
        uncertainty,
        factor: factor,
        tMin: startDate,
        tMax: endDate,
      );
    }
    FlSpot? todaySpot;

    if (tNow >= tMin && tNow <= tMax) {
      final todayConcentration = GraphCalculator()
          .totalConcentrationAtTime(now, intakes, unit, factor: factor);
      todaySpot = FlSpot(tNow, todayConcentration);
    }

    final double dataMaxY =
        [...spots, ...bloodSpots].map((s) => s.y).fold(0.0, math.max) *
            _ChartConstants.maxYPadding;
    final double dataMinY = [...spots, ...bloodSpots]
        .map((s) => s.y)
        .fold(double.infinity, math.min);
    final double maxYClamp = EstradiolUnit.pg_mL
        .convert(Decimal.fromInt(_ChartConstants.maxYClampPgMl), unit)
        .toDouble();
    final YRange computedFit =
        (min: dataMinY * 0.75, max: math.max(dataMaxY, maxYClamp));
    // The fitted range holds still while fingers are on the chart.
    final YRange fit = _isGesturing ? (_lastFit ?? computedFit) : computedFit;
    _lastFit = fit;
    final YRange shown = viewport.yRange ?? fit;

    // Indexed by [ChartSeries].
    final seriesSpots = [spots, bloodSpots, intakeSpots];
    final selection = _selection;
    final selectedIndex = selection == null
        ? null
        : selectedSpotIndex(selection, seriesSpots[selection.series.index]);
    List<int> showing(ChartSeries series) {
      if (selectedIndex == null || selection?.series != series) return const [];
      return [selectedIndex];
    }

    final forecast = forecastShare(nextX, tMin, tMax);
    final intakeDots = showing(ChartSeries.intakes);
    final markersToCome = intakeMarkers.where((m) => isStillToCome(m.intake));
    final spotsToCome = markersToCome.map((marker) => marker.spot).toSet();
    final lineBarsData = [
      _buildLineBarData(spots, theme, showing(ChartSeries.levels), forecast),
      _buildBloodTestData(bloodSpots, theme, showing(ChartSeries.bloodTests)),
      _buildIntakeData(intakeSpots, theme, intakeDots, spotsToCome),
    ];
    // The band lies between two more bars, after those of [ChartSeries].
    final betweenBarsData = <BetweenBarsData>[];
    if (band != null) {
      final bandColor = theme.colorScheme.secondary.withValues(alpha: 0.3);
      lineBarsData.add(_buildBandBoundData(band.low));
      lineBarsData.add(_buildBandBoundData(band.high));
      final betweenBars = BetweenBarsData(
        fromIndex: ChartSeries.values.length,
        toIndex: ChartSeries.values.length + 1,
        color: bandColor,
      );
      betweenBarsData.add(betweenBars);
    }
    // The injections to come are among the intakes, each with a dot inside
    // its ring that is drawn last.
    for (final spot in spotsToCome) {
      lineBarsData.add(futureIntakeDotBar(spot, theme.colorScheme.tertiary));
    }

    final tooltipIndicators = <ShowingTooltipIndicators>[];
    if (selection != null && selectedIndex != null) {
      final barIndex = selection.series.index;
      final spot = seriesSpots[barIndex][selectedIndex];
      final picked = LineBarSpot(lineBarsData[barIndex], barIndex, spot);
      tooltipIndicators.add(ShowingTooltipIndicators([picked]));
    }

    final titles = _buildTitlesData(context, unit, viewport.spanX);
    final touchData = _buildLineTouchData(
      context,
      theme,
      unit,
      bloodTests,
      intakeMarkers,
      uncertainty,
      viewport.spanX,
    );
    FlSpot? pickedSpot;
    final pickedX = widget.pickedX;
    if (pickedX != null && pickedX >= tMin && pickedX <= tMax) {
      final pickedLevel = GraphCalculator().totalConcentrationAtTime(
        chartDate(pickedX),
        simulated,
        unit,
        factor: factor,
      );
      pickedSpot = FlSpot(pickedX, pickedLevel);
    }
    final nowLine = _buildTodayVerticalLine(theme, todaySpot, unit);
    final pickedLine = _buildPickedVerticalLine(theme, pickedSpot, unit);
    // The picked line comes first, so that it is drawn under both labels.
    final dateLines = ExtraLinesData(
      verticalLines: [
        if (pickedLine != null) pickedLine,
        if (nowLine != null) nowLine,
      ],
      extraLinesOnTop: true,
    );
    final isInstant = _isGesturing && !preferencesProvider.slimeModeEnabled;
    final duration = isInstant ? Duration.zero : _ChartConstants.animation;

    return Row(
      textDirection: TextDirection.ltr,
      children: [
        Padding(
          padding: const EdgeInsets.only(
              right: _ChartConstants.axesPadding, left: 2),
          child: RotatedBox(
            quarterTurns: -1,
            child: Text('${t.concentration} (${unit.localizedName})',
                style:
                    const TextStyle(fontSize: _ChartConstants.titleFontSize)),
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(
                right: borderPadding, top: 8.0, bottom: 8.0),
            child: LayoutBuilder(
              builder: (context, constraints) {
                const border = _ChartConstants.borderWidth;
                const left = _ChartConstants.leftReservedSize + border;
                const bottomInset = _ChartConstants.bottomReservedSize + border;
                final projection = ChartProjection(
                  plot: Rect.fromLTRB(
                    left,
                    border,
                    constraints.maxWidth - border,
                    constraints.maxHeight - bottomInset,
                  ),
                  minX: tMin,
                  maxX: tMax,
                  minY: shown.min,
                  maxY: shown.max,
                );
                _projection = projection;
                _levels = spots;

                return Listener(
                  onPointerDown: _trackFinger,
                  onPointerMove: _trackFinger,
                  onPointerUp: _releaseFinger,
                  onPointerCancel: _releaseFinger,
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTapUp: (details) => setState(() {
                      _selection = selectionAt(
                        details.localPosition,
                        projection,
                        levels: spots,
                        bloodTests: bloodSpots,
                        intakes: intakeSpots,
                        current: selectedIndex == null ? null : selection,
                      );
                    }),
                    // Holding a finger down, then dragging it, follows the
                    // level along the curve.
                    onLongPressStart: (details) => setState(() {
                      _selection = levelSelectionAt(
                        details.localPosition,
                        projection,
                        spots,
                      );
                    }),
                    onLongPressMoveUpdate: (details) => setState(() {
                      _selection = levelSelectionAt(
                        details.localPosition,
                        projection,
                        spots,
                      );
                    }),
                    onScaleStart: _onScaleStart,
                    onScaleUpdate: (details) {
                      _onScaleUpdate(details, projection, fit);
                    },
                    onScaleEnd: (_) => _lastFocalPoint = null,
                    // The chart only draws: every touch is handled here.
                    child: IgnorePointer(
                      child: LineChart(
                        LineChartData(
                          minX: tMin,
                          maxX: tMax,
                          minY: shown.min,
                          maxY: shown.max,
                          clipData: const FlClipData.all(),
                          gridData: FlGridData(
                            show: true,
                            getDrawingHorizontalLine: (value) => FlLine(
                              color: theme.colorScheme.outlineVariant,
                              strokeWidth: 0.4,
                              dashArray: const [8, 4],
                            ),
                            getDrawingVerticalLine: (value) => FlLine(
                              color: theme.colorScheme.outlineVariant,
                              strokeWidth: 0.4,
                              dashArray: const [8, 4],
                            ),
                          ),
                          titlesData: titles,
                          borderData: FlBorderData(
                            show: true,
                            border: Border.all(
                              color: theme.colorScheme.outlineVariant,
                              width: border,
                            ),
                          ),
                          lineBarsData: lineBarsData,
                          betweenBarsData: betweenBarsData,
                          showingTooltipIndicators: tooltipIndicators,
                          lineTouchData: touchData,
                          extraLinesData: dateLines,
                        ),
                        duration: duration,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }

  void _trackFinger(PointerEvent event) {
    final position = event.localPosition;
    final isNewGesture = !_isGesturing;
    _fingers[event.pointer] = position;

    if (isNewGesture) {
      _downPosition = position;
      setState(() => _isScrubbing = _isOnCurve(position));
    } else if (_fingers.length > 1) {
      _isScrubbing = false;
    } else if (_isScrubbing && _hasLeftTapSlop(position)) {
      setState(() => _selection = _levelUnder(position));
    }
  }

  void _releaseFinger(PointerEvent event) {
    _fingers.remove(event.pointer);
    if (_isGesturing) return;

    setState(() => _isScrubbing = false);
  }

  bool _isOnCurve(Offset position) {
    final projection = _projection;
    if (projection == null) return false;
    return isOnCurve(position, projection, _levels);
  }

  /// Whether the finger has moved too far for this to still be a tap.
  bool _hasLeftTapSlop(Offset position) {
    final down = _downPosition;
    return down != null && (position - down).distance > kTouchSlop;
  }

  ChartSelection? _levelUnder(Offset position) {
    final projection = _projection;
    if (projection == null) return _selection;
    return levelSelectionAt(position, projection, _levels);
  }

  /// How far apart two fingers are along each axis; null with fewer fingers.
  Offset? _fingerSpans() {
    if (_fingers.length < 2) return null;

    final [a, b, ...] = _fingers.values.toList();
    return Offset((a.dx - b.dx).abs(), (a.dy - b.dy).abs());
  }

  void _onScaleStart(ScaleStartDetails details) {
    final spans = _fingerSpans();
    _lastFocalPoint = details.localFocalPoint;
    _lastFingerSpans = spans;
    // An axis zooms only if the fingers start far enough apart along it.
    _zoomsX = spans != null && spans.dx >= minPinchSpan;
    _zoomsY = spans != null && spans.dy >= minPinchSpan;
  }

  void _onScaleUpdate(
    ScaleUpdateDetails details,
    ChartProjection projection,
    YRange fit,
  ) {
    final focalPoint = details.localFocalPoint;
    final lastFocalPoint = _lastFocalPoint ?? focalPoint;
    final spans = _fingerSpans();
    final lastSpans = _lastFingerSpans;
    _lastFocalPoint = focalPoint;
    _lastFingerSpans = spans;
    if (_isScrubbing) return;

    final moved = focalPoint - lastFocalPoint;
    var scaleX = 1.0;
    var scaleY = 1.0;
    if (spans != null && lastSpans != null) {
      if (_zoomsX) scaleX = axisPinchScale(lastSpans.dx, spans.dx);
      if (_zoomsY) scaleY = axisPinchScale(lastSpans.dy, spans.dy);
    }
    final anchorX = projection.xAt(lastFocalPoint.dx);
    final anchorY = projection.yAt(lastFocalPoint.dy);
    final plot = projection.plot;
    if (plot.width <= 0 || plot.height <= 0) return;

    widget.onViewportUpdate((current) {
      var viewport = current.zoomX(scaleX, anchorX: anchorX);
      if (scaleY != 1.0) {
        final shown = current.yRange ?? fit;
        viewport = viewport.zoomY(
          scaleY,
          anchorY: anchorY,
          shown: shown,
          fit: fit,
        );
      }

      viewport = viewport.panX(-moved.dx / plot.width * viewport.spanX);
      final yRange = viewport.yRange;
      if (yRange == null) return viewport;

      final dy = moved.dy / plot.height * (yRange.max - yRange.min);
      return viewport.panY(dy, fit: fit);
    });
  }

  /// A label of a vertical line, kept in reading order in right-to-left text.
  String _lineLabel(String label) {
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    return isRtl ? '\u2067$label\u2069' : label;
  }

  VerticalLine? _buildTodayVerticalLine(
    ThemeData theme,
    FlSpot? todaySpot,
    EstradiolUnit unit,
  ) {
    if (todaySpot == null) return null;

    final level = _fixed(todaySpot.y, unit.decimalsToDisplay);
    final now = t.chartNowConcentration(value: level);
    final label = _lineLabel('$now ${unit.localizedName}');
    final color = theme.colorScheme.tertiary;

    return VerticalLine(
      x: todaySpot.x,
      color: color,
      strokeWidth: 2,
      dashArray: [6, 4],
      label: VerticalLineLabel(
        show: true,
        labelResolver: (_) => label,
        style: TextStyle(fontSize: 11, color: color),
      ),
    );
  }

  /// The line of the date picked in the calendar: lighter than the one of
  /// now, with its label one row higher so that the two never overlap.
  VerticalLine? _buildPickedVerticalLine(
    ThemeData theme,
    FlSpot? pickedSpot,
    EstradiolUnit unit,
  ) {
    if (pickedSpot == null) return null;

    final date = _getDateLabel(pickedSpot.x, context);
    final level = _fixed(pickedSpot.y, unit.decimalsToDisplay);
    final label = _lineLabel('$date: $level ${unit.localizedName}');
    final color = theme.colorScheme.tertiary;

    return VerticalLine(
      x: pickedSpot.x,
      color: color.withValues(alpha: 0.5),
      strokeWidth: 2,
      dashArray: [6, 4],
      label: VerticalLineLabel(
        show: true,
        padding: const EdgeInsets.fromLTRB(6, 6, 6, 22),
        labelResolver: (_) => label,
        style: TextStyle(fontSize: 11, color: color.withValues(alpha: 0.8)),
      ),
    );
  }

  /// The level curve. From [forecast] on, a share of its width, it is drawn
  /// in the colour of what is still to come.
  LineChartBarData _buildLineBarData(
    List<FlSpot> spots,
    ThemeData theme,
    List<int> showingIndicators,
    double? forecast,
  ) {
    final taken = theme.colorScheme.primary;
    final toCome = theme.colorScheme.tertiary;
    final takenArea = taken.withValues(alpha: 0.3);
    final toComeArea = toCome.withValues(alpha: 0.3);
    // fl_chart takes a colour or a gradient, not both.
    final hasForecast = forecast != null;

    return LineChartBarData(
      spots: spots,
      showingIndicators: showingIndicators,
      isCurved: true,
      color: hasForecast ? null : taken,
      gradient: forecastGradient(taken, toCome, forecast),
      barWidth: _ChartConstants.lineBarWidth,
      dotData: FlDotData(show: false),
      belowBarData: BarAreaData(
        show: true,
        color: hasForecast ? null : takenArea,
        gradient: forecastGradient(takenArea, toComeArea, forecast),
      ),
    );
  }

  LineChartBarData _buildBloodTestData(
    List<FlSpot> bloodSpots,
    ThemeData theme,
    List<int> showingIndicators,
  ) {
    return LineChartBarData(
      spots: bloodSpots,
      showingIndicators: showingIndicators,
      isCurved: false,
      color: theme.colorScheme.tertiary,
      barWidth: 0,
      dotData: FlDotData(show: true),
    );
  }

  /// The dots of the intakes. Those of [spotsToCome] have a ring in the colour
  /// of the forecast.
  LineChartBarData _buildIntakeData(
    List<FlSpot> intakeSpots,
    ThemeData theme,
    List<int> showingIndicators,
    Set<FlSpot> spotsToCome,
  ) {
    final taken = FlDotCirclePainter(
      radius: _ChartConstants.intakeDotRadius,
      color: theme.colorScheme.surface,
      strokeWidth: _ChartConstants.intakeDotStrokeWidth,
      strokeColor: theme.colorScheme.primary,
    );
    final toCome = futureIntakeRing(theme.colorScheme.tertiary);

    return LineChartBarData(
      spots: intakeSpots,
      showingIndicators: showingIndicators,
      isCurved: false,
      color: theme.colorScheme.primary,
      barWidth: 0,
      dotData: FlDotData(
        show: true,
        getDotPainter: (spot, percent, bar, index) {
          return spotsToCome.contains(spot) ? toCome : taken;
        },
      ),
    );
  }

  /// One invisible edge of the uncertainty band.
  LineChartBarData _buildBandBoundData(List<FlSpot> spots) {
    return LineChartBarData(
      spots: spots,
      isCurved: true,
      color: Colors.transparent,
      barWidth: 0,
      dotData: FlDotData(show: false),
    );
  }

  LineTouchData _buildLineTouchData(
    BuildContext context,
    ThemeData theme,
    EstradiolUnit unit,
    List<BloodTest> bloodTests,
    List<IntakeMarker> intakeMarkers,
    LevelUncertainty? uncertainty,
    double spanDays,
  ) {
    final withTime = timeAxisInterval(spanDays) != null;
    final small = theme.textTheme.bodySmall ?? const TextStyle();
    final style = small.copyWith(color: theme.colorScheme.onTertiaryContainer);
    final direction = Directionality.of(context);

    return LineTouchData(
      handleBuiltInTouches: false,
      getTouchedSpotIndicator: (barData, spotIndexes) {
        return spotIndexes.map((index) {
          return TouchedSpotIndicatorData(
            FlLine(color: theme.colorScheme.tertiary, strokeWidth: 3),
            FlDotData(
              getDotPainter: (spot, percent, bar, i) => FlDotCirclePainter(
                radius: 8,
                color: theme.colorScheme.tertiary,
              ),
            ),
          );
        }).toList();
      },
      touchTooltipData: LineTouchTooltipData(
        getTooltipColor: (touchedSpots) => theme.colorScheme.tertiaryContainer,
        tooltipBorderRadius:
            BorderRadius.circular(_ChartConstants.tooltipRadius),
        tooltipPadding: const EdgeInsets.all(_ChartConstants.tooltipPadding),
        maxContentWidth: 220,
        fitInsideHorizontally: true,
        fitInsideVertically: true,
        getTooltipItems: (touchedSpots) {
          return touchedSpots.map((spot) {
            final series = ChartSeries.values[spot.barIndex];
            if (series == ChartSeries.intakes) {
              final text = _intakesLabel(intakeMarkers, spot.x, context);
              return LineTooltipItem(text, style, textDirection: direction);
            }

            final date = _getDateLabel(spot.x, context, withTime: withTime);
            final value = _fixed(spot.y, unit.decimalsToDisplay + 1);
            final String reading;
            if (series == ChartSeries.levels) {
              final level = _levelWithRange(spot, unit, uncertainty);
              reading = t.chartLevelTooltip(date: date, level: level);
            } else {
              final level = '${bloodTests.comparisonAt(spot.x).prefix}$value';
              reading = t.chartBloodTestLevelTooltip(date: date, level: level);
            }

            final text = '$reading ${unit.localizedName}';
            return LineTooltipItem(text, style, textDirection: direction);
          }).toList();
        },
      ),
    );
  }

  FlTitlesData _buildTitlesData(
    BuildContext context,
    EstradiolUnit unit,
    double spanDays,
  ) {
    final hourlyInterval = timeAxisInterval(spanDays);

    return FlTitlesData(
      show: true,
      bottomTitles: AxisTitles(
        sideTitles: SideTitles(
          showTitles: true,
          reservedSize: _ChartConstants.bottomReservedSize,
          interval: hourlyInterval,
          minIncluded: hourlyInterval == null,
          maxIncluded: hourlyInterval == null,
          getTitlesWidget: (value, meta) {
            return SideTitleWidget(
              meta: meta,
              space: _ChartConstants.axesPadding,
              child: Transform.rotate(
                angle: -math.pi / 4,
                child: Text(
                  _axisLabel(value, context, hourlyInterval != null),
                  style: const TextStyle(
                    fontSize: _ChartConstants.labelFontSize,
                  ),
                ),
              ),
            );
          },
        ),
      ),
      leftTitles: AxisTitles(
        sideTitles: SideTitles(
          showTitles: true,
          reservedSize: _ChartConstants.leftReservedSize,
          getTitlesWidget: (value, meta) {
            return Text(_fixed(value, unit.decimalsToDisplay),
                style:
                    const TextStyle(fontSize: _ChartConstants.labelFontSize));
          },
        ),
      ),
      topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
      rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
    );
  }

  String _axisLabel(double value, BuildContext context, bool hourly) {
    if (hourly) return _getTimeLabel(value, context);
    return _getDateLabel(value, context);
  }

  String _getDateLabel(
    double value,
    BuildContext context, {
    bool withTime = false,
  }) {
    final date = chartDate(value).toLocal();
    final format = DateFormat.Md(context.intlLanguageTag);
    return (withTime ? format.add_Hm() : format).format(date);
  }

  String _getTimeLabel(double value, BuildContext context) {
    final date = chartDate(value).toLocal();
    return DateFormat.Hm(context.intlLanguageTag).format(date);
  }

  /// The level, followed by the range the uncertainty band gives it.
  String _levelWithRange(
    FlSpot spot,
    EstradiolUnit unit,
    LevelUncertainty? uncertainty,
  ) {
    final level = _fixed(spot.y, unit.decimalsToDisplay + 1);
    final spread = uncertainty?.relativeBandAt(chartDate(spot.x)) ?? noSpread;
    if (spread == noSpread) return level;

    final low = _fixed(spot.y * spread.low, unit.decimalsToDisplay);
    final high = _fixed(spot.y * spread.high, unit.decimalsToDisplay);
    return '$level ($low–$high)';
  }

  /// The labels of the intakes taken at [x], one after the other.
  String _intakesLabel(
    List<IntakeMarker> markers,
    double x,
    BuildContext context,
  ) {
    final taken = markers.where((marker) => marker.spot.x == x);
    return taken.map((m) => _intakeLabel(m.intake, context)).join('\n');
  }

  /// When the intake was taken, how much of what, and where.
  String _intakeLabel(MedicationIntake intake, BuildContext context) {
    final format = DateFormat.yMMMd(context.intlLanguageTag).add_jm();
    final taken = format.format(intake.takenDateTime!.toLocal());
    final unit = intake.molecule.localizedUnit(intake.dosingBasis);
    final name = intake.molecule.localizedNameWithEster(intake.ester);
    final dose = '${intake.takenDose} $unit • $name';
    // An intake still to come has no placement yet: it says what it is.
    if (isStillToCome(intake)) {
      return [taken, dose, t.chartFutureIntake].join('\n');
    }
    final placements = intake.placements.map((p) => p.localizedName).join(', ');

    return [taken, dose, if (placements.isNotEmpty) placements].join('\n');
  }
}
