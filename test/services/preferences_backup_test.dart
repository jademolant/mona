// SPDX-FileCopyrightText: 2026 Jade M.
//
// SPDX-License-Identifier: AGPL-3.0-only

import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:mona/services/preferences_backup.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  Future<SharedPreferences> preferencesWith(Map<String, Object> saved) {
    SharedPreferences.setMockInitialValues(saved);
    return SharedPreferences.getInstance();
  }

  /// What a backup holds once written to a file and read back.
  Map<String, dynamic> throughFile(Map<String, Object> saved) {
    return jsonDecode(jsonEncode(saved)) as Map<String, dynamic>;
  }

  group('preferencesToBackUp', () {
    test('carries every setting but the language', () async {
      final preferences = await preferencesWith({
        'language_tag': 'es',
        'decimal_separator': 'comma',
        'vial_concentration_3': '40',
        'uncertainty_band_enabled': false,
      });

      final saved = preferencesToBackUp(preferences);

      expect(saved, {
        'decimal_separator': 'comma',
        'vial_concentration_3': '40',
        'uncertainty_band_enabled': false,
      });
    });
  });

  group('restorePreferences', () {
    test('brings back each kind of setting', () async {
      final saved = throughFile({
        'uncertainty_band_enabled': false,
        'estradiol_unit': 2,
        'syringe_tick_7': '0.02',
        'schedule_order': ['4', '2'],
      });
      final preferences = await preferencesWith({});

      await restorePreferences(preferences, saved);

      expect(preferences.getBool('uncertainty_band_enabled'), isFalse);
      expect(preferences.getInt('estradiol_unit'), 2);
      expect(preferences.getString('syringe_tick_7'), '0.02');
      expect(preferences.getStringList('schedule_order'), ['4', '2']);
    });

    test('forgets the settings the backup does not have', () async {
      final preferences = await preferencesWith({'syringe_tick_3': '0.02'});

      await restorePreferences(preferences, {});

      expect(preferences.containsKey('syringe_tick_3'), isFalse);
    });

    test('keeps the language of the device', () async {
      final preferences = await preferencesWith({'language_tag': 'es'});

      await restorePreferences(preferences, {'language_tag': 'fr'});

      expect(preferences.getString('language_tag'), 'es');
    });

    test('gives back what was backed up', () async {
      final before = await preferencesWith({
        'decimal_separator': 'comma',
        'slime_mode_enabled': true,
        'logical_day_start_minutes': 300,
      });
      final backedUp = preferencesToBackUp(before);
      final after = await preferencesWith({});

      await restorePreferences(after, throughFile(backedUp));

      expect(preferencesToBackUp(after), backedUp);
    });
  });
}
