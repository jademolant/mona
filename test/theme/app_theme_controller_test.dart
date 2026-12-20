// SPDX-FileCopyrightText: 2026 Jade M.
//
// SPDX-License-Identifier: AGPL-3.0-only

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mona/services/preferences_service.dart';
import 'package:mona/theme/app_theme_controller.dart';
import 'package:mona/theme/default_color_schemes.dart';
import 'package:mona/theme/violet_color_schemes.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  Future<ColorScheme> lightSchemeWith(Map<String, Object> saved) async {
    SharedPreferences.setMockInitialValues(saved);
    final preferences = await PreferencesService.init();
    final provider = AppThemeProvider(preferences);

    final themes = provider.buildThemeData(systemLight: null, systemDark: null);
    return themes.theme.colorScheme;
  }

  group('AppThemeProvider', () {
    test('uses the default colors when no theme is chosen', () async {
      final scheme = await lightSchemeWith({});

      expect(scheme.primary, DefaultColorSchemes.light.primary);
    });

    test('uses the violet colors when the violet theme is on', () async {
      final scheme = await lightSchemeWith({'violet_theme_enabled': true});

      expect(scheme.primary, VioletColorSchemes.light.primary);
      expect(scheme.surface, VioletColorSchemes.light.surface);
    });

    test('prefers the violet theme to the custom theme', () async {
      final scheme = await lightSchemeWith({
        'violet_theme_enabled': true,
        'custom_theme_enabled': true,
      });

      expect(scheme.primary, VioletColorSchemes.light.primary);
    });
  });
}
