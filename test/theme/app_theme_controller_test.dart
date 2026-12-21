// SPDX-FileCopyrightText: 2026 Jade M.
//
// SPDX-License-Identifier: AGPL-3.0-only

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mona/services/preferences_service.dart';
import 'package:mona/theme/app_theme_controller.dart';
import 'package:mona/theme/custom_theme_settings.dart';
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

  Map<String, Object> customTheme(CustomThemeSettings settings) {
    return {
      'custom_theme_enabled': true,
      'custom_theme_settings': jsonEncode(settings.toJson()),
    };
  }

  group('AppThemeProvider', () {
    test('uses the default colors when no theme is chosen', () async {
      final scheme = await lightSchemeWith({});

      expect(scheme.primary, DefaultColorSchemes.light.primary);
    });

    test('uses the fixed violet colors for the violet variant', () async {
      const settings = CustomThemeSettings(isViolet: true);

      final scheme = await lightSchemeWith(customTheme(settings));

      expect(scheme.primary, VioletColorSchemes.light.primary);
      expect(scheme.surface, VioletColorSchemes.light.surface);
    });

    test('derives the colors from the seed for the other variants', () async {
      const settings = CustomThemeSettings(seedArgb: 0xFF00FF00);

      final scheme = await lightSchemeWith(customTheme(settings));

      expect(scheme.primary, isNot(VioletColorSchemes.light.primary));
      expect(scheme.primary, isNot(DefaultColorSchemes.light.primary));
    });
  });

  group('CustomThemeSettings', () {
    test('keeps the violet variant through its saved form', () {
      const settings = CustomThemeSettings(isViolet: true);

      final restored = CustomThemeSettings.fromJson(settings.toJson());

      expect(restored.isViolet, isTrue);
    });

    test('reads settings saved before the violet variant existed', () {
      final saved = const CustomThemeSettings().toJson();
      saved.remove(CustomThemeSettings.jsonKeyViolet);

      final restored = CustomThemeSettings.fromJson(saved);

      expect(restored.isViolet, isFalse);
    });

    test('leaving the violet variant keeps the seed', () {
      const settings = CustomThemeSettings(
        seedArgb: 0xFF123456,
        isViolet: true,
      );

      final left = settings.copyWith(isViolet: false);

      expect(left.isViolet, isFalse);
      expect(left.seedArgb, 0xFF123456);
    });
  });
}
