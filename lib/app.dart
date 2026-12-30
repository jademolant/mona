// SPDX-FileCopyrightText: 2026 Délia Cheminot <delia@cheminot.net>
// SPDX-FileContributor: Robin Hirst "RobinHirst11"
// SPDX-FileContributor: Lesley Caramella "vani11agirl"
// SPDX-FileContributor: minipps
//
// SPDX-License-Identifier: AGPL-3.0-only

import 'dart:async';

import 'package:clock/clock.dart';
import 'package:dynamic_system_colors/dynamic_system_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:home_widget/home_widget.dart';
import 'package:mona/controllers/notification_planner.dart';
import 'package:mona/controllers/notification_scheduler.dart';
import 'package:mona/controllers/slots_builder.dart';
import 'package:mona/data/model/date.dart';
import 'package:mona/data/model/scheduling_strategy.dart';
import 'package:mona/data/providers/blood_test_provider.dart';
import 'package:mona/data/providers/medication_intake_provider.dart';
import 'package:mona/data/providers/medication_schedule_provider.dart';
import 'package:mona/distribution.dart';
import 'package:mona/i18n/build_context_extensions.dart';
import 'package:mona/i18n/fallback_localizations.dart';
import 'package:mona/i18n/helpers/units_l10n.dart';
import 'package:mona/i18n/locale_provider.dart';
import 'package:mona/i18n/translations.g.dart';
import 'package:mona/services/home_widget_levels.dart';
import 'package:mona/services/home_widget_service.dart';
import 'package:mona/services/notification_service.dart';
import 'package:mona/services/preferences_service.dart';
import 'package:mona/theme/app_theme_controller.dart';
import 'package:mona/theme/material_ui_theme.dart';
import 'package:mona/ui/views/home/take_medication_page.dart';
import 'package:mona/ui/views/levels/level_calibration.dart';
import 'package:mona/ui/views/levels/main_graph_page/chart_page.dart';
import 'package:provider/provider.dart';
import 'ui/views/main_page.dart';

const bool _forceDefaultColors = bool.fromEnvironment(
    'SCREENSHOT_DEFAULT_COLORS'); // avoid dynamic colors when generating store screenshots

class MonaApp extends StatefulWidget {
  const MonaApp({super.key});

  @override
  State<MonaApp> createState() => _MonaAppState();
}

class _MonaAppState extends State<MonaApp> with WidgetsBindingObserver {
  final GlobalKey<NavigatorState> _navigatorKey = GlobalKey<NavigatorState>();
  String? _lastTimeZone;
  NotificationPayload? _pendingLaunchTap;
  late MedicationScheduleProvider _medicationScheduleProvider;
  late MedicationIntakeProvider _medicationIntakeProvider;
  late BloodTestProvider _bloodTestProvider;
  late PreferencesService _preferencesService;
  late LocaleProvider _localeProvider;
  late NotificationScheduler _notificationScheduler;
  final HomeWidgetService _homeWidgetService = HomeWidgetService();
  bool _initialized = false;
  StreamSubscription<Uri?>? _homeWidgetTaps;
  bool _isLevelsChartOpen = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _lastTimeZone = clock.now().timeZoneOffset.toString();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await NotificationService().initialize(onTap: _handleNotificationTap);
      if (!mounted) return;
      _medicationScheduleProvider = context.read<MedicationScheduleProvider>();
      _medicationIntakeProvider = context.read<MedicationIntakeProvider>();
      _bloodTestProvider = context.read<BloodTestProvider>();
      _preferencesService = context.read<PreferencesService>();
      _localeProvider = context.read<LocaleProvider>();
      _notificationScheduler = NotificationScheduler(
        NotificationPlanner(
            _medicationIntakeProvider, _medicationScheduleProvider),
        _preferencesService,
      );
      _initialized = true;

      _medicationScheduleProvider.addListener(_regenerateNotifications);
      _medicationIntakeProvider.addListener(_regenerateNotifications);
      _preferencesService.addListener(_regenerateNotifications);
      _regenerateNotifications();

      _medicationIntakeProvider.addListener(_regenerateHomeWidget);
      _medicationScheduleProvider.addListener(_regenerateHomeWidget);
      _bloodTestProvider.addListener(_regenerateHomeWidget);
      _localeProvider.addListener(_regenerateHomeWidget);
      _preferencesService.addListener(_regenerateHomeWidget);
      _regenerateHomeWidget();

      _medicationScheduleProvider.addListener(_routeLaunchTap);
      _medicationIntakeProvider.addListener(_routeLaunchTap);
      _pendingLaunchTap = await NotificationService().getAppLaunchTap();
      _routeLaunchTap();

