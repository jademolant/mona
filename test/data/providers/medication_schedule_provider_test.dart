// SPDX-FileCopyrightText: 2026 Délia Cheminot <delia@cheminot.net>
//
// SPDX-License-Identifier: AGPL-3.0-only AND LicenseRef-Proxy AND LicenseRef-Digital-storefront-exception-1.2

import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mona/data/model/medication_schedule.dart';
import 'package:mona/data/providers/medication_schedule_provider.dart';
import 'package:mona/services/preferences_service.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../fixtures.dart';
import 'generic_repository_mock.dart';

void main() {
  late MedicationScheduleProvider provider;
  late GenericRepositoryMock<MedicationSchedule> repo;
  late PreferencesService preferences;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    preferences = await PreferencesService.init();
    repo = GenericRepositoryMock<MedicationSchedule>();
    provider = MedicationScheduleProvider(
      repository: repo,
      preferences: preferences,
    );

    repo.insert(aMedicationSchedule(id: 1));
    repo.insert(aMedicationSchedule(id: 2));
  });

  group('MedicationScheduleProvider Tests', () {
    test('initialization loads schedules', () async {
      await provider.fetchSchedules();
      expect(provider.schedules.length, repo.items.length);
    });

    test('add inserts a new schedule', () async {
      // Arrange
      final schedule = aMedicationSchedule(id: 3);

      // Act
      await provider.add(schedule);

      // Assert
      expect(provider.schedules, contains(schedule));
    });

    test('updateSchedule updates an existing item', () async {
      // Arrange
      final scheduleToUpdate = repo.items.first;
      final updatedSchedule =
          scheduleToUpdate.copyWith(dose: Decimal.parse('5.0'));

      // Act
      await provider.updateSchedule(updatedSchedule);

      // Assert
      expect(provider.schedules.first.dose, Decimal.parse('5.0'));
    });

    test('deleteScheduleFromId removes the item', () async {
      // Act
      await provider.deleteScheduleFromId(1);

      // Assert
      expect(
        [provider.schedules.length, provider.schedules.first.id],
        [1, 2],
      );
    });

    test('deleteSchedule removes the item by object', () async {
      // Arrange
      final scheduleToDelete = repo.items.first;

      // Act
      await provider.deleteSchedule(scheduleToDelete);

      // Assert
      expect(
        [provider.schedules.length, provider.schedules.first.id],
        [1, 2],
      );
    });
  });

  group('ordering', () {
    test('schedules follow the saved order', () async {
      // Arrange
      await preferences.setScheduleOrder([2, 1]);

      // Act
      await provider.fetchSchedules();

      // Assert
      expect(provider.schedules.map((s) => s.id), [2, 1]);
    });

    test('a schedule missing from the saved order sorts last', () async {
      // Arrange
      await preferences.setScheduleOrder([2]);

      // Act
      await provider.fetchSchedules();

      // Assert
      expect(provider.schedules.map((s) => s.id), [2, 1]);
    });

    test('reorder persists the new order and applies it', () async {
      // Arrange
      await provider.fetchSchedules();

      // Act
      await provider.reorder(0, 2);

      // Assert
      expect(
        [
          provider.schedules.map((s) => s.id).toList(),
          preferences.scheduleOrder
        ],
        [
          [2, 1],
          [2, 1]
        ],
      );
    });

    test('a schedule switched off is kept but no longer in use', () async {
      await provider.fetchSchedules();
      final first = provider.allSchedules.first;
      var listenerNotified = false;
      provider.addListener(() => listenerNotified = true);

      await provider.setEnabled(first, false);

      expect(provider.isEnabled(first), isFalse);
      expect(provider.schedules, isNot(contains(first)));
      expect(provider.allSchedules, contains(first));
      expect(listenerNotified, isTrue);
    });

    test('a schedule switched back on is in use again', () async {
      await provider.fetchSchedules();
      final first = provider.allSchedules.first;

      await provider.setEnabled(first, false);
      await provider.setEnabled(first, true);

      expect(provider.schedules, contains(first));
    });
  });
}
