// SPDX-FileCopyrightText: 2026 Délia Cheminot <delia@cheminot.net>
// SPDX-FileContributor: minipps
// SPDX-FileContributor: Jade M.
//
// SPDX-License-Identifier: AGPL-3.0-only AND LicenseRef-Proxy AND LicenseRef-Digital-storefront-exception-1.2

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mona/data/model/date.dart';
import 'package:mona/data/model/molecule.dart';
import 'package:mona/data/model/placement.dart';
import 'package:mona/services/preferences_service.dart';
import 'package:mona/util/decimal_separator.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../fixtures.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  group('PreferencesService', () {
    group('notificationsEnabled', () {
      test('should return default notifications enabled state when not set',
          () async {
        // Arrange
        final service = await PreferencesService.init();

        // Act
        final enabled = service.notificationsEnabled;

        // Assert
        expect(enabled, PreferencesService.defaultNotificationsEnabled);
      });

      test('should return saved notifications enabled state', () async {
        // Arrange
        final prefs = await SharedPreferences.getInstance();
        await prefs.setBool('notifications_enabled', false);
        final service = await PreferencesService.init();

        // Act
        final enabled = service.notificationsEnabled;

        // Assert
        expect(enabled, isFalse);
      });
    });

    group('setNotificationsEnabled', () {
      test('should set notifications enabled and notify listeners', () async {
        // Arrange
        final service = await PreferencesService.init();
        var listenerNotified = false;
        service.addListener(() {
          listenerNotified = true;
        });

        // Act
        await service.setNotificationsEnabled(false);

        // Assert
        expect(service.notificationsEnabled, isFalse);
        expect(listenerNotified, isTrue);
      });
    });

    group('molecules', () {
      test('should return empty list when nothing saved', () async {
        // Arrange
        final service = await PreferencesService.init();

        // Act
        final molecules = service.customMolecules;

        // Assert
        expect(molecules, isEmpty);
      });

      test('should return saved custom molecules', () async {
        // Arrange
        final prefs = await SharedPreferences.getInstance();

        final jsonString = jsonEncode([
          {
            'name': 'nulcac2',
            'massUnit': 'mg',
          }
        ]);
        await prefs.setString('custom_molecules', jsonString);

        final service = await PreferencesService.init();

        // Act
        final molecules = service.customMolecules;

        // Assert
        expect(molecules, contains(aMolecule(name: 'nulcac2')));
      });

      test('should add new custom molecule', () async {
        // Arrange
        final service = await PreferencesService.init();

        // Act
        await service.addCustomMolecule(aMolecule(name: 'nulcac2'));

        expect(service.customMolecules, contains(aMolecule(name: 'nulcac2')));
      });

      test('should not add duplicate molecule', () async {
        // Arrange
        final service = await PreferencesService.init();
        await service.addCustomMolecule(aMolecule(name: 'nulcac2'));

        // Act
        await service.addCustomMolecule(aMolecule(name: 'Nulcac2'));

        // Assert
        expect(
            service.customMolecules
                .map((m) => m.name)
                .toList()
                .where((n) => n == 'nulcac2')
                .length,
            1);
      });

      test('should remove molecule by normalized name', () async {
        // Arrange
        final service = await PreferencesService.init();
        final molecule = aMolecule(name: 'DeleteMe');
        await service.addCustomMolecule(molecule);

        // Act
        await service.removeCustomMolecule('deleteme');

        // Assert
        expect(service.customMolecules, isEmpty);
      });

      test('should merge built-in and custom without duplicates', () async {
        // Arrange
        final service = await PreferencesService.init();

        final custom = aMolecule(name: 'bicanul');
        final customDuplicate = aMolecule(name: 'Estradiol');
        // built-in is named 'estradiol'

        await service.addCustomMolecule(custom);
        await service.addCustomMolecule(customDuplicate);

        // Act
        final all = service.allMolecules;

        // Assert
        expect(
            all,
            unorderedEquals([
              ...KnownMolecules.all,
              custom,
            ]));
      });
    });

    group('savedLanguageTag', () {
      test('returns null when unset or empty', () async {
        // Arrange
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('language_tag', '');

        // Act
        final service = await PreferencesService.init();

        // Assert
        expect(service.savedLanguageTag, isNull);
      });

      test('returns stored tag', () async {
        // Arrange
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('language_tag', 'fr');

        // Act
        final service = await PreferencesService.init();

        // Assert
        expect(service.savedLanguageTag, 'fr');
      });

      test('setSavedLanguageTag clears when null', () async {
        // Arrange
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('language_tag', 'de');
        final service = await PreferencesService.init();

        // Act
        await service.setSavedLanguageTag(null);

        // Assert
        expect(service.savedLanguageTag, isNull);
      });
    });

    group('placementsList', () {
      test('defaults to left and right when nothing saved', () async {
        // Arrange
        final service = await PreferencesService.init();

        // Act
        final placements = service.placementsList;

        // Assert
        expect(placements, const [
          PresetPlacement(PlacementPreset.left),
          PresetPlacement(PlacementPreset.right),
        ]);
      });

      test('returns saved sites (preset + custom)', () async {
        // Arrange
        final placements = [
          const PresetPlacement(PlacementPreset.leftThigh),
          const CustomPlacement('belly'),
        ];
        final service = await PreferencesService.init();
        await service.setPlacementsList(placements);

        // Act
        final reloaded = (await PreferencesService.init()).placementsList;

        // Assert
        expect(reloaded, placements);
      });

      test('notifies listeners synchronously, before the write completes',
          () async {
        // Arrange
        final service = await PreferencesService.init();
        var notified = false;
        service.addListener(() => notified = true);

        // Act
        final write =
            service.setPlacementsList(const [CustomPlacement('belly')]);

        // Assert
        expect(notified, isTrue);
        await write;
      });
    });

    group('scheduleOrder', () {
      test('defaults to empty when nothing saved', () async {
        // Arrange
        final service = await PreferencesService.init();

        // Act
        final order = service.scheduleOrder;

        // Assert
        expect(order, isEmpty);
      });

      test('round-trips the saved order', () async {
        // Arrange
        final service = await PreferencesService.init();
        await service.setScheduleOrder([3, 1, 2]);

        // Act
        final reloaded = (await PreferencesService.init()).scheduleOrder;

        // Assert
        expect(reloaded, [3, 1, 2]);
      });

      test('notifies listeners synchronously, before the write completes',
          () async {
        // Arrange
        final service = await PreferencesService.init();
        var notified = false;
        service.addListener(() => notified = true);

        // Act
        final write = service.setScheduleOrder([2, 1]);

        // Assert
        expect(notified, isTrue);
        await write;
      });
    });

    group('placementSuggestionPerSchedule', () {
      test('defaults to false', () async {
        // Arrange
        final service = await PreferencesService.init();

        // Act
        final perMedicine = service.placementSuggestionPerSchedule;

        // Assert
        expect(perMedicine, isFalse);
      });

      test('returns the saved value', () async {
        // Arrange
        final service = await PreferencesService.init();
        await service.setPlacementSuggestionPerSchedule(true);

        // Act
        final reloaded =
            (await PreferencesService.init()).placementSuggestionPerSchedule;

        // Assert
        expect(reloaded, isTrue);
      });
    });

    group('hrtCounterEnabled', () {
      test('defaults to true when not set', () async {
        // Arrange
        final service = await PreferencesService.init();

        // Act
        final enabled = service.hrtCounterEnabled;

        // Assert
        expect(enabled, PreferencesService.defaultHrtCounterEnabled);
      });

      test('round-trips the saved value and notifies listeners', () async {
        // Arrange
        final service = await PreferencesService.init();
        var listenerNotified = false;
        service.addListener(() => listenerNotified = true);

        // Act
        await service.setHrtCounterEnabled(false);

        // Assert
        expect([service.hrtCounterEnabled, listenerNotified], [false, true]);
      });
    });

    group('hrtStartDate', () {
      test('round-trips the saved date, then clears it', () async {
        // Arrange
        final service = await PreferencesService.init();
        final date = Date(year: 2024, month: 3, day: 15);

        // Act
        await service.setHrtStartDate(date);
        final saved = service.hrtStartDate;
        await service.setHrtStartDate(null);

        // Assert
        expect([saved, service.hrtStartDate], [date, null]);
      });
    });

    group('hormone units', () {
      test('default when nothing saved', () async {
        // Arrange
        final service = await PreferencesService.init();

        // Act
        final units = [service.estradiolUnit, service.testosteroneUnit];

        // Assert
        expect(units, [
          PreferencesService.defaultEstradiolUnit,
          PreferencesService.defaultTestosteroneUnit,
        ]);
      });
    });

    group('logicalDayStart', () {
      tearDown(() => logicalDayStartMinutes = 240);

      test('defaults to 4:00am when not set', () async {
        // Arrange
        final service = await PreferencesService.init();

        // Act
        final start = service.logicalDayStart;

        // Assert
        expect(start, const TimeOfDay(hour: 4, minute: 0));
      });

      test('round-trips the saved value and notifies listeners', () async {
        // Arrange
        final service = await PreferencesService.init();
        var listenerNotified = false;
        service.addListener(() => listenerNotified = true);

        // Act
        await service.setLogicalDayStart(const TimeOfDay(hour: 6, minute: 30));

        // Assert
        expect(
          [service.logicalDayStart, listenerNotified],
          [const TimeOfDay(hour: 6, minute: 30), true],
        );
      });

      test('setLogicalDayStart syncs the Date global', () async {
        // Arrange
        final service = await PreferencesService.init();

        // Act
        await service.setLogicalDayStart(const TimeOfDay(hour: 6, minute: 30));

        // Assert
        expect(logicalDayStartMinutes, 390);
      });
    });

    group('uncertaintyBandEnabled', () {
      test('defaults to shown when not set', () async {
        // Arrange
        final service = await PreferencesService.init();

        // Act
        final enabled = service.uncertaintyBandEnabled;

        // Assert
        expect(enabled, PreferencesService.defaultUncertaintyBand);
      });

      test('returns the saved value and notifies listeners', () async {
        // Arrange
        final service = await PreferencesService.init();
        var listenerNotified = false;
        service.addListener(() {
          listenerNotified = true;
        });

        // Act
        await service.setUncertaintyBandEnabled(false);

        // Assert
        expect(service.uncertaintyBandEnabled, isFalse);
        expect(listenerNotified, isTrue);
      });
    });

    group('futureIntakeSimulated', () {
      test('defaults to the next intake alone', () async {
        final service = await PreferencesService.init();

        expect(service.futureIntakeSimulated, isTrue);
        expect(service.recurringIntakesSimulated, isFalse);
      });

      test('remembers each switch and notifies listeners', () async {
        final service = await PreferencesService.init();
        var notifications = 0;
        service.addListener(() => notifications++);

        await service.setRecurringIntakesSimulated(true);
        await service.setFutureIntakeSimulated(false);

        expect(service.futureIntakeSimulated, isFalse);
        expect(service.recurringIntakesSimulated, isTrue);
        expect(notifications, 2);
      });
    });

    group('vialConcentration', () {
      test('is the usual one for a schedule that never had one', () async {
        // Arrange
        final service = await PreferencesService.init();

        // Act & Assert
        expect(service.vialConcentration(1), '40');
      });

      test('is shared by the intakes that have no schedule', () async {
        // Arrange
        final service = await PreferencesService.init();

        // Act
        await service.setVialConcentration(null, '10');

        // Assert
        expect(service.vialConcentration(null), '10');
        expect(service.vialConcentration(1), '40');
      });

      test('stays empty once it was emptied', () async {
        // Arrange
        final service = await PreferencesService.init();

        // Act
        await service.setVialConcentration(1, '');

        // Assert
        expect(service.vialConcentration(1), '');
      });

      test('is kept for each schedule and notifies listeners', () async {
        // Arrange
        final service = await PreferencesService.init();
        var listenerNotified = false;
        service.addListener(() {
          listenerNotified = true;
        });

        // Act
        await service.setVialConcentration(1, '20');

        // Assert
        expect(service.vialConcentration(1), '20');
        expect(service.vialConcentration(2), '40');
        expect(listenerNotified, isTrue);
      });
    });

    group('disabledScheduleIds', () {
      test('is empty until a schedule is switched off', () async {
        // Arrange
        final service = await PreferencesService.init();

        // Act & Assert
        expect(service.disabledScheduleIds, isEmpty);
      });

      test('keeps the schedules switched off and notifies', () async {
        // Arrange
        final service = await PreferencesService.init();
        var listenerNotified = false;
        service.addListener(() {
          listenerNotified = true;
        });

        // Act
        await service.setScheduleEnabled(3, false);
        await service.setScheduleEnabled(5, false);
        await service.setScheduleEnabled(3, true);

        // Assert
        expect(service.disabledScheduleIds, {5});
        expect(listenerNotified, isTrue);
      });
    });

    group('disabledBloodTestIds', () {
      test('keeps the tests switched off, apart from the schedules', () async {
        // Arrange
        final service = await PreferencesService.init();

        // Act
        await service.setBloodTestEnabled(3, false);
        await service.setBloodTestEnabled(5, false);
        await service.setBloodTestEnabled(3, true);

        // Assert
        expect(service.disabledBloodTestIds, {5});
        expect(service.disabledScheduleIds, isEmpty);
      });
    });

    group('decimalSeparator', () {
      test('is the point until one is chosen', () async {
        // Arrange
        final service = await PreferencesService.init();

        // Act & Assert
        expect(service.decimalSeparator, DecimalSeparator.point);
      });

      test('keeps the chosen one and notifies listeners', () async {
        // Arrange
        final service = await PreferencesService.init();
        var listenerNotified = false;
        service.addListener(() {
          listenerNotified = true;
        });

        // Act
        await service.setDecimalSeparator(DecimalSeparator.comma);

        // Assert
        expect(service.decimalSeparator, DecimalSeparator.comma);
        expect(listenerNotified, isTrue);
      });
    });

    group('syringeTick', () {
      test('is the usual one when no syringe ever had one', () async {
        // Arrange
        final service = await PreferencesService.init();

        // Act & Assert
        expect(service.syringeTick(null), '0.01');
        expect(service.syringeTick(7), '0.01');
      });

      test('is kept for each syringe of the supplies', () async {
        // Arrange
        final service = await PreferencesService.init();

        // Act
        await service.setSyringeTick(7, '0.05');
        await service.setSyringeTick(8, '0.02');

        // Assert
        expect(service.syringeTick(7), '0.05');
        expect(service.syringeTick(8), '0.02');
      });

      test('falls back to the syringe that is not in the supplies', () async {
        // Arrange
        final service = await PreferencesService.init();

        // Act
        await service.setSyringeTick(null, '0.05');
        await service.setSyringeTick(7, '0.01');

        // Assert
        expect(service.syringeTick(null), '0.05');
        expect(service.syringeTick(7), '0.01');
        expect(service.syringeTick(8), '0.05');
      });

      test('notifies listeners', () async {
        // Arrange
        final service = await PreferencesService.init();
        var listenerNotified = false;
        service.addListener(() {
          listenerNotified = true;
        });

        // Act
        await service.setSyringeTick(7, '0.01');

        // Assert
        expect(listenerNotified, isTrue);
      });
    });
  });
}
