// SPDX-FileCopyrightText: 2026 Délia Cheminot <delia@cheminot.net>
// SPDX-FileCopyrightText: 2026 Hexyliae
// SPDX-FileContributor: minipps
//
// SPDX-License-Identifier: AGPL-3.0-only

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:mona/data/model/date.dart';
import 'package:mona/data/model/molecule.dart';
import 'package:mona/data/model/placement.dart';
import 'package:mona/data/model/units.dart';
import 'package:mona/theme/custom_theme_settings.dart';
import 'package:mona/util/decimal_separator.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PreferencesService extends ChangeNotifier {
  static const _notificationsEnabledKey = 'notifications_enabled';
  static const _customMoleculesKey = 'custom_molecules';
  static const _languageTagKey = 'language_tag';
  static const _unitsTagKey = "units"; // TODO: deprecated, remove in future
  static const _estradiolUnitKey = "estradiol_unit";
  static const _testosteroneUnitKey = "testosterone_unit";
  static const _autoCheckUpdatesKey = 'auto_check_updates';
  static const _placementsListKey = 'placements_list';
  static const _scheduleOrderKey = 'schedule_order';
  static const _disabledSchedulesKey = 'disabled_schedules';
  static const _disabledBloodTestsKey = 'disabled_blood_tests';
  static const _placementSuggestionPerScheduleKey =
      'placement_suggestion_per_schedule';
  static const _hrtCounterEnabledKey = 'intake_counter_enabled';
  static const _hrtStartDateKey = 'hrt_start_date';
  static const _logicalDayStartMinutesKey = 'logical_day_start_minutes';
  static const _slimeModeEnabledKey = 'slime_mode_enabled';
  static const _calibrationEnabledKey = 'calibration_enabled';
  static const _uncertaintyBandKey = 'uncertainty_band_enabled';
  static const _futureIntakeKey = 'future_intake_simulated';
  static const _recurringIntakesKey = 'recurring_intakes_simulated';
  static const _calculatorPrefix = 'calculator_';
  static const _vialConcentrationPrefix = 'vial_concentration_';
  static const _syringeTickPrefix = 'syringe_tick_';
  static const _looseSyringeTickKey = 'calculator_tick';
  static const _decimalSeparatorKey = 'decimal_separator';
  static const _looseVialConcentrationKey = 'calculator_concentration';

  /// What a backup leaves out: the language belongs to the device.
  static const Set<String> keysKeptOutOfBackups = {_languageTagKey};

  static const bool defaultNotificationsEnabled = false;
  static const EstradiolUnit defaultEstradiolUnit = EstradiolUnit.pg_mL;
  static const TestosteroneUnit defaultTestosteroneUnit =
      TestosteroneUnit.ng_dL;
  static const bool defaultAutoCheckUpdates = false;
  static const bool defaultHrtCounterEnabled = true;
  static const bool defaultCalibrationEnabled = true;
  static const int defaultLogicalDayStartMinutes = 240;
  static const bool defaultSlimeModeEnabled = false;
  static const bool defaultUncertaintyBand = true;
  static const bool defaultFutureIntakeSimulated = true;
  static const bool defaultRecurringIntakesSimulated = false;
  static const String defaultVialConcentration = '40';
  static const String defaultSyringeTick = '0.01';
  static const DecimalSeparator defaultDecimalSeparator =
      DecimalSeparator.point;
  static const List<Placement> defaultPlacementsList = [
    PresetPlacement(PlacementPreset.left),
    PresetPlacement(PlacementPreset.right),
  ];
  static const bool defaultPlacementSuggestionPerSchedule = false;

  static const _customThemeEnabledKey = 'custom_theme_enabled';
  static const _customThemeSettingsKey = 'custom_theme_settings';
  static const bool defaultCustomThemeEnabled = false;

  late final SharedPreferences _prefs;

  PreferencesService._(this._prefs);

  bool get customThemeEnabled =>
      _prefs.getBool(_customThemeEnabledKey) ?? defaultCustomThemeEnabled;

  Future<void> setCustomThemeEnabled(bool isEnabled) async {
    await _prefs.setBool(_customThemeEnabledKey, isEnabled);
    notifyListeners();
  }

  /// What the user last typed in the [field] of the calculator.
  String? calculatorField(String field) {
    return _prefs.getString('$_calculatorPrefix$field');
  }

  Future<void> setCalculatorField(String field, String value) async {
    await _prefs.setString('$_calculatorPrefix$field', value);
  }

  /// The mark numbers are written with.
  DecimalSeparator get decimalSeparator {
    final saved = _prefs.getString(_decimalSeparatorKey);
    for (final separator in DecimalSeparator.values) {
      if (separator.name == saved) return separator;
    }
    return defaultDecimalSeparator;
  }

  Future<void> setDecimalSeparator(DecimalSeparator separator) async {
    await _prefs.setString(_decimalSeparatorKey, separator.name);
    notifyListeners();
  }

  String _vialConcentrationKey(int? scheduleId) {
    if (scheduleId == null) return _looseVialConcentrationKey;
    return '$_vialConcentrationPrefix$scheduleId';
  }

  /// The concentration of the vial used for a schedule, in mg/mL, as typed.
  /// The most usual one until it is given. Intakes that belong to no schedule
  /// share one, asked for with a null [scheduleId].
  String vialConcentration(int? scheduleId) {
    final saved = _prefs.getString(_vialConcentrationKey(scheduleId));
    return saved ?? defaultVialConcentration;
  }

  Future<void> setVialConcentration(int? scheduleId, String value) async {
    await _prefs.setString(_vialConcentrationKey(scheduleId), value);
    notifyListeners();
  }

  /// The volume between two ticks of a syringe of the supplies, in mL, as
  /// typed. Without a syringe, or when the syringe has none, the volume last
  /// given for a syringe that is not in the supplies, or the most usual one.
  String syringeTick(int? syringeId) {
    if (syringeId != null) {
      final own = _prefs.getString('$_syringeTickPrefix$syringeId') ?? '';
      if (own.isNotEmpty) return own;
    }
    return _prefs.getString(_looseSyringeTickKey) ?? defaultSyringeTick;
  }

  /// Sets the tick volume of a syringe of the supplies, or of the syringe that
  /// is not in the supplies when [syringeId] is null.
  Future<void> setSyringeTick(int? syringeId, String value) async {
    var key = _looseSyringeTickKey;
    if (syringeId != null) key = '$_syringeTickPrefix$syringeId';

    await _prefs.setString(key, value);
    notifyListeners();
  }

  CustomThemeSettings get customTheme {
    final jsonString = _prefs.getString(_customThemeSettingsKey);
    if (jsonString == null || jsonString.isEmpty) {
      return const CustomThemeSettings();
    }
    try {
      final decoded = jsonDecode(jsonString);
      if (decoded is! Map<String, dynamic>) {
        return const CustomThemeSettings();
      }
      return CustomThemeSettings.fromJson(decoded);
    } catch (_) {
      return const CustomThemeSettings();
    }
  }

  Future<void> setCustomTheme(CustomThemeSettings value) async {
    await _prefs.setString(
      _customThemeSettingsKey,
      jsonEncode(value.toJson()),
    );
    notifyListeners();
  }

  bool get autoCheckUpdatesEnabled =>
      _prefs.getBool(_autoCheckUpdatesKey) ?? defaultAutoCheckUpdates;

  Future<void> setAutoCheckUpdatesEnabled(bool isEnabled) async {
    await _prefs.setBool(_autoCheckUpdatesKey, isEnabled);
    notifyListeners();
  }

  bool get notificationsEnabled =>
      _prefs.getBool(_notificationsEnabledKey) ?? defaultNotificationsEnabled;

  String? get savedLanguageTag {
    final tag = _prefs.getString(_languageTagKey);
    if (tag == null || tag.isEmpty) return null;
    return tag;
  }

  Future<void> setNotificationsEnabled(bool isEnabled) async {
    await _prefs.setBool(_notificationsEnabledKey, isEnabled);
    notifyListeners();
  }

  Future<void> setSavedLanguageTag(String? code) async {
    if (code == null || code.isEmpty) {
      await _prefs.remove(_languageTagKey);
    } else {
      await _prefs.setString(_languageTagKey, code);
    }
    notifyListeners();
  }

  EstradiolUnit get estradiolUnit => EstradiolUnit
      .values[_prefs.getInt(_estradiolUnitKey) ?? defaultEstradiolUnit.index];
  TestosteroneUnit get testosteroneUnit => TestosteroneUnit.values[
      _prefs.getInt(_testosteroneUnitKey) ?? defaultTestosteroneUnit.index];

  Future<void> setEstradiolUnit(EstradiolUnit unit) async {
    await _prefs.setInt(_estradiolUnitKey, unit.index);
    notifyListeners();
  }

  Future<void> setTestosteroneUnit(TestosteroneUnit unit) async {
    await _prefs.setInt(_testosteroneUnitKey, unit.index);
    notifyListeners();
  }

  List<Molecule> get customMolecules {
    final jsonString = _prefs.getString(_customMoleculesKey);
    if (jsonString == null) return [];

    final List<dynamic> decoded = jsonDecode(jsonString);
    return decoded
        .map((e) => MoleculeMapper.fromMap(Map<String, dynamic>.from(e)))
        .toList();
  }

  List<Molecule> get allMolecules {
    const builtIn = KnownMolecules.all;
    final custom = customMolecules;
    final Map<String, Molecule> map = {};

    for (final m in [...builtIn, ...custom]) {
      map[m.normalizedName] = m; // remove duplicates
    }

    return map.values.toList();
  }

  Future<void> addCustomMolecule(Molecule molecule) async {
    final existing = customMolecules;

    if (allMolecules.any((m) => m.normalizedName == molecule.normalizedName)) {
      return;
    }

    final updated = [...existing, molecule];
    final jsonString = jsonEncode(updated.map((m) => m.toMap()).toList());

    await _prefs.setString(_customMoleculesKey, jsonString);
    notifyListeners();
  }

  Future<void> removeCustomMolecule(String name) async {
    final updated = customMolecules
        .where((m) => m.normalizedName != name.trim().toLowerCase())
        .toList();

    final jsonString = jsonEncode(updated.map((m) => m.toMap()).toList());

    await _prefs.setString(_customMoleculesKey, jsonString);
    notifyListeners();
  }

  List<Placement> get placementsList {
    final jsonString = _prefs.getString(_placementsListKey);
    if (jsonString == null) return defaultPlacementsList;

    final List<dynamic> decoded = jsonDecode(jsonString);
    return decoded
        .map((e) => PlacementMapper.fromMap(Map<String, dynamic>.from(e)))
        .toList();
  }

  Future<void> setPlacementsList(List<Placement> placements) async {
    final jsonString = jsonEncode(placements.map((p) => p.toMap()).toList());
    final write = _prefs.setString(_placementsListKey, jsonString);
    notifyListeners(); // before await to avoid ui showing old state
    await write;
  }

  List<int> get scheduleOrder {
    final jsonString = _prefs.getString(_scheduleOrderKey);
    if (jsonString == null) return [];

    final List<dynamic> decoded = jsonDecode(jsonString);
    return decoded.cast<int>();
  }

  Future<void> setScheduleOrder(List<int> order) async {
    final jsonString = jsonEncode(order);
    final write = _prefs.setString(_scheduleOrderKey, jsonString);
    notifyListeners(); // before await to avoid ui showing old state
    await write;
  }

  /// The schedules that are kept but switched off: they ask for no intake
  /// and send no reminder.
  Set<int> get disabledScheduleIds => _savedIds(_disabledSchedulesKey);

  Future<void> setScheduleEnabled(int scheduleId, bool isEnabled) {
    return _saveId(_disabledSchedulesKey, scheduleId, isSaved: !isEnabled);
  }

  /// The blood tests that are kept but switched off: they do not calibrate
  /// the simulated levels.
  Set<int> get disabledBloodTestIds => _savedIds(_disabledBloodTestsKey);

  Future<void> setBloodTestEnabled(int bloodTestId, bool isEnabled) {
    return _saveId(_disabledBloodTestsKey, bloodTestId, isSaved: !isEnabled);
  }

  Set<int> _savedIds(String key) {
    final saved = _prefs.getStringList(key) ?? const [];
    return saved.map(int.tryParse).whereType<int>().toSet();
  }

  Future<void> _saveId(String key, int id, {required bool isSaved}) async {
    final ids = _savedIds(key);
    if (isSaved) {
      ids.add(id);
    } else {
      ids.remove(id);
    }
    final saved = [for (final id in ids) id.toString()];
    await _prefs.setStringList(key, saved);
    notifyListeners();
  }

  bool get placementSuggestionPerSchedule =>
      _prefs.getBool(_placementSuggestionPerScheduleKey) ??
      defaultPlacementSuggestionPerSchedule;

  Future<void> setPlacementSuggestionPerSchedule(bool isEnabled) async {
    await _prefs.setBool(_placementSuggestionPerScheduleKey, isEnabled);
    notifyListeners();
  }

  bool get hrtCounterEnabled =>
      _prefs.getBool(_hrtCounterEnabledKey) ?? defaultHrtCounterEnabled;

  Future<void> setHrtCounterEnabled(bool isEnabled) async {
    await _prefs.setBool(_hrtCounterEnabledKey, isEnabled);
    notifyListeners();
  }

  Date? get hrtStartDate {
    final value = _prefs.getString(_hrtStartDateKey);
    return value == null ? null : Date.fromString(value);
  }

  Future<void> setHrtStartDate(Date? date) async {
    if (date == null) {
      await _prefs.remove(_hrtStartDateKey);
    } else {
      await _prefs.setString(_hrtStartDateKey, date.toString());
    }
    notifyListeners();
  }

  bool get calibrationEnabled =>
      _prefs.getBool(_calibrationEnabledKey) ?? defaultCalibrationEnabled;

  Future<void> setCalibrationEnabled(bool isEnabled) async {
    await _prefs.setBool(_calibrationEnabledKey, isEnabled);
    notifyListeners();
  }

  bool get uncertaintyBandEnabled =>
      _prefs.getBool(_uncertaintyBandKey) ?? defaultUncertaintyBand;

  Future<void> setUncertaintyBandEnabled(bool isEnabled) async {
    await _prefs.setBool(_uncertaintyBandKey, isEnabled);
    notifyListeners();
  }

  /// Whether the levels count in the next injection the schedules ask for.
  bool get futureIntakeSimulated =>
      _prefs.getBool(_futureIntakeKey) ?? defaultFutureIntakeSimulated;

  Future<void> setFutureIntakeSimulated(bool isEnabled) async {
    await _prefs.setBool(_futureIntakeKey, isEnabled);
    notifyListeners();
  }

  /// Whether the levels chart goes on with the injections after the next one.
  /// It is kept, but does nothing, while [futureIntakeSimulated] is off.
  bool get recurringIntakesSimulated =>
      _prefs.getBool(_recurringIntakesKey) ?? defaultRecurringIntakesSimulated;

  Future<void> setRecurringIntakesSimulated(bool isEnabled) async {
    await _prefs.setBool(_recurringIntakesKey, isEnabled);
    notifyListeners();
  }

  bool get slimeModeEnabled =>
      _prefs.getBool(_slimeModeEnabledKey) ?? defaultSlimeModeEnabled;

  Future<void> setSlimeModeEnabled(bool isEnabled) async {
    await _prefs.setBool(_slimeModeEnabledKey, isEnabled);
    notifyListeners();
  }

  int get logicalDayStartMinutesRaw =>
      _prefs.getInt(_logicalDayStartMinutesKey) ??
      defaultLogicalDayStartMinutes;

  TimeOfDay get logicalDayStart {
    final minutes = logicalDayStartMinutesRaw;
    return TimeOfDay(hour: minutes ~/ 60, minute: minutes % 60);
  }

  Future<void> setLogicalDayStart(TimeOfDay time) async {
    final minutes = time.hour * 60 + time.minute;
    await _prefs.setInt(_logicalDayStartMinutesKey, minutes);
    logicalDayStartMinutes = minutes; // keep the Date global in sync
    notifyListeners();
  }

  static Future<PreferencesService> init() async {
    final prefs = await SharedPreferences.getInstance();
    await _migrateLegacyUnits(prefs);
    return PreferencesService._(prefs);
  }

  // TODO: remove in later release
  static Future<void> _migrateLegacyUnits(SharedPreferences prefs) async {
    final legacy = prefs.getInt(_unitsTagKey);
    if (legacy == null) return;

    final units = Units.values[legacy];
    if (!prefs.containsKey(_estradiolUnitKey)) {
      await prefs.setInt(_estradiolUnitKey, units.estradiol.index);
    }
    if (!prefs.containsKey(_testosteroneUnitKey)) {
      await prefs.setInt(_testosteroneUnitKey, units.testosterone.index);
    }
    await prefs.remove(_unitsTagKey);
  }
}
