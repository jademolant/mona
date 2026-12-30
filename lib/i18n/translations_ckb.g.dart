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
class TranslationsCkb extends Translations
    with BaseTranslations<AppLocale, Translations> {
  /// You can call this constructor and build your own translation instance of this locale.
  /// Constructing via the enum [AppLocale.build] is preferred.
  TranslationsCkb(
      {Map<String, Node>? overrides,
      PluralResolver? cardinalResolver,
      PluralResolver? ordinalResolver,
      TranslationMetadata<AppLocale, Translations>? meta})
      : assert(overrides == null,
            'Set "translation_overrides: true" in order to enable this feature.'),
        $meta = meta ??
            TranslationMetadata(
              locale: AppLocale.ckb,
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

  /// Metadata for the translations of <ckb>.
  @override
  final TranslationMetadata<AppLocale, Translations> $meta;

  /// Access flat map
  @override
  dynamic operator [](String key) =>
      $meta.getTranslation(key) ?? super.$meta.getTranslation(key);

  late final TranslationsCkb _root = this; // ignore: unused_field

  @override
  TranslationsCkb $copyWith(
          {TranslationMetadata<AppLocale, Translations>? meta}) =>
      TranslationsCkb(meta: meta ?? this.$meta);

  // Translations
  @override
  String get appTitle => 'مۆنا';
  @override
  String get nav_home => 'مۆنا';
  @override
  String get nav_intakes => 'ژەمەکان';
  @override
  String get nav_levels => 'ئاستەکان';
  @override
  String get nav_supplies => 'پێداویستییەکان';
  @override
  String get takeAnIntake => 'تۆمارکردنی ژەمێک';
  @override
  String get addAnItem => 'زیادکردنی شتێک';
  @override
  String get empty_home => 'سەرەتا لە ڕێکخستنەکان خشتەیەک زیاد بکە';
  @override
  String get allDone => 'هەمووی تەواو بوو!';
  @override
  String get noIntakesDue => 'ئەمڕۆ هیچ ژەمێک نییە';
  @override
  String get upcoming => 'داهاتوو';
  @override
  String get asNeeded => 'لە کاتی پێویستدا';
  @override
  String get taken => 'وەرگیراو';
  @override
  String get yesterday => 'دوێنێ';
  @override
  String get tomorrow => 'سبەینێ';
  @override
  String get lastTaken => 'دوایین وەرگرتن';
  @override
  String get neverTakenYet => 'هێشتا وەرنەگیراوە';
  @override
  String get scheduleFrequencyDaily => 'ڕۆژانە';
  @override
  String get scheduleFrequencyDailyDescription =>
      'هەموو ڕۆژێک، لە کاتی دیاریکراودا';
  @override
  String get scheduleFrequencyInterval => 'ماوە';
  @override
  String get scheduleFrequencyIntervalDescription => 'هەر چەند ڕۆژ جارێک';
  @override
  String get scheduleFrequencyWeekly => 'هەفتانە';
  @override
  String get scheduleFrequencyWeeklyDescription => 'هەندێک ڕۆژی هەفتە';
  @override
  String get scheduleFrequencyMonthly => 'مانگانە';
  @override
  String get scheduleFrequencyMonthlyDescription =>
      'هەمان ڕۆژ لە هەموو مانگێکدا';
  @override
  String get scheduleFrequencyAsNeeded => 'لە کاتی پێویستدا';
  @override
  String get scheduleFrequencyAsNeededDescription => 'بێ خشتەی جێگیر';
  @override
  String get newUpdateAvailable => 'نوێکردنەوەیەکی نوێ بەردەستە!';
  @override
  String get goToSettings => 'بڕۆ بۆ ڕێکخستنەکان';
  @override
  String get settingsTitle => 'ڕێکخستنەکان';
  @override
  String get notifications => 'ئاگادارکردنەوەکان';
  @override
  String get schedulesAndNotifications => 'خشتەکان و ئاگادارکردنەوەکان';
  @override
  String get general => 'گشتی';
  @override
  String get schedules => 'خشتەکان';
  @override
  String get noSchedules => 'هیچ خشتەیەک نییە';
  @override
  String get language => 'زمان';
  @override
  String get languageFollowDevice => 'بەپێی زمانی ئامێرەکە';
  @override
  String get enableNotifications => 'چالاککردنی ئاگادارکردنەوەکان';
  @override
  String get enableNotificationsDescription => 'ناردنی بیرخەرەوە';
  @override
  String get anchorToLastIntake => 'دووبارە ژماردن بەپێی دوایین ژەم';
  @override
  String get anchorToLastIntakeDescription =>
      'ژەمی داهاتوو بە ماوەیەکی تەواو دوای دوایین وەرگرتنت دادەنێت';
  @override
  String get notificationsDisabledTitle => 'ئاگادارکردنەوەکان ناچالاکن';
  @override
  String get clickToOpenSettings => 'کرتە بکە بۆ کردنەوەی ڕێکخستنەکان';
  @override
  String get exactRemindersDisabled => 'کاتی وردی بیرخەرەوەکان ناچالاکە';
  @override
  String get remindersDelayed =>
      'لەوانەیە بیرخەرەوەکان کەمێک دوا بکەون. دەست لێ بدە بۆ کردنەوەی ڕێکخستنەکان.';
  @override
  String get medicalSettings => 'ڕێکخستنە پزیشکییەکان';
  @override
  String get theme => 'ڕووکار';
  @override
  String get themeCustomizeColors => 'ڕەنگەکانی بەرنامەکە بە دڵی خۆت بگۆڕە';
  @override
  String get customThemeEnabled => 'ڕووکاری تایبەت';
  @override
  String get themeGenerate => 'دروستکردن';
  @override
  String get themeVariant => 'جۆر';
  @override
  String get themeContrast => 'جیاوازیی ڕەنگ';
  @override
  String get themeContrastStandard => 'ستاندارد';
  @override
  String get themeContrastMedium => 'مامناوەند';
  @override
  String get themeContrastHigh => 'بەرز';
  @override
  String get autoUpdate => 'نوێکردنەوەی خۆکار';
  @override
  String get autoUpdateDescription =>
      'لە کاتی کردنەوەی بەرنامەکەدا خۆکارانە بۆ نوێکردنەوە بگەڕێ';
  @override
  String get checkForUpdates => 'گەڕان بۆ نوێکردنەوە';
  @override
  String get checkForUpdatesDescription =>
      'بە دەستی بۆ دوایین وەشان بگەڕێ\nئەمە بە ئینتەرنێتەوە دەتبەستێتەوە\n(هیچ داتایەک نانێردرێت)';
  @override
  String appVersion({required Object version}) => 'Mona وەشانی ${version}';
  @override
  String get getInvolved => 'بەشداری بکە';
  @override
  String get reportBug => 'ڕاپۆرتکردنی هەڵەیەک';
  @override
  String get reportBugDescription => 'کێشەیەک لە GitHub بکەرەوە';
  @override
  String get translateApp => 'وەرگێڕانی بەرنامەکە';
  @override
  String get translateAppDescription =>
      'یارمەتیی وەرگێڕانی Mona بدە لە Weblate';
  @override
  String get missingTranslation => 'وەرگێڕانێک کەمە؟';
  @override
  String get donate => 'بەخشین';
  @override
  String get donateDescription => 'پشتگیریی Mona بکە لە Ko-fi';
  @override
  String get backupSaved => 'پاڵپشت پاشەکەوت کرا';
  @override
  String exportFailed({required Object error}) =>
      'هەناردەکردن سەرکەوتوو نەبوو: ${error}';
  @override
  String get importDataTitle => 'هاوردەکردنی داتا';
  @override
  String get importDataSubtitle => 'گەڕاندنەوەی داتا لە پاڵپشتێکی JSON';
  @override
  String get importDataOverwriteWarning =>
      'ئەمە هەموو داتاکانی ئێستات بە پاڵپشتەکە دەگۆڕێتەوە. ئەم کارە ناگەڕێتەوە. دەتەوێت بەردەوام بیت؟';
  @override
  String get importConfirm => 'هاوردەکردن';
  @override
  String get importSuccessfulTitle => 'هاوردەکردن سەرکەوتوو بوو';
  @override
  String get importRestartRequired =>
      'تکایە بەرنامەکە دابخە و بیکەرەوە بۆ جێبەجێکردنی داتای گەڕێندراوە.';
  @override
  String get closeApp => 'داخستنی بەرنامە';
  @override
  String importFailed({required Object error}) =>
      'هاوردەکردن سەرکەوتوو نەبوو: ${error}';
  @override
  String get updates => 'نوێکردنەوەکان';
  @override
  String get dataManagement => 'بەڕێوەبردنی داتا';
  @override
  String get exportDataTitle => 'هەناردەکردنی داتا';
  @override
  String get exportDataSubtitle => 'داتاکانت لە پەڕگەیەکی JSON پاشەکەوت بکە';
  @override
  String get units => 'یەکەکان';
  @override
  String get updateNoCompatibleApk =>
      'هیچ نوێکردنەوەیەکی گونجاو بۆ ئامێرەکەت نەدۆزرایەوە.';
  @override
  String get updateAppUpToDate => 'بەرنامەکەت نوێیە!';
  @override
  String get updateCheckNetworkError => 'ئێستا ناتوانرێت بۆ نوێکردنەوە بگەڕێت.';
  @override
  String get updateDialogTitle => 'نوێکردنەوە بەردەستە';
  @override
  String updateDialogBody({required Object latest, required Object current}) =>
      'وەشانی ${latest} بەردەستە! (ئێستا: ${current})\n\nنوێکردنەوەیەکی گونجاو لەگەڵ ئامێرەکەت ئامادەی دامەزراندنە.';
  @override
  String get updateDownloadAndInstall => 'داگرتن و دامەزراندن';
  @override
  String get updateInstallPermissionRequired =>
      'بۆ دامەزراندنی نوێکردنەوەکان مۆڵەت پێویستە.';
  @override
  String get updateDownloadingTitle => 'نوێکردنەوە دادەگیرێت...';
  @override
  String updateFailedOpenInstaller({required Object message}) =>
      'کردنەوەی دامەزرێنەر سەرکەوتوو نەبوو: ${message}';
  @override
  String get updateDownloadFailed =>
      'داگرتن سەرکەوتوو نەبوو. تکایە پەیوەندییەکەت بپشکنە.';
  @override
  String get secretSettings => 'ڕێکخستنە نهێنییەکان';
  @override
  String get slimeMode => 'دۆخی سلایم';
  @override
  String notificationMedicationReminderTitle({required Object scheduleName}) =>
      'کاتی وەرگرتنی ${scheduleName}ە';
  @override
  String notificationMedicationReminderBodyDate({required Object date}) =>
      'بۆ ${date} دانراوە';
  @override
  String notificationMedicationReminderBodyTime({required Object time}) =>
      'بۆ کاتژمێر ${time} دانراوە';
  @override
  String notificationMedicationReminderBodyWeekday({required Object weekday}) =>
      'بۆ ${weekday} دانراوە';
  @override
  String get addSchedule => 'زیادکردنی خشتەیەک';
  @override
  String get addScheduleToGetStarted => 'بۆ دەستپێکردن خشتەیەک زیاد بکە.';
  @override
  String get newSchedule => 'خشتەی نوێ';
  @override
  String get every => 'هەر';
  @override
  String get days => 'ڕۆژ';
  @override
  String get dayOfMonth => 'ڕۆژی مانگ';
  @override
  String get months => 'مانگ';
  @override
  String get startDate => 'بەرواری دەستپێک';
  @override
  String get pickATime => 'کاتێک هەڵبژێرە';
  @override
  String get addIntakeTime => 'زیادکردنی کاتێک';
  @override
  String get editScheduleInfo => 'دەستکاریی زانیاریی خشتە';
  @override
  String get scheduling => 'خشتەدانان';
  @override
  String get editSchedule => 'دەستکاریی خشتە';
  @override
  String deleteSchedule({required Object name}) => '${name} بسڕدرێتەوە؟';
  @override
  String get addNotification => 'زیادکردنی ئاگادارکردنەوەیەک';
  @override
  String get empty_intakes => 'ژەمە وەرگیراوەکان لێرە دەردەکەون';
  @override
  String get LevelsCalibration => 'هاوسەنگکردن';
  @override
  String get LevelsCalibrationDescription =>
      'هاوسەنگکردنی لاساییکەرەوە بەپێی پشکنینەکانی خوێن';
  @override
  String get HrtCounter => 'ماوەی چارەسەری هۆرمۆنی';
  @override
  String get HrtCounterDescription =>
      'پیشانی بدە چەندە لەسەر چارەسەری هۆرمۆنیت و کۆی ژەمەکانت';
  @override
  String get hrtStartDate => 'بەرواری دەستپێکی چارەسەری هۆرمۆنی';
  @override
  String get hrtStartDateDefault => 'بەرواری یەکەم ژەمت';
  @override
  String get hrtWidgetPlaceholder => 'Mona بکەرەوە بۆ تۆمارکردنی یەکەم ژەمت';
  @override
  String get hrtWidgetPreviewSample => '8 مانگە لەسەر چارەسەری هۆرمۆنیت';
  @override
  String get hrtWidgetPreviewIntakeSample => '16 ژەم تۆمار کراون';
  @override
  String get startOfDay => 'سەرەتای ڕۆژ';
  @override
  String startOfDayDescription({required Object time}) =>
      'کاتی پێش ${time} بۆ ڕۆژی پێشوو دەژمێردرێت';
  @override
  String get chooseSchedule => 'خشتەیەک هەڵبژێرە';
  @override
  String get addSchedulesFirst => 'سەرەتا خشتە زیاد بکە.';
  @override
  String get editIntake => 'دەستکاریی ژەم';
  @override
  String get date => 'بەروار';
  @override
  String get amount => 'بڕ';
  @override
  String get takenAmount => 'بڕی وەرگیراو';
  @override
  String get wastedAmount => 'بڕی بەفیڕۆچوو';
  @override
  String get addWastedAmount => 'زیادکردنی بڕی بەفیڕۆچوو';
  @override
  String get none => 'هیچ';
  @override
  String get clear => 'پاککردنەوە';
  @override
  String get supplyItem => 'پێداویستی';
  @override
  String get chooseItem => 'شتێک هەڵبژێرە';
  @override
  String get noItemsToAdd => 'هیچ شتێک بەردەست نییە';
  @override
  String get injectionSide => 'لای دەرزی لێدان';
  @override
  String get deleteIntake => 'ئەم ژەمە بسڕدرێتەوە؟';
  @override
  String takeMedication({required Object scheduleName}) =>
      'وەرگرتنی ${scheduleName}';
  @override
  String get takeIntake => 'تۆمارکردنی ژەم';
  @override
  String get intakeRecorded => 'ژەم تۆمار کرا';
  @override
  String get deadSpace => 'بۆشایی مردوو';
  @override
  String get addDeadSpace => 'زیادکردنی بۆشایی مردوو';
  @override
  String get suggested => 'پێشنیارکراو';
  @override
  String get deadSpaceStandard => 'ستاندارد';
  @override
  String get deadSpaceLowDeadSpaceSyringe => 'سرنجی بۆشایی مردووی کەم';
  @override
  String get deadSpaceLowDeadSpaceNeedle => 'دەرزیی بۆشایی مردووی کەم';
  @override
  String get deadSpaceFixedNeedle => 'سرنجی دەرزی جێگیر';
  @override
  String get deadSpaceCustom => 'تایبەت';
  @override
  String get enterDeadSpace => 'بۆشایی مردوو بنووسە';
  @override
  String get notes => 'تێبینییەکان';
  @override
  String get injectionType => 'جۆری دەرزی لێدان';
  @override
  String get intramuscular => 'ناو ماسولکە';
  @override
  String get subcutaneous => 'ژێر پێست';
  @override
  String get empty_levels =>
      'بۆ دەستپێکردن پشکنینێکی خوێن زیاد بکە یان دەرزییەکی ئێسترادیۆل تۆمار بکە';
  @override
  String get bloodTestsTitle => 'پشکنینەکانی خوێن';
  @override
  String get estradiolLevelsTitle => 'ئاستەکانی ئێسترادیۆل';
  @override
  String get week => 'هـ';
  @override
  String get twoWeeks => '2 هـ';
  @override
  String get threeMonths => '3 م';
  @override
  String get sixMonths => '6 م';
  @override
  String get month => 'م';
  @override
  String get year => 'س';
  @override
  String get empty_blood_tests =>
      'پشکنینە ئەنجامدراوەکانی خوێن لێرە دەردەکەون. بە دوگمەی زیادکردن دەست پێ بکە!';
  @override
  String get addBloodTest => 'زیادکردنی پشکنینی خوێن';
  @override
  String get editBloodTest => 'دەستکاریی پشکنینی خوێن';
  @override
  String get newBloodTest => 'پشکنینی خوێنی نوێ';
  @override
  String get deleteBloodTest => 'ئەم پشکنینی خوێنە بسڕدرێتەوە؟';
  @override
  String get estradiolLevelLabel => 'ئاستی ئێسترادیۆل';
  @override
  String get testosteroneLevelLabel => 'ئاستی تێستۆستێرۆن';
  @override
  String get bloodTestDateLabel => 'بەرواری پشکنین';
  @override
  String chartNowConcentration({required Object value}) => 'ئێستا ${value}';
  @override
  String get empty_supplies =>
      'هیچ پێداویستییەک نییە. بۆ دەستپێکردن شتێک زیاد بکە.';
  @override
  String get newItem => 'شتی نوێ';
  @override
  String get adminRoute => 'ڕێگای بەکارهێنان';
  @override
  String get totalAmount => 'کۆی بڕ';
  @override
  String get concentration => 'خەستی';
  @override
  String dosePerUnitLabel({required Object unit}) => 'ژەم بۆ هەر ${unit}';
  @override
  String get editItem => 'دەستکاریی شت';
  @override
  String get usedAmount => 'بڕی بەکارهاتوو';
  @override
  String deleteItem({required Object name}) => '${name} بسڕدرێتەوە؟';
  @override
  String get allItemsFilter => 'هەموو';
  @override
  String get medicationItemsFilter => 'دەرمان';
  @override
  String get genericItems => 'کەرەستەی بەکاربردن';
  @override
  String get medicationItemType => 'دەرمان';
  @override
  String get genericItemType => 'کەرەستەی بەکاربردن';
  @override
  String get supplyType => 'جۆر';
  @override
  String get syringe => 'سرنجەکان';
  @override
  String get wipe => 'پەڕۆی پاککەرەوە';
  @override
  String get needle => 'دەرزییەکان';
  @override
  String get gloves => 'دەستکێشەکان';
  @override
  String get bandage => 'پلاستەرەکان';
  @override
  String get syringeType => 'جۆری سرنج';
  @override
  String get needleType => 'جۆری دەرزی';
  @override
  String get notSpecified => 'دیاری نەکراوە';
  @override
  String get syringeTypeStandard => 'ستاندارد';
  @override
  String get syringeTypeLowDeadSpace => 'بۆشایی مردووی کەم';
  @override
  String get syringeTypeFixedNeedle => 'دەرزیی جێگیر';
  @override
  String get needleTypeStandard => 'ستاندارد';
  @override
  String get needleTypeLowDeadSpace => 'بۆشایی مردووی کەم';
  @override
  String get add => 'زیادکردن';
  @override
  String get save => 'پاشەکەوتکردن';
  @override
  String get cancel => 'هەڵوەشاندنەوە';
  @override
  String get ok => 'باشە';
  @override
  String get next => 'دواتر';
  @override
  String get delete => 'سڕینەوە';
  @override
  String get deleteElement => 'ئەم شتە بسڕدرێتەوە؟';
  @override
  String get irreversibleAction => 'ئەم کارە ناگەڕێتەوە.';
  @override
  String get name => 'ناو';
  @override
  String get molecule => 'گەرد';
  @override
  String get ester => 'ئێستەر';
  @override
  String get estradiol => 'ئێسترادیۆل';
  @override
  String get progesterone => 'پرۆجێستێرۆن';
  @override
  String get testosterone => 'تێستۆستێرۆن';
  @override
  String get nandrolone => 'ناندرۆلۆن';
  @override
  String get dihydrotestosterone => 'دایهایدرۆتێستۆستێرۆن';
  @override
  String get spironolactone => 'سپیرۆنۆلاکتۆن';
  @override
  String get cyproteroneAcetate => 'سایپرۆتێرۆن ئەسیتات';
  @override
  String get leuprorelinAcetate => 'لیوپرۆرێلین ئەسیتات';
  @override
  String get bicalutamide => 'بیکالوتامید';
  @override
  String get decapeptyl => 'دیکاپێپتیل';
  @override
  String get raloxifene => 'ڕالۆکسیفین';
  @override
  String get tamoxifen => 'تامۆکسیفین';
  @override
  String get finasteride => 'فیناستێراید';
  @override
  String get dutasteride => 'دوتاستێراید';
  @override
  String get minoxidil => 'مینۆکسیدیل';
  @override
  String get pioglitazone => 'پیۆگلیتازۆن';
  @override
  String get enanthate => 'ئینانتات';
  @override
  String get valerate => 'ڤالێرات';
  @override
  String get cypionate => 'سایپیۆنات';
  @override
  String get undecylate => 'ئەندیسیلات';
  @override
  String get benzoate => 'بێنزۆات';
  @override
  String get cypionateSuspension => 'هەڵواسراوی سایپیۆنات';
  @override
  String get medicationEstradiolEnanthate => 'ئێسترادیۆل ئینانتات';
  @override
  String get medicationEstradiolValerate => 'ئێسترادیۆل ڤالێرات';
  @override
  String get medicationEstradiolCypionate => 'ئێسترادیۆل سایپیۆنات';
  @override
  String get medicationEstradiolUndecylate => 'ئێسترادیۆل ئەندیسیلات';
  @override
  String get medicationEstradiolBenzoate => 'ئێسترادیۆل بێنزۆات';
  @override
  String get medicationEstradiolCypionateSuspension =>
      'هەڵواسراوی ئێسترادیۆل سایپیۆنات';
  @override
  String get medicationTestosteroneEnanthate => 'تێستۆستێرۆن ئینانتات';
  @override
  String get medicationTestosteroneValerate => 'تێستۆستێرۆن ڤالێرات';
  @override
  String get medicationTestosteroneCypionate => 'تێستۆستێرۆن سایپیۆنات';
  @override
  String get medicationTestosteroneUndecylate => 'تێستۆستێرۆن ئەندیسیلات';
  @override
  String get medicationTestosteroneBenzoate => 'تێستۆستێرۆن بێنزۆات';
  @override
  String get medicationTestosteroneCypionateSuspension =>
      'هەڵواسراوی تێستۆستێرۆن سایپیۆنات';
  @override
  String get injection => 'دەرزی';
  @override
  String get oral => 'لە ڕێگەی دەمەوە';
  @override
  String get sublingual => 'ژێر زمان';
  @override
  String get patch => 'لەزگە';
  @override
  String get gel => 'جێڵ';
  @override
  String get implant => 'چێندراو';
  @override
  String get suppository => 'شیاف';
  @override
  String get transdermalSpray => 'سپرەیی سەر پێست';
  @override
  String get transdermalDrops => 'دڵۆپەی سەر پێست';
  @override
  String get deliveryForm => 'شێوە';
  @override
  String get deliveryFormPump => 'پەمپ';
  @override
  String get deliveryFormSachet => 'پاکەت';
  @override
  String get deliveryFormGram => 'تیوب';
  @override
  String get valueComparisonEqual => 'یەکسانە بە';
  @override
  String get valueComparisonBelow => 'یەکسان یان کەمتر';
  @override
  String get valueComparisonAbove => 'یەکسان یان زیاتر';
  @override
  String get injectionSideLeft => 'چەپ';
  @override
  String get injectionSideRight => 'ڕاست';
  @override
  String get placementLeft => 'لای چەپ';
  @override
  String get placementRight => 'لای ڕاست';
  @override
  String get placementLeftThigh => 'ڕانی چەپ';
  @override
  String get placementRightThigh => 'ڕانی ڕاست';
  @override
  String get placementLeftArm => 'قۆڵی چەپ';
  @override
  String get placementRightArm => 'قۆڵی ڕاست';
  @override
  String get placementLeftButtock => 'سمتی چەپ';
  @override
  String get placementRightButtock => 'سمتی ڕاست';
  @override
  String get placementLeftAbdomen => 'لای چەپی سک';
  @override
  String get placementRightAbdomen => 'لای ڕاستی سک';
  @override
  String get applicationSites => 'شوێنەکانی بەکارهێنان';
  @override
  String get applicationSitesDescription =>
      'ئەو شوێنانە بەڕێوە ببە کە بە نۆرە بەکاریان دەهێنیت';
  @override
  String get applicationSitesInstructions =>
      'ئەو شوێنانە بەڕێوە ببە کە بە نۆرە بەکاریان دەهێنیت. شوێنەکان بەپێی مێژووی ژەمەکانت پێشنیار دەکرێن. بۆ گۆڕینی ڕیزبەندی درێژ دابگرە.';
  @override
  String get addApplicationSite => 'زیادکردنی شوێن';
  @override
  String get customSiteLabel => 'ناوی شوێنی تایبەت';
  @override
  String get noApplicationSitesYet => 'هێشتا هیچ شوێنێک نییە';
  @override
  String get addSiteToGetStarted => 'بۆ دەستپێکردن لە خوارەوە شوێنێک زیاد بکە.';
  @override
  String get placementSuggestionPerScheduleTitle => 'پێشنیار بەپێی خشتە';
  @override
  String get placementSuggestionPerScheduleDescription =>
      'پێشنیاری شوێنی داهاتوو تەنها لەسەر مێژووی ئەم خشتەیە دابنێ.';
  @override
  String get requiredField => 'خانەی پێویست';
  @override
  String get mustBePositiveNumber => 'دەبێت ژمارەیەکی پۆزەتیڤ بێت';
  @override
  String get mustBeBetween1And28 => 'دەبێت لە نێوان 1 و 28 بێت';
  @override
  String mustBeAtMost({required Object max}) => 'دەبێت لە ${max} زیاتر نەبێت';
  @override
  String get invalidTotalAmount => 'کۆی بڕ نادروستە';
  @override
  String get cannotExceedTotalCapacity => 'نابێت لە کۆی توانا تێپەڕێت';
  @override
  String get calculatorTickValue => 'بەهای 1 هێڵ';
  @override
  String get calculatorTicks => 'هێڵ';
  @override
  String get calculatorMolarMass => 'بارستەی مۆلی';
  @override
  String get calculatorEnterEstradiol => 'ئاستی ئێسترادیۆلی تۆ';
  @override
  String get calculatorEnterTestosterone => 'ئاستی تێستۆستێرۆنی تۆ';
  @override
  String get levelCalculator => 'ژمێرەری ئاستەکان';
  @override
  String get doseConcentration => 'خەستی';
  @override
  String get decimalSeparator => 'جیاکەرەوەی دەیی';
  @override
  String get decimalPoint => 'خاڵ (0.5)';
  @override
  String get decimalComma => 'فاریزە (0,5)';
  @override
  String get levelsWidgetTitle => 'ئاستەکانی ئێسترادیۆل';
  @override
  String get levelsWidgetDescription =>
      'ئاستی خەمڵێنراوی ئێسترادیۆلت لە دەوروبەری ئێستادا پیشان دەدات';
  @override
  String get levelsWidgetPreviewSample => 'ئێستا 182 pg/mL';
  @override
  String get chartFutureIntake => '(ژەمی داهاتوو)';
  @override
  String get bloodTestSimulated => 'هاوشێوەکراو';
  @override
  String get bloodTestMissingIntakes =>
      'بۆ ڕێکخستن بەکارناهێنرێت: ژەمەکانی پێشوو تۆمار نەکراون';
  @override
  String get bloodTestNotExact => 'بۆ ڕێکخستن بەکارناهێنرێت: ئاستەکە ورد نییە';
  @override
  String get simulateFutureIntake => 'هاوشێوەکردنی ژەمی داهاتوو';
  @override
  String get simulateRecurringIntakes => 'هاوشێوەکردنی دووبارەبوو';
  @override
  String daysAgoCount({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ckb'))(
        count,
        one: '${count} ڕۆژ لەمەوبەر',
        other: '${count} ڕۆژ لەمەوبەر',
      );
  @override
  String inDaysCount({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ckb'))(
        count,
        one: 'دوای ${count} ڕۆژ',
        other: 'دوای ${count} ڕۆژ',
      );
  @override
  String scheduleFrequencyEveryNDays({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ckb'))(
        count,
        one: 'هەموو ڕۆژێک',
        other: 'هەر ${count} ڕۆژ جارێک',
      );
  @override
  String scheduleFrequencyOnDayEveryNMonths(
          {required num count, required Object day}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ckb'))(
        count,
        one: 'ڕۆژی ${day}، هەموو مانگێک',
        other: 'ڕۆژی ${day}، هەر ${count} مانگ جارێک',
      );
  @override
  String schedulesCreated({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ckb'))(
        count,
        one: '${count} دروست کراوە',
        other: '${count} دروست کراون',
      );
  @override
  String onHrtForDays({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ckb'))(
        count,
        one: '1 ڕۆژە لەسەر چارەسەری هۆرمۆنیت',
        other: '${count} ڕۆژە لەسەر چارەسەری هۆرمۆنیت',
      );
  @override
  String onHrtForWeeks({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ckb'))(
        count,
        one: '1 هەفتەیە لەسەر چارەسەری هۆرمۆنیت',
        other: '${count} هەفتەیە لەسەر چارەسەری هۆرمۆنیت',
      );
  @override
  String onHrtForMonths({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ckb'))(
        count,
        one: '1 مانگە لەسەر چارەسەری هۆرمۆنیت',
        other: '${count} مانگە لەسەر چارەسەری هۆرمۆنیت',
      );
  @override
  String onHrtForYears({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ckb'))(
        count,
        one: '1 ساڵە لەسەر چارەسەری هۆرمۆنیت',
        other: '${count} ساڵە لەسەر چارەسەری هۆرمۆنیت',
      );
  @override
  String intakesLoggedCount({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ckb'))(
        count,
        one: '1 ژەم تۆمار کراوە',
        other: '${count} ژەم تۆمار کراون',
      );
  @override
  String remaining({required num count, required Object unit}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ckb'))(
        count,
        one: '${count} ${unit} ماوە',
        other: '${count} ${unit} ماون',
      );
  @override
  String syringeRemaining({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ckb'))(
        count,
        one: '1 سرنج ماوە',
        other: '${count} سرنج ماون',
      );
  @override
  String wipeRemaining({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ckb'))(
        count,
        one: '1 پەڕۆی پاککەرەوە ماوە',
        other: '${count} پەڕۆی پاککەرەوە ماون',
      );
  @override
  String needleRemaining({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ckb'))(
        count,
        one: '1 دەرزی ماوە',
        other: '${count} دەرزی ماون',
      );
  @override
  String glovesRemaining({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ckb'))(
        count,
        one: '1 دەستکێش ماوە',
        other: '${count} دەستکێش ماون',
      );
  @override
  String bandageRemaining({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ckb'))(
        count,
        one: '1 پلاستەر ماوە',
        other: '${count} پلاستەر ماون',
      );
  @override
  String administrationRouteUnitPill({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ckb'))(
        count,
        one: 'حەب',
        other: 'حەب',
      );
  @override
  String administrationRouteUnitPatch({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ckb'))(
        count,
        one: 'لەزگە',
        other: 'لەزگە',
      );
  @override
  String administrationRouteUnitPump({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ckb'))(
        count,
        one: 'پەمپ',
        other: 'پەمپ',
      );
  @override
  String administrationRouteUnitSachet({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ckb'))(
        count,
        one: 'پاکەت',
        other: 'پاکەت',
      );
  @override
  String administrationRouteUnitGram({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ckb'))(
        count,
        one: 'گرام',
        other: 'گرام',
      );
  @override
  String administrationRouteUnitImplant({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ckb'))(
        count,
        one: 'چێندراو',
        other: 'چێندراو',
      );
  @override
  String administrationRouteUnitSuppository({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ckb'))(
        count,
        one: 'شیاف',
        other: 'شیاف',
      );
  @override
  String administrationRouteUnitSpray({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ckb'))(
        count,
        one: 'پرژە',
        other: 'پرژە',
      );
}

/// The flat map containing all translations for locale <ckb>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsCkb {
  dynamic _flatMapFunction(String path) {
    return switch (path) {
      'appTitle' => 'مۆنا',
      'nav_home' => 'مۆنا',
      'nav_intakes' => 'ژەمەکان',
      'nav_levels' => 'ئاستەکان',
      'nav_supplies' => 'پێداویستییەکان',
      'takeAnIntake' => 'تۆمارکردنی ژەمێک',
      'addAnItem' => 'زیادکردنی شتێک',
      'empty_home' => 'سەرەتا لە ڕێکخستنەکان خشتەیەک زیاد بکە',
      'allDone' => 'هەمووی تەواو بوو!',
      'noIntakesDue' => 'ئەمڕۆ هیچ ژەمێک نییە',
      'upcoming' => 'داهاتوو',
      'asNeeded' => 'لە کاتی پێویستدا',
      'taken' => 'وەرگیراو',
      'yesterday' => 'دوێنێ',
      'tomorrow' => 'سبەینێ',
      'lastTaken' => 'دوایین وەرگرتن',
      'neverTakenYet' => 'هێشتا وەرنەگیراوە',
      'scheduleFrequencyDaily' => 'ڕۆژانە',
      'scheduleFrequencyDailyDescription' => 'هەموو ڕۆژێک، لە کاتی دیاریکراودا',
      'scheduleFrequencyInterval' => 'ماوە',
      'scheduleFrequencyIntervalDescription' => 'هەر چەند ڕۆژ جارێک',
      'scheduleFrequencyWeekly' => 'هەفتانە',
      'scheduleFrequencyWeeklyDescription' => 'هەندێک ڕۆژی هەفتە',
      'scheduleFrequencyMonthly' => 'مانگانە',
      'scheduleFrequencyMonthlyDescription' => 'هەمان ڕۆژ لە هەموو مانگێکدا',
      'scheduleFrequencyAsNeeded' => 'لە کاتی پێویستدا',
      'scheduleFrequencyAsNeededDescription' => 'بێ خشتەی جێگیر',
      'newUpdateAvailable' => 'نوێکردنەوەیەکی نوێ بەردەستە!',
      'goToSettings' => 'بڕۆ بۆ ڕێکخستنەکان',
      'settingsTitle' => 'ڕێکخستنەکان',
      'notifications' => 'ئاگادارکردنەوەکان',
      'schedulesAndNotifications' => 'خشتەکان و ئاگادارکردنەوەکان',
      'general' => 'گشتی',
      'schedules' => 'خشتەکان',
      'noSchedules' => 'هیچ خشتەیەک نییە',
      'language' => 'زمان',
      'languageFollowDevice' => 'بەپێی زمانی ئامێرەکە',
      'enableNotifications' => 'چالاککردنی ئاگادارکردنەوەکان',
      'enableNotificationsDescription' => 'ناردنی بیرخەرەوە',
      'anchorToLastIntake' => 'دووبارە ژماردن بەپێی دوایین ژەم',
      'anchorToLastIntakeDescription' =>
        'ژەمی داهاتوو بە ماوەیەکی تەواو دوای دوایین وەرگرتنت دادەنێت',
      'notificationsDisabledTitle' => 'ئاگادارکردنەوەکان ناچالاکن',
      'clickToOpenSettings' => 'کرتە بکە بۆ کردنەوەی ڕێکخستنەکان',
      'exactRemindersDisabled' => 'کاتی وردی بیرخەرەوەکان ناچالاکە',
      'remindersDelayed' =>
        'لەوانەیە بیرخەرەوەکان کەمێک دوا بکەون. دەست لێ بدە بۆ کردنەوەی ڕێکخستنەکان.',
      'medicalSettings' => 'ڕێکخستنە پزیشکییەکان',
      'theme' => 'ڕووکار',
      'themeCustomizeColors' => 'ڕەنگەکانی بەرنامەکە بە دڵی خۆت بگۆڕە',
      'customThemeEnabled' => 'ڕووکاری تایبەت',
      'themeGenerate' => 'دروستکردن',
      'themeVariant' => 'جۆر',
      'themeContrast' => 'جیاوازیی ڕەنگ',
      'themeContrastStandard' => 'ستاندارد',
      'themeContrastMedium' => 'مامناوەند',
      'themeContrastHigh' => 'بەرز',
      'autoUpdate' => 'نوێکردنەوەی خۆکار',
      'autoUpdateDescription' =>
        'لە کاتی کردنەوەی بەرنامەکەدا خۆکارانە بۆ نوێکردنەوە بگەڕێ',
      'checkForUpdates' => 'گەڕان بۆ نوێکردنەوە',
      'checkForUpdatesDescription' =>
        'بە دەستی بۆ دوایین وەشان بگەڕێ\nئەمە بە ئینتەرنێتەوە دەتبەستێتەوە\n(هیچ داتایەک نانێردرێت)',
      'appVersion' => ({required Object version}) => 'Mona وەشانی ${version}',
      'getInvolved' => 'بەشداری بکە',
      'reportBug' => 'ڕاپۆرتکردنی هەڵەیەک',
      'reportBugDescription' => 'کێشەیەک لە GitHub بکەرەوە',
      'translateApp' => 'وەرگێڕانی بەرنامەکە',
      'translateAppDescription' => 'یارمەتیی وەرگێڕانی Mona بدە لە Weblate',
      'missingTranslation' => 'وەرگێڕانێک کەمە؟',
      'donate' => 'بەخشین',
      'donateDescription' => 'پشتگیریی Mona بکە لە Ko-fi',
      'backupSaved' => 'پاڵپشت پاشەکەوت کرا',
      'exportFailed' => ({required Object error}) =>
          'هەناردەکردن سەرکەوتوو نەبوو: ${error}',
      'importDataTitle' => 'هاوردەکردنی داتا',
      'importDataSubtitle' => 'گەڕاندنەوەی داتا لە پاڵپشتێکی JSON',
      'importDataOverwriteWarning' =>
        'ئەمە هەموو داتاکانی ئێستات بە پاڵپشتەکە دەگۆڕێتەوە. ئەم کارە ناگەڕێتەوە. دەتەوێت بەردەوام بیت؟',
      'importConfirm' => 'هاوردەکردن',
      'importSuccessfulTitle' => 'هاوردەکردن سەرکەوتوو بوو',
      'importRestartRequired' =>
        'تکایە بەرنامەکە دابخە و بیکەرەوە بۆ جێبەجێکردنی داتای گەڕێندراوە.',
      'closeApp' => 'داخستنی بەرنامە',
      'importFailed' => ({required Object error}) =>
          'هاوردەکردن سەرکەوتوو نەبوو: ${error}',
      'updates' => 'نوێکردنەوەکان',
      'dataManagement' => 'بەڕێوەبردنی داتا',
      'exportDataTitle' => 'هەناردەکردنی داتا',
      'exportDataSubtitle' => 'داتاکانت لە پەڕگەیەکی JSON پاشەکەوت بکە',
      'units' => 'یەکەکان',
      'updateNoCompatibleApk' =>
        'هیچ نوێکردنەوەیەکی گونجاو بۆ ئامێرەکەت نەدۆزرایەوە.',
      'updateAppUpToDate' => 'بەرنامەکەت نوێیە!',
      'updateCheckNetworkError' => 'ئێستا ناتوانرێت بۆ نوێکردنەوە بگەڕێت.',
      'updateDialogTitle' => 'نوێکردنەوە بەردەستە',
      'updateDialogBody' => (
              {required Object latest, required Object current}) =>
          'وەشانی ${latest} بەردەستە! (ئێستا: ${current})\n\nنوێکردنەوەیەکی گونجاو لەگەڵ ئامێرەکەت ئامادەی دامەزراندنە.',
      'updateDownloadAndInstall' => 'داگرتن و دامەزراندن',
      'updateInstallPermissionRequired' =>
        'بۆ دامەزراندنی نوێکردنەوەکان مۆڵەت پێویستە.',
      'updateDownloadingTitle' => 'نوێکردنەوە دادەگیرێت...',
      'updateFailedOpenInstaller' => ({required Object message}) =>
          'کردنەوەی دامەزرێنەر سەرکەوتوو نەبوو: ${message}',
      'updateDownloadFailed' =>
        'داگرتن سەرکەوتوو نەبوو. تکایە پەیوەندییەکەت بپشکنە.',
      'secretSettings' => 'ڕێکخستنە نهێنییەکان',
      'slimeMode' => 'دۆخی سلایم',
      'notificationMedicationReminderTitle' =>
        ({required Object scheduleName}) => 'کاتی وەرگرتنی ${scheduleName}ە',
      'notificationMedicationReminderBodyDate' => ({required Object date}) =>
          'بۆ ${date} دانراوە',
      'notificationMedicationReminderBodyTime' => ({required Object time}) =>
          'بۆ کاتژمێر ${time} دانراوە',
      'notificationMedicationReminderBodyWeekday' =>
        ({required Object weekday}) => 'بۆ ${weekday} دانراوە',
      'addSchedule' => 'زیادکردنی خشتەیەک',
      'addScheduleToGetStarted' => 'بۆ دەستپێکردن خشتەیەک زیاد بکە.',
      'newSchedule' => 'خشتەی نوێ',
      'every' => 'هەر',
      'days' => 'ڕۆژ',
      'dayOfMonth' => 'ڕۆژی مانگ',
      'months' => 'مانگ',
      'startDate' => 'بەرواری دەستپێک',
      'pickATime' => 'کاتێک هەڵبژێرە',
      'addIntakeTime' => 'زیادکردنی کاتێک',
      'editScheduleInfo' => 'دەستکاریی زانیاریی خشتە',
      'scheduling' => 'خشتەدانان',
      'editSchedule' => 'دەستکاریی خشتە',
      'deleteSchedule' => ({required Object name}) => '${name} بسڕدرێتەوە؟',
      'addNotification' => 'زیادکردنی ئاگادارکردنەوەیەک',
      'empty_intakes' => 'ژەمە وەرگیراوەکان لێرە دەردەکەون',
      'LevelsCalibration' => 'هاوسەنگکردن',
      'LevelsCalibrationDescription' =>
        'هاوسەنگکردنی لاساییکەرەوە بەپێی پشکنینەکانی خوێن',
      'HrtCounter' => 'ماوەی چارەسەری هۆرمۆنی',
      'HrtCounterDescription' =>
        'پیشانی بدە چەندە لەسەر چارەسەری هۆرمۆنیت و کۆی ژەمەکانت',
      'hrtStartDate' => 'بەرواری دەستپێکی چارەسەری هۆرمۆنی',
      'hrtStartDateDefault' => 'بەرواری یەکەم ژەمت',
      'hrtWidgetPlaceholder' => 'Mona بکەرەوە بۆ تۆمارکردنی یەکەم ژەمت',
      'hrtWidgetPreviewSample' => '8 مانگە لەسەر چارەسەری هۆرمۆنیت',
      'hrtWidgetPreviewIntakeSample' => '16 ژەم تۆمار کراون',
      'startOfDay' => 'سەرەتای ڕۆژ',
      'startOfDayDescription' => ({required Object time}) =>
          'کاتی پێش ${time} بۆ ڕۆژی پێشوو دەژمێردرێت',
      'chooseSchedule' => 'خشتەیەک هەڵبژێرە',
      'addSchedulesFirst' => 'سەرەتا خشتە زیاد بکە.',
      'editIntake' => 'دەستکاریی ژەم',
      'date' => 'بەروار',
      'amount' => 'بڕ',
      'takenAmount' => 'بڕی وەرگیراو',
      'wastedAmount' => 'بڕی بەفیڕۆچوو',
      'addWastedAmount' => 'زیادکردنی بڕی بەفیڕۆچوو',
      'none' => 'هیچ',
      'clear' => 'پاککردنەوە',
      'supplyItem' => 'پێداویستی',
      'chooseItem' => 'شتێک هەڵبژێرە',
      'noItemsToAdd' => 'هیچ شتێک بەردەست نییە',
      'injectionSide' => 'لای دەرزی لێدان',
      'deleteIntake' => 'ئەم ژەمە بسڕدرێتەوە؟',
      'takeMedication' => ({required Object scheduleName}) =>
          'وەرگرتنی ${scheduleName}',
      'takeIntake' => 'تۆمارکردنی ژەم',
      'intakeRecorded' => 'ژەم تۆمار کرا',
      'deadSpace' => 'بۆشایی مردوو',
      'addDeadSpace' => 'زیادکردنی بۆشایی مردوو',
      'suggested' => 'پێشنیارکراو',
      'deadSpaceStandard' => 'ستاندارد',
      'deadSpaceLowDeadSpaceSyringe' => 'سرنجی بۆشایی مردووی کەم',
      'deadSpaceLowDeadSpaceNeedle' => 'دەرزیی بۆشایی مردووی کەم',
      'deadSpaceFixedNeedle' => 'سرنجی دەرزی جێگیر',
      'deadSpaceCustom' => 'تایبەت',
      'enterDeadSpace' => 'بۆشایی مردوو بنووسە',
      'notes' => 'تێبینییەکان',
      'injectionType' => 'جۆری دەرزی لێدان',
      'intramuscular' => 'ناو ماسولکە',
      'subcutaneous' => 'ژێر پێست',
      'empty_levels' =>
        'بۆ دەستپێکردن پشکنینێکی خوێن زیاد بکە یان دەرزییەکی ئێسترادیۆل تۆمار بکە',
      'bloodTestsTitle' => 'پشکنینەکانی خوێن',
      'estradiolLevelsTitle' => 'ئاستەکانی ئێسترادیۆل',
      'week' => 'هـ',
      'twoWeeks' => '2 هـ',
      'threeMonths' => '3 م',
      'sixMonths' => '6 م',
      'month' => 'م',
      'year' => 'س',
      'empty_blood_tests' =>
        'پشکنینە ئەنجامدراوەکانی خوێن لێرە دەردەکەون. بە دوگمەی زیادکردن دەست پێ بکە!',
      'addBloodTest' => 'زیادکردنی پشکنینی خوێن',
      'editBloodTest' => 'دەستکاریی پشکنینی خوێن',
      'newBloodTest' => 'پشکنینی خوێنی نوێ',
      'deleteBloodTest' => 'ئەم پشکنینی خوێنە بسڕدرێتەوە؟',
      'estradiolLevelLabel' => 'ئاستی ئێسترادیۆل',
      'testosteroneLevelLabel' => 'ئاستی تێستۆستێرۆن',
      'bloodTestDateLabel' => 'بەرواری پشکنین',
      'chartNowConcentration' => ({required Object value}) => 'ئێستا ${value}',
      'empty_supplies' => 'هیچ پێداویستییەک نییە. بۆ دەستپێکردن شتێک زیاد بکە.',
      'newItem' => 'شتی نوێ',
      'adminRoute' => 'ڕێگای بەکارهێنان',
      'totalAmount' => 'کۆی بڕ',
      'concentration' => 'خەستی',
      'dosePerUnitLabel' => ({required Object unit}) => 'ژەم بۆ هەر ${unit}',
      'editItem' => 'دەستکاریی شت',
      'usedAmount' => 'بڕی بەکارهاتوو',
      'deleteItem' => ({required Object name}) => '${name} بسڕدرێتەوە؟',
      'allItemsFilter' => 'هەموو',
      'medicationItemsFilter' => 'دەرمان',
      'genericItems' => 'کەرەستەی بەکاربردن',
      'medicationItemType' => 'دەرمان',
      'genericItemType' => 'کەرەستەی بەکاربردن',
      'supplyType' => 'جۆر',
      'syringe' => 'سرنجەکان',
      'wipe' => 'پەڕۆی پاککەرەوە',
      'needle' => 'دەرزییەکان',
      'gloves' => 'دەستکێشەکان',
      'bandage' => 'پلاستەرەکان',
      'syringeType' => 'جۆری سرنج',
      'needleType' => 'جۆری دەرزی',
      'notSpecified' => 'دیاری نەکراوە',
      'syringeTypeStandard' => 'ستاندارد',
      'syringeTypeLowDeadSpace' => 'بۆشایی مردووی کەم',
      'syringeTypeFixedNeedle' => 'دەرزیی جێگیر',
      'needleTypeStandard' => 'ستاندارد',
      'needleTypeLowDeadSpace' => 'بۆشایی مردووی کەم',
      'add' => 'زیادکردن',
      'save' => 'پاشەکەوتکردن',
      'cancel' => 'هەڵوەشاندنەوە',
      'ok' => 'باشە',
      'next' => 'دواتر',
      'delete' => 'سڕینەوە',
      'deleteElement' => 'ئەم شتە بسڕدرێتەوە؟',
      'irreversibleAction' => 'ئەم کارە ناگەڕێتەوە.',
      'name' => 'ناو',
      'molecule' => 'گەرد',
      'ester' => 'ئێستەر',
      'estradiol' => 'ئێسترادیۆل',
      'progesterone' => 'پرۆجێستێرۆن',
      'testosterone' => 'تێستۆستێرۆن',
      'nandrolone' => 'ناندرۆلۆن',
      'dihydrotestosterone' => 'دایهایدرۆتێستۆستێرۆن',
      'spironolactone' => 'سپیرۆنۆلاکتۆن',
      'cyproteroneAcetate' => 'سایپرۆتێرۆن ئەسیتات',
      'leuprorelinAcetate' => 'لیوپرۆرێلین ئەسیتات',
      'bicalutamide' => 'بیکالوتامید',
      'decapeptyl' => 'دیکاپێپتیل',
      'raloxifene' => 'ڕالۆکسیفین',
      'tamoxifen' => 'تامۆکسیفین',
      'finasteride' => 'فیناستێراید',
      'dutasteride' => 'دوتاستێراید',
      'minoxidil' => 'مینۆکسیدیل',
      'pioglitazone' => 'پیۆگلیتازۆن',
      'enanthate' => 'ئینانتات',
      'valerate' => 'ڤالێرات',
      'cypionate' => 'سایپیۆنات',
      'undecylate' => 'ئەندیسیلات',
      'benzoate' => 'بێنزۆات',
      'cypionateSuspension' => 'هەڵواسراوی سایپیۆنات',
      'medicationEstradiolEnanthate' => 'ئێسترادیۆل ئینانتات',
      'medicationEstradiolValerate' => 'ئێسترادیۆل ڤالێرات',
      'medicationEstradiolCypionate' => 'ئێسترادیۆل سایپیۆنات',
      'medicationEstradiolUndecylate' => 'ئێسترادیۆل ئەندیسیلات',
      'medicationEstradiolBenzoate' => 'ئێسترادیۆل بێنزۆات',
      'medicationEstradiolCypionateSuspension' =>
        'هەڵواسراوی ئێسترادیۆل سایپیۆنات',
      'medicationTestosteroneEnanthate' => 'تێستۆستێرۆن ئینانتات',
      'medicationTestosteroneValerate' => 'تێستۆستێرۆن ڤالێرات',
      'medicationTestosteroneCypionate' => 'تێستۆستێرۆن سایپیۆنات',
      'medicationTestosteroneUndecylate' => 'تێستۆستێرۆن ئەندیسیلات',
      'medicationTestosteroneBenzoate' => 'تێستۆستێرۆن بێنزۆات',
      'medicationTestosteroneCypionateSuspension' =>
        'هەڵواسراوی تێستۆستێرۆن سایپیۆنات',
      'injection' => 'دەرزی',
      'oral' => 'لە ڕێگەی دەمەوە',
      'sublingual' => 'ژێر زمان',
      'patch' => 'لەزگە',
      'gel' => 'جێڵ',
      'implant' => 'چێندراو',
      'suppository' => 'شیاف',
      'transdermalSpray' => 'سپرەیی سەر پێست',
      'transdermalDrops' => 'دڵۆپەی سەر پێست',
      'deliveryForm' => 'شێوە',
      'deliveryFormPump' => 'پەمپ',
      'deliveryFormSachet' => 'پاکەت',
      'deliveryFormGram' => 'تیوب',
      'valueComparisonEqual' => 'یەکسانە بە',
      'valueComparisonBelow' => 'یەکسان یان کەمتر',
      'valueComparisonAbove' => 'یەکسان یان زیاتر',
      'injectionSideLeft' => 'چەپ',
      'injectionSideRight' => 'ڕاست',
      'placementLeft' => 'لای چەپ',
      'placementRight' => 'لای ڕاست',
      'placementLeftThigh' => 'ڕانی چەپ',
      'placementRightThigh' => 'ڕانی ڕاست',
      'placementLeftArm' => 'قۆڵی چەپ',
      'placementRightArm' => 'قۆڵی ڕاست',
      'placementLeftButtock' => 'سمتی چەپ',
      'placementRightButtock' => 'سمتی ڕاست',
      'placementLeftAbdomen' => 'لای چەپی سک',
      'placementRightAbdomen' => 'لای ڕاستی سک',
      'applicationSites' => 'شوێنەکانی بەکارهێنان',
      'applicationSitesDescription' =>
        'ئەو شوێنانە بەڕێوە ببە کە بە نۆرە بەکاریان دەهێنیت',
      'applicationSitesInstructions' =>
        'ئەو شوێنانە بەڕێوە ببە کە بە نۆرە بەکاریان دەهێنیت. شوێنەکان بەپێی مێژووی ژەمەکانت پێشنیار دەکرێن. بۆ گۆڕینی ڕیزبەندی درێژ دابگرە.',
      'addApplicationSite' => 'زیادکردنی شوێن',
      'customSiteLabel' => 'ناوی شوێنی تایبەت',
      'noApplicationSitesYet' => 'هێشتا هیچ شوێنێک نییە',
      'addSiteToGetStarted' => 'بۆ دەستپێکردن لە خوارەوە شوێنێک زیاد بکە.',
      'placementSuggestionPerScheduleTitle' => 'پێشنیار بەپێی خشتە',
      'placementSuggestionPerScheduleDescription' =>
        'پێشنیاری شوێنی داهاتوو تەنها لەسەر مێژووی ئەم خشتەیە دابنێ.',
      'requiredField' => 'خانەی پێویست',
      'mustBePositiveNumber' => 'دەبێت ژمارەیەکی پۆزەتیڤ بێت',
      'mustBeBetween1And28' => 'دەبێت لە نێوان 1 و 28 بێت',
      'mustBeAtMost' => ({required Object max}) =>
          'دەبێت لە ${max} زیاتر نەبێت',
      'invalidTotalAmount' => 'کۆی بڕ نادروستە',
      'cannotExceedTotalCapacity' => 'نابێت لە کۆی توانا تێپەڕێت',
      'calculatorTickValue' => 'بەهای 1 هێڵ',
      'calculatorTicks' => 'هێڵ',
      'calculatorMolarMass' => 'بارستەی مۆلی',
      'calculatorEnterEstradiol' => 'ئاستی ئێسترادیۆلی تۆ',
      'calculatorEnterTestosterone' => 'ئاستی تێستۆستێرۆنی تۆ',
      'levelCalculator' => 'ژمێرەری ئاستەکان',
      'doseConcentration' => 'خەستی',
      'decimalSeparator' => 'جیاکەرەوەی دەیی',
      'decimalPoint' => 'خاڵ (0.5)',
      'decimalComma' => 'فاریزە (0,5)',
      'levelsWidgetTitle' => 'ئاستەکانی ئێسترادیۆل',
      'levelsWidgetDescription' =>
        'ئاستی خەمڵێنراوی ئێسترادیۆلت لە دەوروبەری ئێستادا پیشان دەدات',
      'levelsWidgetPreviewSample' => 'ئێستا 182 pg/mL',
      'chartFutureIntake' => '(ژەمی داهاتوو)',
      'bloodTestSimulated' => 'هاوشێوەکراو',
      'bloodTestMissingIntakes' =>
        'بۆ ڕێکخستن بەکارناهێنرێت: ژەمەکانی پێشوو تۆمار نەکراون',
      'bloodTestNotExact' => 'بۆ ڕێکخستن بەکارناهێنرێت: ئاستەکە ورد نییە',
      'simulateFutureIntake' => 'هاوشێوەکردنی ژەمی داهاتوو',
      'simulateRecurringIntakes' => 'هاوشێوەکردنی دووبارەبوو',
      'daysAgoCount' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ckb'))(
            count,
            one: '${count} ڕۆژ لەمەوبەر',
            other: '${count} ڕۆژ لەمەوبەر',
          ),
      'inDaysCount' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ckb'))(
            count,
            one: 'دوای ${count} ڕۆژ',
            other: 'دوای ${count} ڕۆژ',
          ),
      'scheduleFrequencyEveryNDays' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ckb'))(
            count,
            one: 'هەموو ڕۆژێک',
            other: 'هەر ${count} ڕۆژ جارێک',
          ),
      'scheduleFrequencyOnDayEveryNMonths' => (
              {required num count, required Object day}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ckb'))(
            count,
            one: 'ڕۆژی ${day}، هەموو مانگێک',
            other: 'ڕۆژی ${day}، هەر ${count} مانگ جارێک',
          ),
      'schedulesCreated' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ckb'))(
            count,
            one: '${count} دروست کراوە',
            other: '${count} دروست کراون',
          ),
      'onHrtForDays' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ckb'))(
            count,
            one: '1 ڕۆژە لەسەر چارەسەری هۆرمۆنیت',
            other: '${count} ڕۆژە لەسەر چارەسەری هۆرمۆنیت',
          ),
      'onHrtForWeeks' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ckb'))(
            count,
            one: '1 هەفتەیە لەسەر چارەسەری هۆرمۆنیت',
            other: '${count} هەفتەیە لەسەر چارەسەری هۆرمۆنیت',
          ),
      'onHrtForMonths' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ckb'))(
            count,
            one: '1 مانگە لەسەر چارەسەری هۆرمۆنیت',
            other: '${count} مانگە لەسەر چارەسەری هۆرمۆنیت',
          ),
      'onHrtForYears' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ckb'))(
            count,
            one: '1 ساڵە لەسەر چارەسەری هۆرمۆنیت',
            other: '${count} ساڵە لەسەر چارەسەری هۆرمۆنیت',
          ),
      'intakesLoggedCount' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ckb'))(
            count,
            one: '1 ژەم تۆمار کراوە',
            other: '${count} ژەم تۆمار کراون',
          ),
      'remaining' => ({required num count, required Object unit}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ckb'))(
            count,
            one: '${count} ${unit} ماوە',
            other: '${count} ${unit} ماون',
          ),
      'syringeRemaining' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ckb'))(
            count,
            one: '1 سرنج ماوە',
            other: '${count} سرنج ماون',
          ),
      'wipeRemaining' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ckb'))(
            count,
            one: '1 پەڕۆی پاککەرەوە ماوە',
            other: '${count} پەڕۆی پاککەرەوە ماون',
          ),
      'needleRemaining' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ckb'))(
            count,
            one: '1 دەرزی ماوە',
            other: '${count} دەرزی ماون',
          ),
      'glovesRemaining' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ckb'))(
            count,
            one: '1 دەستکێش ماوە',
            other: '${count} دەستکێش ماون',
          ),
      'bandageRemaining' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ckb'))(
            count,
            one: '1 پلاستەر ماوە',
            other: '${count} پلاستەر ماون',
          ),
      'administrationRouteUnitPill' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ckb'))(
            count,
            one: 'حەب',
            other: 'حەب',
          ),
      'administrationRouteUnitPatch' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ckb'))(
            count,
            one: 'لەزگە',
            other: 'لەزگە',
          ),
      'administrationRouteUnitPump' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ckb'))(
            count,
            one: 'پەمپ',
            other: 'پەمپ',
          ),
      'administrationRouteUnitSachet' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ckb'))(
            count,
            one: 'پاکەت',
            other: 'پاکەت',
          ),
      'administrationRouteUnitGram' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ckb'))(
            count,
            one: 'گرام',
            other: 'گرام',
          ),
      'administrationRouteUnitImplant' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ckb'))(
            count,
            one: 'چێندراو',
            other: 'چێندراو',
          ),
      'administrationRouteUnitSuppository' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ckb'))(
            count,
            one: 'شیاف',
            other: 'شیاف',
          ),
      'administrationRouteUnitSpray' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ckb'))(
            count,
            one: 'پرژە',
            other: 'پرژە',
          ),
      _ => null,
    };
  }
}
