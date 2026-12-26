// SPDX-FileCopyrightText: 2026 Jade M.
//
// SPDX-License-Identifier: AGPL-3.0-only

import 'package:mona/services/preferences_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Where a backup keeps the settings, next to the data of the database.
const String backupPreferencesKey = 'preferences';

bool _isBackedUp(String key) {
  return !PreferencesService.keysKeptOutOfBackups.contains(key);
}

/// The settings a backup carries: all of them but those of the device.
Map<String, Object> preferencesToBackUp(SharedPreferences preferences) {
  final saved = <String, Object>{};
  for (final key in preferences.getKeys().where(_isBackedUp)) {
    final value = preferences.get(key);
    if (value != null) saved[key] = value;
  }
  return saved;
}

/// Replaces the settings with those of a backup. The settings of the device
/// stay as they are.
Future<void> restorePreferences(
  SharedPreferences preferences,
  Map<String, dynamic> saved,
) async {
  final current = preferences.getKeys().where(_isBackedUp).toList();
  for (final key in current) {
    await preferences.remove(key);
  }

  for (final key in saved.keys.where(_isBackedUp)) {
    await _restore(preferences, key, saved[key]);
  }
}

Future<void> _restore(
  SharedPreferences preferences,
  String key,
  Object? value,
) async {
  switch (value) {
    case final bool flag:
      await preferences.setBool(key, flag);
    case final int number:
      await preferences.setInt(key, number);
    case final double number:
      await preferences.setDouble(key, number);
    case final String text:
      await preferences.setString(key, text);
    case final List<dynamic> texts:
      await preferences.setStringList(key, texts.cast<String>().toList());
  }
}