      if (!isAndroid) return;
      _homeWidgetTaps = HomeWidget.widgetClicked.listen(_openFromHomeWidget);
      _openFromHomeWidget(await HomeWidget.initiallyLaunchedFromHomeWidget());
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _homeWidgetTaps?.cancel();
    if (_initialized) {
      _medicationScheduleProvider.removeListener(_regenerateNotifications);
      _medicationIntakeProvider.removeListener(_regenerateNotifications);
      _preferencesService.removeListener(_regenerateNotifications);
      _medicationIntakeProvider.removeListener(_regenerateHomeWidget);
      _medicationScheduleProvider.removeListener(_regenerateHomeWidget);
      _bloodTestProvider.removeListener(_regenerateHomeWidget);
      _localeProvider.removeListener(_regenerateHomeWidget);
      _preferencesService.removeListener(_regenerateHomeWidget);
      _medicationScheduleProvider.removeListener(_routeLaunchTap);
      _medicationIntakeProvider.removeListener(_routeLaunchTap);
    }
    super.dispose();
  }

  void _regenerateNotifications() {
    if (!_initialized || !mounted) return;

    final locale = context.read<LocaleProvider>().locale;
    _notificationScheduler.regenerateAll(locale.intlLanguageTag);
  }

  void _regenerateHomeWidget() {
    if (!_initialized || !mounted) return;

    _homeWidgetService.sync(
      _medicationIntakeProvider,
      _localeProvider,
      hrtStartDate: _preferencesService.hrtStartDate,
      levels: _levelsForHomeWidget(),
    );
  }

  String _levelsForHomeWidget() {
    final preferences = _preferencesService;
    final intakes = _medicationIntakeProvider.intakes;
    final unit = preferences.estradiolUnit;
    final slots = SlotsBuilder(
      _medicationIntakeProvider,
      _medicationScheduleProvider,
    ).intakeSlots();
    final factor = calculateFactor(
      _bloodTestProvider.estradiolTestsSortedDesc,
      intakes,
      preferences.calibrationEnabled,
      switchedOff: preferences.disabledBloodTestIds,
    );

    return levelsWidgetData(
      now: clock.now(),
      intakes: intakes,
      unit: unit,
      factor: factor,
      unitName: unit.localizedName,
      nowLabel: t.chartNowConcentration(value: '{}'),
      separator: preferences.decimalSeparator,
      nextInjection: preferences.futureIntakeSimulated
          ? nextScheduledInjection(slots)
          : null,
    );
  }

  /// A tap on the home screen widget opens the chart the widget is a part of.
  void _openFromHomeWidget(Uri? address) {
    if (address?.host != HomeWidgetService.levelsLaunchHost) return;
    if (!mounted || _isLevelsChartOpen) return;

    final navigator = _navigatorKey.currentState;
    if (navigator == null) return;

    _isLevelsChartOpen = true;
    final chart = MaterialPageRoute<void>(builder: (_) => ChartPage());
    navigator.push(chart).whenComplete(() => _isLevelsChartOpen = false);
  }

  void _routeLaunchTap() {
    final tap = _pendingLaunchTap;
    if (tap == null || !_initialized || !mounted) return;
    if (_medicationScheduleProvider.isLoading ||
        _medicationIntakeProvider.isLoading) {
      return;
    }

    _pendingLaunchTap = null;
    _handleNotificationTap(tap);
  }

  void _handleNotificationTap(NotificationPayload payload) {
    if (!_initialized || !mounted) return;

    final notificationId = payload.notificationId;
    if (notificationId != null) NotificationService().cancel(notificationId);

    final schedule =
        _medicationScheduleProvider.getScheduleById(payload.scheduleId);
    if (schedule == null) return;

    final date = payload.scheduledTime.toDate;
    final time = schedule.scheduling is DailySchedule
        ? TimeOfDay.fromDateTime(payload.scheduledTime)
        : null;
    if (_medicationIntakeProvider
        .getIntakesForSchedulePlannedOn(schedule.id, date)
        .any((intake) => intake.scheduledTime == time)) {
      return;
    }

    _navigatorKey.currentState?.push(
      MaterialPageRoute<void>(
        fullscreenDialog: true,
        builder: (_) => TakeMedicationPage(schedule,
            scheduledTime: time, scheduledDate: date),
      ),
    );
  }

  void _checkTimezoneChange() {
    final currentTimezone = clock.now().timeZoneOffset.toString();
    if (_lastTimeZone != currentTimezone) {
      _lastTimeZone = currentTimezone;
      _regenerateNotifications();
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _checkTimezoneChange();
    } else if (state == AppLifecycleState.paused) {
      _regenerateHomeWidget();
    }
  }

  @override
  Widget build(BuildContext context) {
    context.watch<AppThemeProvider>();
    return DynamicColorBuilder(
      builder: (ColorScheme? lightDynamic, ColorScheme? darkDynamic) {
        final themes = context.read<AppThemeProvider>().buildThemeData(
              systemLight: _forceDefaultColors ? null : lightDynamic,
              systemDark: _forceDefaultColors ? null : darkDynamic,
            );
        return MaterialApp(
          navigatorKey: _navigatorKey,
          title: 'Mona',
          locale: context.watch<LocaleProvider>().locale,
          supportedLocales: context.watch<LocaleProvider>().supportedLocales,
          localizationsDelegates: const [
            FallbackMaterialLocalizationsDelegate(),
            FallbackCupertinoLocalizationsDelegate(),
            FallbackWidgetsLocalizationsDelegate(),
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          theme: themes.theme,
          darkTheme: themes.darkTheme,
          themeMode: ThemeMode.system,
          builder: (context, child) => withMaterialUiTheme(
            scheme: Theme.of(context).colorScheme,
            child: child ?? const SizedBox.shrink(),
          ),
          home: const MainPage(),
        );
      },
    );
  }
}
