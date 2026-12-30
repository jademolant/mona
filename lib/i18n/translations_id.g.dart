///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import

import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:slang/generated.dart';
import 'translations.g.dart';

// Path: <root>
class TranslationsId extends Translations
    with BaseTranslations<AppLocale, Translations> {
  /// You can call this constructor and build your own translation instance of this locale.
  /// Constructing via the enum [AppLocale.build] is preferred.
  TranslationsId(
      {Map<String, Node>? overrides,
      PluralResolver? cardinalResolver,
      PluralResolver? ordinalResolver,
      TranslationMetadata<AppLocale, Translations>? meta})
      : assert(overrides == null,
            'Set "translation_overrides: true" in order to enable this feature.'),
        $meta = meta ??
            TranslationMetadata(
              locale: AppLocale.id,
              overrides: overrides ?? {},
              cardinalResolver: cardinalResolver,
              ordinalResolver: ordinalResolver,
            ),
        super(
            cardinalResolver: cardinalResolver,
            ordinalResolver: ordinalResolver) {
    super.$meta.setFlatMapFunction(
        $meta.getTranslation); // copy base translations to super.$meta
    $meta.setFlatMapFunction(_flatMapFunction);
  }

  /// Metadata for the translations of <id>.
  @override
  final TranslationMetadata<AppLocale, Translations> $meta;

  /// Access flat map
  @override
  dynamic operator [](String key) =>
      $meta.getTranslation(key) ?? super.$meta.getTranslation(key);

  late final TranslationsId _root = this; // ignore: unused_field

  @override
  TranslationsId $copyWith(
          {TranslationMetadata<AppLocale, Translations>? meta}) =>
      TranslationsId(meta: meta ?? this.$meta);

  // Translations
  @override
  String get nav_intakes => 'Asupan';
  @override
  String get nav_levels => 'Kadar';
  @override
  String get nav_supplies => 'Persediaan';
  @override
  String get takeAnIntake => 'Catat asupan';
  @override
  String get addAnItem => 'Tambah item';
  @override
  String get empty_home => 'Mulai dengan menambahkan jadwal di Pengaturan';
  @override
  String get allDone => 'Semua beres!';
  @override
  String get noIntakesDue => 'Tidak ada asupan hari ini';
  @override
  String get upcoming => 'Mendatang';
  @override
  String get asNeeded => 'Sesuai kebutuhan';
  @override
  String get taken => 'Sudah diminum';
  @override
  String get yesterday => 'kemarin';
  @override
  String get tomorrow => 'besok';
  @override
  String get lastTaken => 'Terakhir diminum';
  @override
  String get neverTakenYet => 'Belum pernah diminum';
  @override
  String get scheduleFrequencyDaily => 'Harian';
  @override
  String get scheduleFrequencyDailyDescription =>
      'Setiap hari, pada waktu tertentu';
  @override
  String get scheduleFrequencyInterval => 'Interval';
  @override
  String get scheduleFrequencyIntervalDescription => 'Setiap beberapa hari';
  @override
  String get scheduleFrequencyWeekly => 'Mingguan';
  @override
  String get scheduleFrequencyWeeklyDescription =>
      'Hari tertentu dalam seminggu';
  @override
  String get scheduleFrequencyMonthly => 'Bulanan';
  @override
  String get scheduleFrequencyMonthlyDescription =>
      'Hari yang sama setiap bulan';
  @override
  String get scheduleFrequencyAsNeeded => 'Sesuai kebutuhan';
  @override
  String get scheduleFrequencyAsNeededDescription => 'Tanpa jadwal tetap';
  @override
  String get newUpdateAvailable => 'Pembaruan baru tersedia!';
  @override
  String get goToSettings => 'Buka Pengaturan';
  @override
  String get settingsTitle => 'Pengaturan';
  @override
  String get notifications => 'Notifikasi';
  @override
  String get schedulesAndNotifications => 'Jadwal & notifikasi';
  @override
  String get general => 'Umum';
  @override
  String get schedules => 'Jadwal';
  @override
  String get noSchedules => 'Tidak ada jadwal';
  @override
  String get language => 'Bahasa';
  @override
  String get languageFollowDevice => 'Ikuti bahasa perangkat';
  @override
  String get enableNotifications => 'Aktifkan notifikasi';
  @override
  String get enableNotificationsDescription => 'Kirim pengingat';
  @override
  String get anchorToLastIntake => 'Hitung ulang berdasarkan asupan terakhir';
  @override
  String get anchorToLastIntakeDescription =>
      'Menjadwalkan asupan berikutnya satu interval penuh setelah asupan terakhir';
  @override
  String get notificationsDisabledTitle => 'Notifikasi dinonaktifkan';
  @override
  String get clickToOpenSettings => 'Klik untuk membuka pengaturan';
  @override
  String get exactRemindersDisabled => 'Waktu pengingat tepat dinonaktifkan';
  @override
  String get remindersDelayed =>
      'Pengingat mungkin sedikit terlambat. Ketuk untuk membuka pengaturan.';
  @override
  String get medicalSettings => 'Pengaturan medis';
  @override
  String get theme => 'Tema';
  @override
  String get themeCustomizeColors => 'Sesuaikan warna aplikasi';
  @override
  String get customThemeEnabled => 'Tema kustom';
  @override
  String get themeGenerate => 'Buat';
  @override
  String get themeVariant => 'Varian';
  @override
  String get themeContrast => 'Kontras';
  @override
  String get themeContrastStandard => 'Standar';
  @override
  String get themeContrastMedium => 'Sedang';
  @override
  String get themeContrastHigh => 'Tinggi';
  @override
  String get autoUpdate => 'Pembaruan otomatis';
  @override
  String get autoUpdateDescription =>
      'Periksa pembaruan baru secara otomatis saat aplikasi dibuka';
  @override
  String get checkForUpdates => 'Periksa pembaruan';
  @override
  String get checkForUpdatesDescription =>
      'Periksa versi terbaru secara manual\nIni akan menghubungkan Anda ke Internet\n(Tidak ada data yang dikirim)';
  @override
  String appVersion({required Object version}) => 'Mona versi ${version}';
  @override
  String get getInvolved => 'Ikut berkontribusi';
  @override
  String get reportBug => 'Laporkan bug';
  @override
  String get reportBugDescription => 'Buka issue di GitHub';
  @override
  String get translateApp => 'Terjemahkan aplikasi';
  @override
  String get translateAppDescription => 'Bantu terjemahkan Mona di Weblate';
  @override
  String get missingTranslation => 'Ada terjemahan yang kurang?';
  @override
  String get donate => 'Donasi';
  @override
  String get donateDescription => 'Dukung Mona di Ko-fi';
  @override
  String get backupSaved => 'Cadangan disimpan';
  @override
  String exportFailed({required Object error}) => 'Gagal mengekspor: ${error}';
  @override
  String get importDataTitle => 'Impor data';
  @override
  String get importDataSubtitle => 'Pulihkan data dari cadangan JSON';
  @override
  String get importDataOverwriteWarning =>
      'Ini akan menimpa semua data Anda saat ini dengan cadangan. Tindakan ini tidak dapat dibatalkan. Lanjutkan?';
  @override
  String get importConfirm => 'Impor';
  @override
  String get importSuccessfulTitle => 'Impor berhasil';
  @override
  String get importRestartRequired =>
      'Mulai ulang aplikasi untuk menerapkan data yang dipulihkan.';
  @override
  String get closeApp => 'Tutup aplikasi';
  @override
  String importFailed({required Object error}) => 'Gagal mengimpor: ${error}';
  @override
  String get updates => 'Pembaruan';
  @override
  String get dataManagement => 'Pengelolaan data';
  @override
  String get exportDataTitle => 'Ekspor data';
  @override
  String get exportDataSubtitle => 'Simpan data Anda ke berkas JSON';
  @override
  String get units => 'Satuan';
  @override
  String get updateNoCompatibleApk =>
      'Tidak ada pembaruan yang kompatibel untuk perangkat Anda.';
  @override
  String get updateAppUpToDate => 'Aplikasi Anda sudah versi terbaru!';
  @override
  String get updateCheckNetworkError =>
      'Tidak dapat memeriksa pembaruan saat ini.';
  @override
  String get updateDialogTitle => 'Pembaruan tersedia';
  @override
  String updateDialogBody({required Object latest, required Object current}) =>
      'Versi ${latest} tersedia! (Saat ini: ${current})\n\nPembaruan yang kompatibel dengan perangkat Anda siap dipasang.';
  @override
  String get updateDownloadAndInstall => 'Unduh & pasang';
  @override
  String get updateInstallPermissionRequired =>
      'Izin diperlukan untuk memasang pembaruan.';
  @override
  String get updateDownloadingTitle => 'Mengunduh pembaruan...';
  @override
  String updateFailedOpenInstaller({required Object message}) =>
      'Gagal membuka pemasang: ${message}';
  @override
  String get updateDownloadFailed => 'Unduhan gagal. Periksa koneksi Anda.';
  @override
  String get secretSettings => 'Pengaturan rahasia';
  @override
  String get slimeMode => 'Mode slime';
  @override
  String notificationMedicationReminderTitle({required Object scheduleName}) =>
      'Waktunya ${scheduleName}';
  @override
  String notificationMedicationReminderBodyDate({required Object date}) =>
      'Dijadwalkan pada ${date}';
  @override
  String notificationMedicationReminderBodyTime({required Object time}) =>
      'Dijadwalkan pukul ${time}';
  @override
  String notificationMedicationReminderBodyWeekday({required Object weekday}) =>
      'Dijadwalkan pada ${weekday}';
  @override
  String get addSchedule => 'Tambah jadwal';
  @override
  String get addScheduleToGetStarted => 'Tambahkan jadwal untuk memulai.';
  @override
  String get newSchedule => 'Jadwal baru';
  @override
  String get every => 'Setiap';
  @override
  String get days => 'hari';
  @override
  String get dayOfMonth => 'Tanggal dalam bulan';
  @override
  String get months => 'bulan';
  @override
  String get startDate => 'Tanggal mulai';
  @override
  String get pickATime => 'Pilih waktu';
  @override
  String get addIntakeTime => 'Tambah waktu';
  @override
  String get editScheduleInfo => 'Ubah info jadwal';
  @override
  String get scheduling => 'Penjadwalan';
  @override
  String get editSchedule => 'Ubah jadwal';
  @override
  String deleteSchedule({required Object name}) => 'Hapus ${name}?';
  @override
  String get addNotification => 'Tambah notifikasi';
  @override
  String get empty_intakes => 'Asupan yang sudah diminum akan muncul di sini';
  @override
  String get LevelsCalibration => 'Kalibrasi';
  @override
  String get LevelsCalibrationDescription =>
      'Kalibrasi simulator berdasarkan tes darah';
  @override
  String get HrtCounter => 'Lama menjalani HRT';
  @override
  String get HrtCounterDescription =>
      'Tampilkan sudah berapa lama Anda menjalani HRT dan jumlah asupan Anda';
  @override
  String get hrtStartDate => 'Tanggal mulai HRT';
  @override
  String get hrtStartDateDefault => 'Tanggal asupan pertama Anda';
  @override
  String get hrtWidgetPlaceholder =>
      'Buka Mona untuk mencatat asupan pertama Anda';
  @override
  String get hrtWidgetPreviewSample => 'Menjalani HRT selama 8 bulan';
  @override
  String get hrtWidgetPreviewIntakeSample => '16 asupan tercatat';
  @override
  String get startOfDay => 'Awal hari';
  @override
  String startOfDayDescription({required Object time}) =>
      'Waktu sebelum ${time} dihitung sebagai hari sebelumnya';
  @override
  String get chooseSchedule => 'Pilih jadwal';
  @override
  String get addSchedulesFirst => 'Tambahkan jadwal terlebih dahulu.';
  @override
  String get editIntake => 'Ubah asupan';
  @override
  String get date => 'Tanggal';
  @override
  String get amount => 'Jumlah';
  @override
  String get takenAmount => 'Jumlah yang diminum';
  @override
  String get wastedAmount => 'Jumlah terbuang';
  @override
  String get addWastedAmount => 'Tambah jumlah terbuang';
  @override
  String get none => 'Tidak ada';
  @override
  String get clear => 'Hapus';
  @override
  String get supplyItem => 'Item persediaan';
  @override
  String get chooseItem => 'Pilih item';
  @override
  String get noItemsToAdd => 'Tidak ada item';
  @override
  String get injectionSide => 'Sisi suntikan';
  @override
  String get deleteIntake => 'Hapus asupan ini?';
  @override
  String takeMedication({required Object scheduleName}) =>
      'Minum ${scheduleName}';
  @override
  String get takeIntake => 'Catat asupan';
  @override
  String get intakeRecorded => 'Asupan tercatat';
  @override
  String get deadSpace => 'Ruang mati';
  @override
  String get addDeadSpace => 'Tambah ruang mati';
  @override
  String get suggested => 'Disarankan';
  @override
  String get deadSpaceStandard => 'Standar';
  @override
  String get deadSpaceLowDeadSpaceSyringe => 'Spuit ruang mati rendah';
  @override
  String get deadSpaceLowDeadSpaceNeedle => 'Jarum ruang mati rendah';
  @override
  String get deadSpaceFixedNeedle => 'Spuit jarum tetap';
  @override
  String get deadSpaceCustom => 'Kustom';
  @override
  String get enterDeadSpace => 'Masukkan ruang mati';
  @override
  String get notes => 'Catatan';
  @override
  String get injectionType => 'Jenis suntikan';
  @override
  String get intramuscular => 'Intramuskular';
  @override
  String get subcutaneous => 'Subkutan';
  @override
  String get empty_levels =>
      'Tambahkan tes darah atau catat suntikan estradiol untuk memulai';
  @override
  String get bloodTestsTitle => 'Tes darah';
  @override
  String get estradiolLevelsTitle => 'Kadar estradiol';
  @override
  String get week => 'Mg';
  @override
  String get twoWeeks => '2 Mg';
  @override
  String get threeMonths => '3 Bl';
  @override
  String get sixMonths => '6 Bl';
  @override
  String get month => 'Bl';
  @override
  String get year => 'Th';
  @override
  String get empty_blood_tests =>
      'Tes darah yang sudah dilakukan akan muncul di sini. Mulai dengan tombol Tambah!';
  @override
  String get addBloodTest => 'Tambah tes darah';
  @override
  String get editBloodTest => 'Ubah tes darah';
  @override
  String get newBloodTest => 'Tes darah baru';
  @override
  String get deleteBloodTest => 'Hapus tes darah ini?';
  @override
  String get estradiolLevelLabel => 'Kadar estradiol';
  @override
  String get testosteroneLevelLabel => 'Kadar testosteron';
  @override
  String get bloodTestDateLabel => 'Tanggal tes';
  @override
  String chartNowConcentration({required Object value}) => 'Sekarang ${value}';
  @override
  String get empty_supplies =>
      'Tidak ada persediaan. Tambahkan item untuk memulai.';
  @override
  String get newItem => 'Item baru';
  @override
  String get adminRoute => 'Rute pemberian';
  @override
  String get totalAmount => 'Jumlah total';
  @override
  String get concentration => 'Konsentrasi';
  @override
  String dosePerUnitLabel({required Object unit}) => 'Dosis per ${unit}';
  @override
  String get editItem => 'Ubah item';
  @override
  String get usedAmount => 'Jumlah terpakai';
  @override
  String deleteItem({required Object name}) => 'Hapus ${name}?';
  @override
  String get allItemsFilter => 'Semua';
  @override
  String get medicationItemsFilter => 'Obat';
  @override
  String get genericItems => 'Barang habis pakai';
  @override
  String get medicationItemType => 'Obat';
  @override
  String get genericItemType => 'Barang habis pakai';
  @override
  String get supplyType => 'Jenis';
  @override
  String get syringe => 'Spuit';
  @override
  String get wipe => 'Tisu alkohol';
  @override
  String get needle => 'Jarum';
  @override
  String get gloves => 'Sarung tangan';
  @override
  String get bandage => 'Plester';
  @override
  String get syringeType => 'Jenis spuit';
  @override
  String get needleType => 'Jenis jarum';
  @override
  String get notSpecified => 'Tidak ditentukan';
  @override
  String get syringeTypeStandard => 'Standar';
  @override
  String get syringeTypeLowDeadSpace => 'Ruang mati rendah';
  @override
  String get syringeTypeFixedNeedle => 'Jarum tetap';
  @override
  String get needleTypeStandard => 'Standar';
  @override
  String get needleTypeLowDeadSpace => 'Ruang mati rendah';
  @override
  String get add => 'Tambah';
  @override
  String get save => 'Simpan';
  @override
  String get cancel => 'Batal';
  @override
  String get ok => 'OK';
  @override
  String get next => 'Lanjut';
  @override
  String get delete => 'Hapus';
  @override
  String get deleteElement => 'Hapus item ini?';
  @override
  String get irreversibleAction => 'Tindakan ini tidak dapat dibatalkan.';
  @override
  String get name => 'Nama';
  @override
  String get molecule => 'Molekul';
  @override
  String get ester => 'Ester';
  @override
  String get estradiol => 'Estradiol';
  @override
  String get progesterone => 'Progesteron';
  @override
  String get testosterone => 'Testosteron';
  @override
  String get nandrolone => 'Nandrolon';
  @override
  String get dihydrotestosterone => 'Dihidrotestosteron';
  @override
  String get spironolactone => 'Spironolakton';
  @override
  String get cyproteroneAcetate => 'Siproteron asetat';
  @override
  String get leuprorelinAcetate => 'Leuprorelin asetat';
  @override
  String get bicalutamide => 'Bikalutamid';
  @override
  String get decapeptyl => 'Decapeptyl';
  @override
  String get raloxifene => 'Raloksifen';
  @override
  String get tamoxifen => 'Tamoksifen';
  @override
  String get finasteride => 'Finasterid';
  @override
  String get dutasteride => 'Dutasterid';
  @override
  String get minoxidil => 'Minoksidil';
  @override
  String get pioglitazone => 'Pioglitazon';
  @override
  String get enanthate => 'Enantat';
  @override
  String get valerate => 'Valerat';
  @override
  String get cypionate => 'Sipionat';
  @override
  String get undecylate => 'Undesilat';
  @override
  String get benzoate => 'Benzoat';
  @override
  String get cypionateSuspension => 'Suspensi sipionat';
  @override
  String get medicationEstradiolEnanthate => 'Estradiol enantat';
  @override
  String get medicationEstradiolValerate => 'Estradiol valerat';
  @override
  String get medicationEstradiolCypionate => 'Estradiol sipionat';
  @override
  String get medicationEstradiolUndecylate => 'Estradiol undesilat';
  @override
  String get medicationEstradiolBenzoate => 'Estradiol benzoat';
  @override
  String get medicationEstradiolCypionateSuspension =>
      'Suspensi estradiol sipionat';
  @override
  String get medicationTestosteroneEnanthate => 'Testosteron enantat';
  @override
  String get medicationTestosteroneValerate => 'Testosteron valerat';
  @override
  String get medicationTestosteroneCypionate => 'Testosteron sipionat';
  @override
  String get medicationTestosteroneUndecylate => 'Testosteron undesilat';
  @override
  String get medicationTestosteroneBenzoate => 'Testosteron benzoat';
  @override
  String get medicationTestosteroneCypionateSuspension =>
      'Suspensi testosteron sipionat';
  @override
  String get injection => 'Suntikan';
  @override
  String get oral => 'Oral';
  @override
  String get sublingual => 'Sublingual';
  @override
  String get patch => 'Koyo';
  @override
  String get gel => 'Gel';
  @override
  String get implant => 'Implan';
  @override
  String get suppository => 'Supositoria';
  @override
  String get transdermalSpray => 'Semprotan transdermal';
  @override
  String get transdermalDrops => 'Tetes transdermal';
  @override
  String get deliveryForm => 'Bentuk';
  @override
  String get deliveryFormPump => 'Pompa';
  @override
  String get deliveryFormSachet => 'Saset';
  @override
  String get deliveryFormGram => 'Tube';
  @override
  String get valueComparisonEqual => 'Sama dengan';
  @override
  String get valueComparisonBelow => 'Sama atau di bawah';
  @override
  String get valueComparisonAbove => 'Sama atau di atas';
  @override
  String get injectionSideLeft => 'Kiri';
  @override
  String get injectionSideRight => 'Kanan';
  @override
  String get placementLeft => 'Sisi kiri';
  @override
  String get placementRight => 'Sisi kanan';
  @override
  String get placementLeftThigh => 'Paha kiri';
  @override
  String get placementRightThigh => 'Paha kanan';
  @override
  String get placementLeftArm => 'Lengan kiri';
  @override
  String get placementRightArm => 'Lengan kanan';
  @override
  String get placementLeftButtock => 'Bokong kiri';
  @override
  String get placementRightButtock => 'Bokong kanan';
  @override
  String get placementLeftAbdomen => 'Perut kiri';
  @override
  String get placementRightAbdomen => 'Perut kanan';
  @override
  String get applicationSites => 'Lokasi pemakaian';
  @override
  String get applicationSitesDescription => 'Kelola lokasi yang Anda gilir';
  @override
  String get applicationSitesInstructions =>
      'Kelola lokasi yang Anda gilir. Lokasi disarankan berdasarkan riwayat asupan Anda. Tekan lama untuk mengurutkan ulang.';
  @override
  String get addApplicationSite => 'Tambah lokasi';
  @override
  String get customSiteLabel => 'Nama lokasi kustom';
  @override
  String get noApplicationSitesYet => 'Belum ada lokasi';
  @override
  String get addSiteToGetStarted => 'Tambahkan lokasi di bawah untuk memulai.';
  @override
  String get placementSuggestionPerScheduleTitle => 'Sarankan per jadwal';
  @override
  String get placementSuggestionPerScheduleDescription =>
      'Dasarkan saran lokasi berikutnya hanya pada riwayat jadwal ini.';
  @override
  String get requiredField => 'Wajib diisi';
  @override
  String get mustBePositiveNumber => 'Harus berupa angka positif';
  @override
  String get mustBeBetween1And28 => 'Harus antara 1 dan 28';
  @override
  String mustBeAtMost({required Object max}) => 'Paling banyak ${max}';
  @override
  String get invalidTotalAmount => 'Jumlah total tidak valid';
  @override
  String get cannotExceedTotalCapacity =>
      'Tidak boleh melebihi kapasitas total';
  @override
  String get calculatorTickValue => 'Nilai 1 garis';
  @override
  String get calculatorTicks => 'garis';
  @override
  String get calculatorMolarMass => 'Massa molar';
  @override
  String get calculatorEnterEstradiol => 'Kadar estradiol Anda';
  @override
  String get calculatorEnterTestosterone => 'Kadar testosteron Anda';
  @override
  String get levelCalculator => 'Kalkulator kadar';
  @override
  String get doseConcentration => 'Konsentrasi';
  @override
  String get decimalSeparator => 'Pemisah desimal';
  @override
  String get decimalPoint => 'Titik (0.5)';
  @override
  String get decimalComma => 'Koma (0,5)';
  @override
  String get levelsWidgetTitle => 'Kadar estradiol';
  @override
  String get levelsWidgetDescription =>
      'Tampilkan perkiraan kadar estradiol Anda di sekitar saat ini';
  @override
  String get levelsWidgetPreviewSample => 'Sekarang 182 pg/mL';
  @override
  String get chartFutureIntake => '(asupan mendatang)';
  @override
  String get bloodTestSimulated => 'Simulasi';
  @override
  String get bloodTestMissingIntakes =>
      'Tidak dipakai untuk kalibrasi: asupan sebelumnya belum dicatat';
  @override
  String get bloodTestNotExact =>
      'Tidak dipakai untuk kalibrasi: kadarnya tidak pasti';
  @override
  String get simulateFutureIntake => 'Simulasikan asupan mendatang';
  @override
  String get simulateRecurringIntakes => 'Simulasikan secara berulang';
  @override
  String daysAgoCount({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('id'))(
        count,
        other: '${count} hari lalu',
      );
  @override
  String inDaysCount({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('id'))(
        count,
        other: 'dalam ${count} hari',
      );
  @override
  String scheduleFrequencyEveryNDays({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('id'))(
        count,
        other: 'Setiap ${count} hari',
      );
  @override
  String scheduleFrequencyOnDayEveryNMonths(
          {required num count, required Object day}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('id'))(
        count,
        other: 'Tanggal ${day}, setiap ${count} bulan',
      );
  @override
  String schedulesCreated({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('id'))(
        count,
        other: '${count} dibuat',
      );
  @override
  String onHrtForDays({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('id'))(
        count,
        other: 'Menjalani HRT selama ${count} hari',
      );
  @override
  String onHrtForWeeks({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('id'))(
        count,
        other: 'Menjalani HRT selama ${count} minggu',
      );
  @override
  String onHrtForMonths({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('id'))(
        count,
        other: 'Menjalani HRT selama ${count} bulan',
      );
  @override
  String onHrtForYears({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('id'))(
        count,
        other: 'Menjalani HRT selama ${count} tahun',
      );
  @override
  String intakesLoggedCount({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('id'))(
        count,
        other: '${count} asupan tercatat',
      );
  @override
  String remaining({required num count, required Object unit}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('id'))(
        count,
        other: 'Tersisa ${count} ${unit}',
      );
  @override
  String syringeRemaining({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('id'))(
        count,
        other: 'Tersisa ${count} spuit',
      );
  @override
  String wipeRemaining({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('id'))(
        count,
        other: 'Tersisa ${count} tisu alkohol',
      );
  @override
  String needleRemaining({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('id'))(
        count,
        other: 'Tersisa ${count} jarum',
      );
  @override
  String glovesRemaining({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('id'))(
        count,
        other: 'Tersisa ${count} sarung tangan',
      );
  @override
  String bandageRemaining({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('id'))(
        count,
        other: 'Tersisa ${count} plester',
      );
  @override
  String administrationRouteUnitPill({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('id'))(
        count,
        other: 'pil',
      );
  @override
  String administrationRouteUnitPatch({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('id'))(
        count,
        other: 'koyo',
      );
  @override
  String administrationRouteUnitPump({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('id'))(
        count,
        other: 'pompa',
      );
  @override
  String administrationRouteUnitSachet({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('id'))(
        count,
        other: 'saset',
      );
  @override
  String administrationRouteUnitGram({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('id'))(
        count,
        other: 'gram',
      );
  @override
  String administrationRouteUnitImplant({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('id'))(
        count,
        other: 'implan',
      );
  @override
  String administrationRouteUnitSuppository({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('id'))(
        count,
        other: 'supositoria',
      );
  @override
  String administrationRouteUnitSpray({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('id'))(
        count,
        other: 'semprotan',
      );
}

/// The flat map containing all translations for locale <id>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsId {
  dynamic _flatMapFunction(String path) {
    return switch (path) {
      'nav_intakes' => 'Asupan',
      'nav_levels' => 'Kadar',
      'nav_supplies' => 'Persediaan',
      'takeAnIntake' => 'Catat asupan',
      'addAnItem' => 'Tambah item',
      'empty_home' => 'Mulai dengan menambahkan jadwal di Pengaturan',
      'allDone' => 'Semua beres!',
      'noIntakesDue' => 'Tidak ada asupan hari ini',
      'upcoming' => 'Mendatang',
      'asNeeded' => 'Sesuai kebutuhan',
      'taken' => 'Sudah diminum',
      'yesterday' => 'kemarin',
      'tomorrow' => 'besok',
      'lastTaken' => 'Terakhir diminum',
      'neverTakenYet' => 'Belum pernah diminum',
      'scheduleFrequencyDaily' => 'Harian',
      'scheduleFrequencyDailyDescription' => 'Setiap hari, pada waktu tertentu',
      'scheduleFrequencyInterval' => 'Interval',
      'scheduleFrequencyIntervalDescription' => 'Setiap beberapa hari',
      'scheduleFrequencyWeekly' => 'Mingguan',
      'scheduleFrequencyWeeklyDescription' => 'Hari tertentu dalam seminggu',
      'scheduleFrequencyMonthly' => 'Bulanan',
      'scheduleFrequencyMonthlyDescription' => 'Hari yang sama setiap bulan',
      'scheduleFrequencyAsNeeded' => 'Sesuai kebutuhan',
      'scheduleFrequencyAsNeededDescription' => 'Tanpa jadwal tetap',
      'newUpdateAvailable' => 'Pembaruan baru tersedia!',
      'goToSettings' => 'Buka Pengaturan',
      'settingsTitle' => 'Pengaturan',
      'notifications' => 'Notifikasi',
      'schedulesAndNotifications' => 'Jadwal & notifikasi',
      'general' => 'Umum',
      'schedules' => 'Jadwal',
      'noSchedules' => 'Tidak ada jadwal',
      'language' => 'Bahasa',
      'languageFollowDevice' => 'Ikuti bahasa perangkat',
      'enableNotifications' => 'Aktifkan notifikasi',
      'enableNotificationsDescription' => 'Kirim pengingat',
      'anchorToLastIntake' => 'Hitung ulang berdasarkan asupan terakhir',
      'anchorToLastIntakeDescription' =>
        'Menjadwalkan asupan berikutnya satu interval penuh setelah asupan terakhir',
      'notificationsDisabledTitle' => 'Notifikasi dinonaktifkan',
      'clickToOpenSettings' => 'Klik untuk membuka pengaturan',
      'exactRemindersDisabled' => 'Waktu pengingat tepat dinonaktifkan',
      'remindersDelayed' =>
        'Pengingat mungkin sedikit terlambat. Ketuk untuk membuka pengaturan.',
      'medicalSettings' => 'Pengaturan medis',
      'theme' => 'Tema',
      'themeCustomizeColors' => 'Sesuaikan warna aplikasi',
      'customThemeEnabled' => 'Tema kustom',
      'themeGenerate' => 'Buat',
      'themeVariant' => 'Varian',
      'themeContrast' => 'Kontras',
      'themeContrastStandard' => 'Standar',
      'themeContrastMedium' => 'Sedang',
      'themeContrastHigh' => 'Tinggi',
      'autoUpdate' => 'Pembaruan otomatis',
      'autoUpdateDescription' =>
        'Periksa pembaruan baru secara otomatis saat aplikasi dibuka',
      'checkForUpdates' => 'Periksa pembaruan',
      'checkForUpdatesDescription' =>
        'Periksa versi terbaru secara manual\nIni akan menghubungkan Anda ke Internet\n(Tidak ada data yang dikirim)',
      'appVersion' => ({required Object version}) => 'Mona versi ${version}',
      'getInvolved' => 'Ikut berkontribusi',
      'reportBug' => 'Laporkan bug',
      'reportBugDescription' => 'Buka issue di GitHub',
      'translateApp' => 'Terjemahkan aplikasi',
      'translateAppDescription' => 'Bantu terjemahkan Mona di Weblate',
      'missingTranslation' => 'Ada terjemahan yang kurang?',
      'donate' => 'Donasi',
      'donateDescription' => 'Dukung Mona di Ko-fi',
      'backupSaved' => 'Cadangan disimpan',
      'exportFailed' => ({required Object error}) =>
          'Gagal mengekspor: ${error}',
      'importDataTitle' => 'Impor data',
      'importDataSubtitle' => 'Pulihkan data dari cadangan JSON',
      'importDataOverwriteWarning' =>
        'Ini akan menimpa semua data Anda saat ini dengan cadangan. Tindakan ini tidak dapat dibatalkan. Lanjutkan?',
      'importConfirm' => 'Impor',
      'importSuccessfulTitle' => 'Impor berhasil',
      'importRestartRequired' =>
        'Mulai ulang aplikasi untuk menerapkan data yang dipulihkan.',
      'closeApp' => 'Tutup aplikasi',
      'importFailed' => ({required Object error}) =>
          'Gagal mengimpor: ${error}',
      'updates' => 'Pembaruan',
      'dataManagement' => 'Pengelolaan data',
      'exportDataTitle' => 'Ekspor data',
      'exportDataSubtitle' => 'Simpan data Anda ke berkas JSON',
      'units' => 'Satuan',
      'updateNoCompatibleApk' =>
        'Tidak ada pembaruan yang kompatibel untuk perangkat Anda.',
      'updateAppUpToDate' => 'Aplikasi Anda sudah versi terbaru!',
      'updateCheckNetworkError' => 'Tidak dapat memeriksa pembaruan saat ini.',
      'updateDialogTitle' => 'Pembaruan tersedia',
      'updateDialogBody' => (
              {required Object latest, required Object current}) =>
          'Versi ${latest} tersedia! (Saat ini: ${current})\n\nPembaruan yang kompatibel dengan perangkat Anda siap dipasang.',
      'updateDownloadAndInstall' => 'Unduh & pasang',
      'updateInstallPermissionRequired' =>
        'Izin diperlukan untuk memasang pembaruan.',
      'updateDownloadingTitle' => 'Mengunduh pembaruan...',
      'updateFailedOpenInstaller' => ({required Object message}) =>
          'Gagal membuka pemasang: ${message}',
      'updateDownloadFailed' => 'Unduhan gagal. Periksa koneksi Anda.',
      'secretSettings' => 'Pengaturan rahasia',
      'slimeMode' => 'Mode slime',
      'notificationMedicationReminderTitle' =>
        ({required Object scheduleName}) => 'Waktunya ${scheduleName}',
      'notificationMedicationReminderBodyDate' => ({required Object date}) =>
          'Dijadwalkan pada ${date}',
      'notificationMedicationReminderBodyTime' => ({required Object time}) =>
          'Dijadwalkan pukul ${time}',
      'notificationMedicationReminderBodyWeekday' =>
        ({required Object weekday}) => 'Dijadwalkan pada ${weekday}',
      'addSchedule' => 'Tambah jadwal',
      'addScheduleToGetStarted' => 'Tambahkan jadwal untuk memulai.',
      'newSchedule' => 'Jadwal baru',
      'every' => 'Setiap',
      'days' => 'hari',
      'dayOfMonth' => 'Tanggal dalam bulan',
      'months' => 'bulan',
      'startDate' => 'Tanggal mulai',
      'pickATime' => 'Pilih waktu',
      'addIntakeTime' => 'Tambah waktu',
      'editScheduleInfo' => 'Ubah info jadwal',
      'scheduling' => 'Penjadwalan',
      'editSchedule' => 'Ubah jadwal',
      'deleteSchedule' => ({required Object name}) => 'Hapus ${name}?',
      'addNotification' => 'Tambah notifikasi',
      'empty_intakes' => 'Asupan yang sudah diminum akan muncul di sini',
      'LevelsCalibration' => 'Kalibrasi',
      'LevelsCalibrationDescription' =>
        'Kalibrasi simulator berdasarkan tes darah',
      'HrtCounter' => 'Lama menjalani HRT',
      'HrtCounterDescription' =>
        'Tampilkan sudah berapa lama Anda menjalani HRT dan jumlah asupan Anda',
      'hrtStartDate' => 'Tanggal mulai HRT',
      'hrtStartDateDefault' => 'Tanggal asupan pertama Anda',
      'hrtWidgetPlaceholder' => 'Buka Mona untuk mencatat asupan pertama Anda',
      'hrtWidgetPreviewSample' => 'Menjalani HRT selama 8 bulan',
      'hrtWidgetPreviewIntakeSample' => '16 asupan tercatat',
      'startOfDay' => 'Awal hari',
      'startOfDayDescription' => ({required Object time}) =>
          'Waktu sebelum ${time} dihitung sebagai hari sebelumnya',
      'chooseSchedule' => 'Pilih jadwal',
      'addSchedulesFirst' => 'Tambahkan jadwal terlebih dahulu.',
      'editIntake' => 'Ubah asupan',
      'date' => 'Tanggal',
      'amount' => 'Jumlah',
      'takenAmount' => 'Jumlah yang diminum',
      'wastedAmount' => 'Jumlah terbuang',
      'addWastedAmount' => 'Tambah jumlah terbuang',
      'none' => 'Tidak ada',
      'clear' => 'Hapus',
      'supplyItem' => 'Item persediaan',
      'chooseItem' => 'Pilih item',
      'noItemsToAdd' => 'Tidak ada item',
      'injectionSide' => 'Sisi suntikan',
      'deleteIntake' => 'Hapus asupan ini?',
      'takeMedication' => ({required Object scheduleName}) =>
          'Minum ${scheduleName}',
      'takeIntake' => 'Catat asupan',
      'intakeRecorded' => 'Asupan tercatat',
      'deadSpace' => 'Ruang mati',
      'addDeadSpace' => 'Tambah ruang mati',
      'suggested' => 'Disarankan',
      'deadSpaceStandard' => 'Standar',
      'deadSpaceLowDeadSpaceSyringe' => 'Spuit ruang mati rendah',
      'deadSpaceLowDeadSpaceNeedle' => 'Jarum ruang mati rendah',
      'deadSpaceFixedNeedle' => 'Spuit jarum tetap',
      'deadSpaceCustom' => 'Kustom',
      'enterDeadSpace' => 'Masukkan ruang mati',
      'notes' => 'Catatan',
      'injectionType' => 'Jenis suntikan',
      'intramuscular' => 'Intramuskular',
      'subcutaneous' => 'Subkutan',
      'empty_levels' =>
        'Tambahkan tes darah atau catat suntikan estradiol untuk memulai',
      'bloodTestsTitle' => 'Tes darah',
      'estradiolLevelsTitle' => 'Kadar estradiol',
      'week' => 'Mg',
      'twoWeeks' => '2 Mg',
      'threeMonths' => '3 Bl',
      'sixMonths' => '6 Bl',
      'month' => 'Bl',
      'year' => 'Th',
      'empty_blood_tests' =>
        'Tes darah yang sudah dilakukan akan muncul di sini. Mulai dengan tombol Tambah!',
      'addBloodTest' => 'Tambah tes darah',
      'editBloodTest' => 'Ubah tes darah',
      'newBloodTest' => 'Tes darah baru',
      'deleteBloodTest' => 'Hapus tes darah ini?',
      'estradiolLevelLabel' => 'Kadar estradiol',
      'testosteroneLevelLabel' => 'Kadar testosteron',
      'bloodTestDateLabel' => 'Tanggal tes',
      'chartNowConcentration' => ({required Object value}) =>
          'Sekarang ${value}',
      'empty_supplies' => 'Tidak ada persediaan. Tambahkan item untuk memulai.',
      'newItem' => 'Item baru',
      'adminRoute' => 'Rute pemberian',
      'totalAmount' => 'Jumlah total',
      'concentration' => 'Konsentrasi',
      'dosePerUnitLabel' => ({required Object unit}) => 'Dosis per ${unit}',
      'editItem' => 'Ubah item',
      'usedAmount' => 'Jumlah terpakai',
      'deleteItem' => ({required Object name}) => 'Hapus ${name}?',
      'allItemsFilter' => 'Semua',
      'medicationItemsFilter' => 'Obat',
      'genericItems' => 'Barang habis pakai',
      'medicationItemType' => 'Obat',
      'genericItemType' => 'Barang habis pakai',
      'supplyType' => 'Jenis',
      'syringe' => 'Spuit',
      'wipe' => 'Tisu alkohol',
      'needle' => 'Jarum',
      'gloves' => 'Sarung tangan',
      'bandage' => 'Plester',
      'syringeType' => 'Jenis spuit',
      'needleType' => 'Jenis jarum',
      'notSpecified' => 'Tidak ditentukan',
      'syringeTypeStandard' => 'Standar',
      'syringeTypeLowDeadSpace' => 'Ruang mati rendah',
      'syringeTypeFixedNeedle' => 'Jarum tetap',
      'needleTypeStandard' => 'Standar',
      'needleTypeLowDeadSpace' => 'Ruang mati rendah',
      'add' => 'Tambah',
      'save' => 'Simpan',
      'cancel' => 'Batal',
      'ok' => 'OK',
      'next' => 'Lanjut',
      'delete' => 'Hapus',
      'deleteElement' => 'Hapus item ini?',
      'irreversibleAction' => 'Tindakan ini tidak dapat dibatalkan.',
      'name' => 'Nama',
      'molecule' => 'Molekul',
      'ester' => 'Ester',
      'estradiol' => 'Estradiol',
      'progesterone' => 'Progesteron',
      'testosterone' => 'Testosteron',
      'nandrolone' => 'Nandrolon',
      'dihydrotestosterone' => 'Dihidrotestosteron',
      'spironolactone' => 'Spironolakton',
      'cyproteroneAcetate' => 'Siproteron asetat',
      'leuprorelinAcetate' => 'Leuprorelin asetat',
      'bicalutamide' => 'Bikalutamid',
      'decapeptyl' => 'Decapeptyl',
      'raloxifene' => 'Raloksifen',
      'tamoxifen' => 'Tamoksifen',
      'finasteride' => 'Finasterid',
      'dutasteride' => 'Dutasterid',
      'minoxidil' => 'Minoksidil',
      'pioglitazone' => 'Pioglitazon',
      'enanthate' => 'Enantat',
      'valerate' => 'Valerat',
      'cypionate' => 'Sipionat',
      'undecylate' => 'Undesilat',
      'benzoate' => 'Benzoat',
      'cypionateSuspension' => 'Suspensi sipionat',
      'medicationEstradiolEnanthate' => 'Estradiol enantat',
      'medicationEstradiolValerate' => 'Estradiol valerat',
      'medicationEstradiolCypionate' => 'Estradiol sipionat',
      'medicationEstradiolUndecylate' => 'Estradiol undesilat',
      'medicationEstradiolBenzoate' => 'Estradiol benzoat',
      'medicationEstradiolCypionateSuspension' => 'Suspensi estradiol sipionat',
      'medicationTestosteroneEnanthate' => 'Testosteron enantat',
      'medicationTestosteroneValerate' => 'Testosteron valerat',
      'medicationTestosteroneCypionate' => 'Testosteron sipionat',
      'medicationTestosteroneUndecylate' => 'Testosteron undesilat',
      'medicationTestosteroneBenzoate' => 'Testosteron benzoat',
      'medicationTestosteroneCypionateSuspension' =>
        'Suspensi testosteron sipionat',
      'injection' => 'Suntikan',
      'oral' => 'Oral',
      'sublingual' => 'Sublingual',
      'patch' => 'Koyo',
      'gel' => 'Gel',
      'implant' => 'Implan',
      'suppository' => 'Supositoria',
      'transdermalSpray' => 'Semprotan transdermal',
      'transdermalDrops' => 'Tetes transdermal',
      'deliveryForm' => 'Bentuk',
      'deliveryFormPump' => 'Pompa',
      'deliveryFormSachet' => 'Saset',
      'deliveryFormGram' => 'Tube',
      'valueComparisonEqual' => 'Sama dengan',
      'valueComparisonBelow' => 'Sama atau di bawah',
      'valueComparisonAbove' => 'Sama atau di atas',
      'injectionSideLeft' => 'Kiri',
      'injectionSideRight' => 'Kanan',
      'placementLeft' => 'Sisi kiri',
      'placementRight' => 'Sisi kanan',
      'placementLeftThigh' => 'Paha kiri',
      'placementRightThigh' => 'Paha kanan',
      'placementLeftArm' => 'Lengan kiri',
      'placementRightArm' => 'Lengan kanan',
      'placementLeftButtock' => 'Bokong kiri',
      'placementRightButtock' => 'Bokong kanan',
      'placementLeftAbdomen' => 'Perut kiri',
      'placementRightAbdomen' => 'Perut kanan',
      'applicationSites' => 'Lokasi pemakaian',
      'applicationSitesDescription' => 'Kelola lokasi yang Anda gilir',
      'applicationSitesInstructions' =>
        'Kelola lokasi yang Anda gilir. Lokasi disarankan berdasarkan riwayat asupan Anda. Tekan lama untuk mengurutkan ulang.',
      'addApplicationSite' => 'Tambah lokasi',
      'customSiteLabel' => 'Nama lokasi kustom',
      'noApplicationSitesYet' => 'Belum ada lokasi',
      'addSiteToGetStarted' => 'Tambahkan lokasi di bawah untuk memulai.',
      'placementSuggestionPerScheduleTitle' => 'Sarankan per jadwal',
      'placementSuggestionPerScheduleDescription' =>
        'Dasarkan saran lokasi berikutnya hanya pada riwayat jadwal ini.',
      'requiredField' => 'Wajib diisi',
      'mustBePositiveNumber' => 'Harus berupa angka positif',
      'mustBeBetween1And28' => 'Harus antara 1 dan 28',
      'mustBeAtMost' => ({required Object max}) => 'Paling banyak ${max}',
      'invalidTotalAmount' => 'Jumlah total tidak valid',
      'cannotExceedTotalCapacity' => 'Tidak boleh melebihi kapasitas total',
      'calculatorTickValue' => 'Nilai 1 garis',
      'calculatorTicks' => 'garis',
      'calculatorMolarMass' => 'Massa molar',
      'calculatorEnterEstradiol' => 'Kadar estradiol Anda',
      'calculatorEnterTestosterone' => 'Kadar testosteron Anda',
      'levelCalculator' => 'Kalkulator kadar',
      'doseConcentration' => 'Konsentrasi',
      'decimalSeparator' => 'Pemisah desimal',
      'decimalPoint' => 'Titik (0.5)',
      'decimalComma' => 'Koma (0,5)',
      'levelsWidgetTitle' => 'Kadar estradiol',
      'levelsWidgetDescription' =>
        'Tampilkan perkiraan kadar estradiol Anda di sekitar saat ini',
      'levelsWidgetPreviewSample' => 'Sekarang 182 pg/mL',
      'chartFutureIntake' => '(asupan mendatang)',
      'bloodTestSimulated' => 'Simulasi',
      'bloodTestMissingIntakes' =>
        'Tidak dipakai untuk kalibrasi: asupan sebelumnya belum dicatat',
      'bloodTestNotExact' =>
        'Tidak dipakai untuk kalibrasi: kadarnya tidak pasti',
      'simulateFutureIntake' => 'Simulasikan asupan mendatang',
      'simulateRecurringIntakes' => 'Simulasikan secara berulang',
      'daysAgoCount' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('id'))(
            count,
            other: '${count} hari lalu',
          ),
      'inDaysCount' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('id'))(
            count,
            other: 'dalam ${count} hari',
          ),
      'scheduleFrequencyEveryNDays' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('id'))(
            count,
            other: 'Setiap ${count} hari',
          ),
      'scheduleFrequencyOnDayEveryNMonths' => (
              {required num count, required Object day}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('id'))(
            count,
            other: 'Tanggal ${day}, setiap ${count} bulan',
          ),
      'schedulesCreated' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('id'))(
            count,
            other: '${count} dibuat',
          ),
      'onHrtForDays' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('id'))(
            count,
            other: 'Menjalani HRT selama ${count} hari',
          ),
      'onHrtForWeeks' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('id'))(
            count,
            other: 'Menjalani HRT selama ${count} minggu',
          ),
      'onHrtForMonths' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('id'))(
            count,
            other: 'Menjalani HRT selama ${count} bulan',
          ),
      'onHrtForYears' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('id'))(
            count,
            other: 'Menjalani HRT selama ${count} tahun',
          ),
      'intakesLoggedCount' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('id'))(
            count,
            other: '${count} asupan tercatat',
          ),
      'remaining' => ({required num count, required Object unit}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('id'))(
            count,
            other: 'Tersisa ${count} ${unit}',
          ),
      'syringeRemaining' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('id'))(
            count,
            other: 'Tersisa ${count} spuit',
          ),
      'wipeRemaining' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('id'))(
            count,
            other: 'Tersisa ${count} tisu alkohol',
          ),
      'needleRemaining' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('id'))(
            count,
            other: 'Tersisa ${count} jarum',
          ),
      'glovesRemaining' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('id'))(
            count,
            other: 'Tersisa ${count} sarung tangan',
          ),
      'bandageRemaining' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('id'))(
            count,
            other: 'Tersisa ${count} plester',
          ),
      'administrationRouteUnitPill' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('id'))(
            count,
            other: 'pil',
          ),
      'administrationRouteUnitPatch' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('id'))(
            count,
            other: 'koyo',
          ),
      'administrationRouteUnitPump' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('id'))(
            count,
            other: 'pompa',
          ),
      'administrationRouteUnitSachet' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('id'))(
            count,
            other: 'saset',
          ),
      'administrationRouteUnitGram' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('id'))(
            count,
            other: 'gram',
          ),
      'administrationRouteUnitImplant' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('id'))(
            count,
            other: 'implan',
          ),
      'administrationRouteUnitSuppository' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('id'))(
            count,
            other: 'supositoria',
          ),
      'administrationRouteUnitSpray' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('id'))(
            count,
            other: 'semprotan',
          ),
      _ => null,
    };
  }
}
