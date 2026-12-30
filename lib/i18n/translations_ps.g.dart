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
class TranslationsPs extends Translations
    with BaseTranslations<AppLocale, Translations> {
  /// You can call this constructor and build your own translation instance of this locale.
  /// Constructing via the enum [AppLocale.build] is preferred.
  TranslationsPs(
      {Map<String, Node>? overrides,
      PluralResolver? cardinalResolver,
      PluralResolver? ordinalResolver,
      TranslationMetadata<AppLocale, Translations>? meta})
      : assert(overrides == null,
            'Set "translation_overrides: true" in order to enable this feature.'),
        $meta = meta ??
            TranslationMetadata(
              locale: AppLocale.ps,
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

  /// Metadata for the translations of <ps>.
  @override
  final TranslationMetadata<AppLocale, Translations> $meta;

  /// Access flat map
  @override
  dynamic operator [](String key) =>
      $meta.getTranslation(key) ?? super.$meta.getTranslation(key);

  late final TranslationsPs _root = this; // ignore: unused_field

  @override
  TranslationsPs $copyWith(
          {TranslationMetadata<AppLocale, Translations>? meta}) =>
      TranslationsPs(meta: meta ?? this.$meta);

  // Translations
  @override
  String get nav_intakes => 'دوزونه';
  @override
  String get nav_levels => 'کچې';
  @override
  String get nav_supplies => 'توکي';
  @override
  String get takeAnIntake => 'یو دوز ثبت کړئ';
  @override
  String get addAnItem => 'یو توکی ورزیات کړئ';
  @override
  String get empty_home => 'په امستنو کې د یو مهالویش په ورزیاتولو پیل وکړئ';
  @override
  String get allDone => 'ټول بشپړ شول!';
  @override
  String get noIntakesDue => 'نن هېڅ دوز نشته';
  @override
  String get upcoming => 'راتلونکي';
  @override
  String get asNeeded => 'د اړتیا پر مهال';
  @override
  String get taken => 'اخیستل شوی';
  @override
  String get yesterday => 'پرون';
  @override
  String get tomorrow => 'سبا';
  @override
  String get lastTaken => 'وروستی اخیستل';
  @override
  String get neverTakenYet => 'تر اوسه نه دی اخیستل شوی';
  @override
  String get scheduleFrequencyDaily => 'ورځنی';
  @override
  String get scheduleFrequencyDailyDescription => 'هره ورځ، په ټاکلو وختونو کې';
  @override
  String get scheduleFrequencyInterval => 'واټن';
  @override
  String get scheduleFrequencyIntervalDescription => 'په هرو څو ورځو کې';
  @override
  String get scheduleFrequencyWeekly => 'اونیز';
  @override
  String get scheduleFrequencyWeeklyDescription => 'د اونۍ ځینې ورځې';
  @override
  String get scheduleFrequencyMonthly => 'میاشتنی';
  @override
  String get scheduleFrequencyMonthlyDescription => 'د هرې میاشتې په همدغه ورځ';
  @override
  String get scheduleFrequencyAsNeeded => 'د اړتیا پر مهال';
  @override
  String get scheduleFrequencyAsNeededDescription => 'ثابت مهالویش نشته';
  @override
  String get newUpdateAvailable => 'نوې اوسمهالونه شتون لري!';
  @override
  String get goToSettings => 'امستنو ته ورشئ';
  @override
  String get settingsTitle => 'امستنې';
  @override
  String get notifications => 'خبرتیاوې';
  @override
  String get schedulesAndNotifications => 'مهالویشونه او خبرتیاوې';
  @override
  String get general => 'عمومي';
  @override
  String get schedules => 'مهالویشونه';
  @override
  String get noSchedules => 'هېڅ مهالویش نشته';
  @override
  String get language => 'ژبه';
  @override
  String get languageFollowDevice => 'د وسیلې ژبه تعقیب کړئ';
  @override
  String get enableNotifications => 'خبرتیاوې فعالې کړئ';
  @override
  String get enableNotificationsDescription => 'یادونې ولېږئ';
  @override
  String get anchorToLastIntake => 'د وروستي دوز پر بنسټ بیا محاسبه کړئ';
  @override
  String get anchorToLastIntakeDescription =>
      'راتلونکی دوز ستاسو د وروستي اخیستلو څخه یو بشپړ واټن وروسته ټاکي';
  @override
  String get notificationsDisabledTitle => 'خبرتیاوې غیر فعالې دي';
  @override
  String get clickToOpenSettings => 'د امستنو د پرانیستلو لپاره کلیک وکړئ';
  @override
  String get exactRemindersDisabled => 'د یادونو دقیق وختونه غیر فعال دي';
  @override
  String get remindersDelayed =>
      'کېدای شي یادونې لږ وځنډېږي. د امستنو د پرانیستلو لپاره ټک ورکړئ.';
  @override
  String get medicalSettings => 'طبي امستنې';
  @override
  String get theme => 'بڼه';
  @override
  String get themeCustomizeColors => 'د اپلیکېشن رنګونه دودیز کړئ';
  @override
  String get customThemeEnabled => 'دودیزه بڼه';
  @override
  String get themeGenerate => 'جوړول';
  @override
  String get themeVariant => 'ډول';
  @override
  String get themeContrast => 'توپیر';
  @override
  String get themeContrastStandard => 'معیاري';
  @override
  String get themeContrastMedium => 'منځنی';
  @override
  String get themeContrastHigh => 'لوړ';
  @override
  String get autoUpdate => 'خپلکاره اوسمهالول';
  @override
  String get autoUpdateDescription =>
      'د اپلیکېشن د پرانیستلو پر مهال په خپلکار ډول نوې اوسمهالونې وګورئ';
  @override
  String get checkForUpdates => 'اوسمهالونې وګورئ';
  @override
  String get checkForUpdatesDescription =>
      'وروستۍ نسخه په لاسي ډول وګورئ\nدا به تاسو له انټرنېټ سره ونښلوي\n(هېڅ معلومات نه لېږل کېږي)';
  @override
  String appVersion({required Object version}) => 'Mona نسخه ${version}';
  @override
  String get getInvolved => 'ونډه واخلئ';
  @override
  String get reportBug => 'د ستونزې راپور ورکړئ';
  @override
  String get reportBugDescription => 'په GitHub کې یوه ستونزه پرانیزئ';
  @override
  String get translateApp => 'اپلیکېشن وژباړئ';
  @override
  String get translateAppDescription =>
      'په Weblate کې د Mona په ژباړه کې مرسته وکړئ';
  @override
  String get missingTranslation => 'ایا کومه ژباړه نشته؟';
  @override
  String get donate => 'بسپنه ورکړئ';
  @override
  String get donateDescription => 'په Ko-fi کې د Mona ملاتړ وکړئ';
  @override
  String get backupSaved => 'شاتړ خوندي شو';
  @override
  String exportFailed({required Object error}) => 'صادرول ناکام شول: ${error}';
  @override
  String get importDataTitle => 'معلومات واردول';
  @override
  String get importDataSubtitle => 'د JSON له شاتړ څخه معلومات بېرته راوګرځوئ';
  @override
  String get importDataOverwriteWarning =>
      'دا به ستاسو ټول اوسني معلومات په شاتړ بدل کړي. دا کړنه نه شي بېرته کېدای. غواړئ دوام ورکړئ؟';
  @override
  String get importConfirm => 'واردول';
  @override
  String get importSuccessfulTitle => 'واردول بریالي شول';
  @override
  String get importRestartRequired =>
      'د بېرته راګرځول شویو معلوماتو د پلي کولو لپاره مهرباني وکړئ اپلیکېشن بیا پیل کړئ.';
  @override
  String get closeApp => 'اپلیکېشن بند کړئ';
  @override
  String importFailed({required Object error}) => 'واردول ناکام شول: ${error}';
  @override
  String get updates => 'اوسمهالونې';
  @override
  String get dataManagement => 'د معلوماتو مدیریت';
  @override
  String get exportDataTitle => 'معلومات صادرول';
  @override
  String get exportDataSubtitle => 'خپل معلومات په یوه JSON فایل کې خوندي کړئ';
  @override
  String get units => 'واحدونه';
  @override
  String get updateNoCompatibleApk =>
      'ستاسو د وسیلې لپاره هېڅ مناسبه اوسمهالونه ونه موندل شوه.';
  @override
  String get updateAppUpToDate => 'ستاسو اپلیکېشن تازه دی!';
  @override
  String get updateCheckNetworkError => 'اوس مهال اوسمهالونې نه شي کتل کېدای.';
  @override
  String get updateDialogTitle => 'اوسمهالونه شتون لري';
  @override
  String updateDialogBody({required Object latest, required Object current}) =>
      'نسخه ${latest} شتون لري! (اوسنۍ: ${current})\n\nستاسو له وسیلې سره مناسبه اوسمهالونه د نصبولو لپاره چمتو ده.';
  @override
  String get updateDownloadAndInstall => 'ښکته کول او نصبول';
  @override
  String get updateInstallPermissionRequired =>
      'د اوسمهالونو د نصبولو لپاره اجازه اړینه ده.';
  @override
  String get updateDownloadingTitle => 'اوسمهالونه ښکته کېږي...';
  @override
  String updateFailedOpenInstaller({required Object message}) =>
      'د نصبونکي پرانیستل ناکام شول: ${message}';
  @override
  String get updateDownloadFailed =>
      'ښکته کول ناکام شول. مهرباني وکړئ خپله اړیکه وګورئ.';
  @override
  String get secretSettings => 'پټې امستنې';
  @override
  String get slimeMode => 'د سلایم حالت';
  @override
  String notificationMedicationReminderTitle({required Object scheduleName}) =>
      'د ${scheduleName} د اخیستلو وخت دی';
  @override
  String notificationMedicationReminderBodyDate({required Object date}) =>
      'د ${date} لپاره ټاکل شوی';
  @override
  String notificationMedicationReminderBodyTime({required Object time}) =>
      'د ${time} بجو لپاره ټاکل شوی';
  @override
  String notificationMedicationReminderBodyWeekday({required Object weekday}) =>
      'د ${weekday} لپاره ټاکل شوی';
  @override
  String get addSchedule => 'یو مهالویش ورزیات کړئ';
  @override
  String get addScheduleToGetStarted => 'د پیل لپاره یو مهالویش ورزیات کړئ.';
  @override
  String get newSchedule => 'نوی مهالویش';
  @override
  String get every => 'هر';
  @override
  String get days => 'ورځې';
  @override
  String get dayOfMonth => 'د میاشتې ورځ';
  @override
  String get months => 'میاشتې';
  @override
  String get startDate => 'د پیل نېټه';
  @override
  String get pickATime => 'یو وخت وټاکئ';
  @override
  String get addIntakeTime => 'یو وخت ورزیات کړئ';
  @override
  String get editScheduleInfo => 'د مهالویش معلومات سم کړئ';
  @override
  String get scheduling => 'مهالویش جوړول';
  @override
  String get editSchedule => 'مهالویش سم کړئ';
  @override
  String deleteSchedule({required Object name}) => '${name} ړنګ شي؟';
  @override
  String get addNotification => 'یوه خبرتیا ورزیاته کړئ';
  @override
  String get empty_intakes => 'اخیستل شوي دوزونه به دلته ښکاره شي';
  @override
  String get LevelsCalibration => 'کالیبریشن';
  @override
  String get LevelsCalibrationDescription =>
      'سمولېټر د وینې د ازموینو پر بنسټ کالیبره کړئ';
  @override
  String get HrtCounter => 'په هورموني درملنه کې تېر شوی وخت';
  @override
  String get HrtCounterDescription =>
      'وښایئ چې څومره وخت په هورموني درملنه یاست او ستاسو ټول دوزونه';
  @override
  String get hrtStartDate => 'د هورموني درملنې د پیل نېټه';
  @override
  String get hrtStartDateDefault => 'ستاسو د لومړي دوز نېټه';
  @override
  String get hrtWidgetPlaceholder =>
      'د خپل لومړي دوز د ثبتولو لپاره Mona پرانیزئ';
  @override
  String get hrtWidgetPreviewSample =>
      '8 میاشتې کېږي چې په هورموني درملنه یاست';
  @override
  String get hrtWidgetPreviewIntakeSample => '16 دوزونه ثبت شوي';
  @override
  String get startOfDay => 'د ورځې پیل';
  @override
  String startOfDayDescription({required Object time}) =>
      'له ${time} مخکې وخت د تېرې ورځې په حساب کېږي';
  @override
  String get chooseSchedule => 'یو مهالویش وټاکئ';
  @override
  String get addSchedulesFirst => 'لومړی مهالویشونه ورزیات کړئ.';
  @override
  String get editIntake => 'دوز سم کړئ';
  @override
  String get date => 'نېټه';
  @override
  String get amount => 'اندازه';
  @override
  String get takenAmount => 'اخیستل شوې اندازه';
  @override
  String get wastedAmount => 'ضایع شوې اندازه';
  @override
  String get addWastedAmount => 'ضایع شوې اندازه ورزیاته کړئ';
  @override
  String get none => 'هېڅ';
  @override
  String get clear => 'پاکول';
  @override
  String get supplyItem => 'توکی';
  @override
  String get chooseItem => 'یو توکی وټاکئ';
  @override
  String get noItemsToAdd => 'هېڅ توکی نشته';
  @override
  String get injectionSide => 'د پیچکارۍ اړخ';
  @override
  String get deleteIntake => 'دا دوز ړنګ شي؟';
  @override
  String takeMedication({required Object scheduleName}) =>
      '${scheduleName} واخلئ';
  @override
  String get takeIntake => 'دوز ثبت کړئ';
  @override
  String get intakeRecorded => 'دوز ثبت شو';
  @override
  String get deadSpace => 'مړه فضا';
  @override
  String get addDeadSpace => 'مړه فضا ورزیاته کړئ';
  @override
  String get suggested => 'وړاندیز شوی';
  @override
  String get deadSpaceStandard => 'معیاري';
  @override
  String get deadSpaceLowDeadSpaceSyringe => 'د کمې مړې فضا سرنج';
  @override
  String get deadSpaceLowDeadSpaceNeedle => 'د کمې مړې فضا ستنه';
  @override
  String get deadSpaceFixedNeedle => 'د ثابتې ستنې سرنج';
  @override
  String get deadSpaceCustom => 'دودیز';
  @override
  String get enterDeadSpace => 'مړه فضا ولیکئ';
  @override
  String get notes => 'یادښتونه';
  @override
  String get injectionType => 'د پیچکارۍ ډول';
  @override
  String get intramuscular => 'په عضله کې';
  @override
  String get subcutaneous => 'تر پوستکي لاندې';
  @override
  String get empty_levels =>
      'د پیل لپاره د وینې یوه ازموینه ورزیاته کړئ یا د استرادیول یوه پیچکاري ثبت کړئ';
  @override
  String get bloodTestsTitle => 'د وینې ازموینې';
  @override
  String get estradiolLevelsTitle => 'د استرادیول کچې';
  @override
  String get week => 'ا';
  @override
  String get twoWeeks => '2 ا';
  @override
  String get threeMonths => '3 م';
  @override
  String get sixMonths => '6 م';
  @override
  String get month => 'م';
  @override
  String get year => 'ک';
  @override
  String get empty_blood_tests =>
      'ترسره شوې د وینې ازموینې به دلته ښکاره شي. د ورزیاتولو په تڼۍ پیل وکړئ!';
  @override
  String get addBloodTest => 'د وینې ازموینه ورزیاته کړئ';
  @override
  String get editBloodTest => 'د وینې ازموینه سمه کړئ';
  @override
  String get newBloodTest => 'د وینې نوې ازموینه';
  @override
  String get deleteBloodTest => 'دا د وینې ازموینه ړنګه شي؟';
  @override
  String get estradiolLevelLabel => 'د استرادیول کچه';
  @override
  String get testosteroneLevelLabel => 'د ټسټوسټېرون کچه';
  @override
  String get bloodTestDateLabel => 'د ازموینې نېټه';
  @override
  String chartNowConcentration({required Object value}) => 'اوس ${value}';
  @override
  String get empty_supplies => 'هېڅ توکي نشته. د پیل لپاره یو توکی ورزیات کړئ.';
  @override
  String get newItem => 'نوی توکی';
  @override
  String get adminRoute => 'د کارولو لاره';
  @override
  String get totalAmount => 'ټوله اندازه';
  @override
  String get concentration => 'غلظت';
  @override
  String dosePerUnitLabel({required Object unit}) => 'دوز په هر ${unit} کې';
  @override
  String get editItem => 'توکی سم کړئ';
  @override
  String get usedAmount => 'کارول شوې اندازه';
  @override
  String deleteItem({required Object name}) => '${name} ړنګ شي؟';
  @override
  String get allItemsFilter => 'ټول';
  @override
  String get medicationItemsFilter => 'درمل';
  @override
  String get genericItems => 'مصرفي توکي';
  @override
  String get medicationItemType => 'درمل';
  @override
  String get genericItemType => 'مصرفي توکی';
  @override
  String get supplyType => 'ډول';
  @override
  String get syringe => 'سرنجونه';
  @override
  String get wipe => 'پاکوونکي دسمالونه';
  @override
  String get needle => 'ستنې';
  @override
  String get gloves => 'دستکشې';
  @override
  String get bandage => 'پلسترونه';
  @override
  String get syringeType => 'د سرنج ډول';
  @override
  String get needleType => 'د ستنې ډول';
  @override
  String get notSpecified => 'نه دی ټاکل شوی';
  @override
  String get syringeTypeStandard => 'معیاري';
  @override
  String get syringeTypeLowDeadSpace => 'کمه مړه فضا';
  @override
  String get syringeTypeFixedNeedle => 'ثابته ستنه';
  @override
  String get needleTypeStandard => 'معیاري';
  @override
  String get needleTypeLowDeadSpace => 'کمه مړه فضا';
  @override
  String get add => 'ورزیاتول';
  @override
  String get save => 'خوندي کول';
  @override
  String get cancel => 'لغوه کول';
  @override
  String get ok => 'سمه ده';
  @override
  String get next => 'بل';
  @override
  String get delete => 'ړنګول';
  @override
  String get deleteElement => 'دا توکی ړنګ شي؟';
  @override
  String get irreversibleAction => 'دا کړنه نه شي بېرته کېدای.';
  @override
  String get name => 'نوم';
  @override
  String get molecule => 'مالیکول';
  @override
  String get ester => 'اېسټر';
  @override
  String get estradiol => 'استرادیول';
  @override
  String get progesterone => 'پروجېسټېرون';
  @override
  String get testosterone => 'ټسټوسټېرون';
  @override
  String get nandrolone => 'نانډرولون';
  @override
  String get dihydrotestosterone => 'ډای هایډرو ټسټوسټېرون';
  @override
  String get spironolactone => 'سپیرونولاکټون';
  @override
  String get cyproteroneAcetate => 'سایپروټېرون اسېټېټ';
  @override
  String get leuprorelinAcetate => 'لیوپرورېلین اسېټېټ';
  @override
  String get bicalutamide => 'بیکالوټامایډ';
  @override
  String get decapeptyl => 'ډیکاپېپټیل';
  @override
  String get raloxifene => 'رالوکسیفین';
  @override
  String get tamoxifen => 'ټاموکسیفین';
  @override
  String get finasteride => 'فیناسټېرایډ';
  @override
  String get dutasteride => 'ډوټاسټېرایډ';
  @override
  String get minoxidil => 'مینوکسیډیل';
  @override
  String get pioglitazone => 'پیوګلیټازون';
  @override
  String get enanthate => 'اینانټېټ';
  @override
  String get valerate => 'والېرېټ';
  @override
  String get cypionate => 'سایپیونېټ';
  @override
  String get undecylate => 'انډېسیلېټ';
  @override
  String get benzoate => 'بېنزوېټ';
  @override
  String get cypionateSuspension => 'د سایپیونېټ سسپېنشن';
  @override
  String get medicationEstradiolEnanthate => 'استرادیول اینانټېټ';
  @override
  String get medicationEstradiolValerate => 'استرادیول والېرېټ';
  @override
  String get medicationEstradiolCypionate => 'استرادیول سایپیونېټ';
  @override
  String get medicationEstradiolUndecylate => 'استرادیول انډېسیلېټ';
  @override
  String get medicationEstradiolBenzoate => 'استرادیول بېنزوېټ';
  @override
  String get medicationEstradiolCypionateSuspension =>
      'د استرادیول سایپیونېټ سسپېنشن';
  @override
  String get medicationTestosteroneEnanthate => 'ټسټوسټېرون اینانټېټ';
  @override
  String get medicationTestosteroneValerate => 'ټسټوسټېرون والېرېټ';
  @override
  String get medicationTestosteroneCypionate => 'ټسټوسټېرون سایپیونېټ';
  @override
  String get medicationTestosteroneUndecylate => 'ټسټوسټېرون انډېسیلېټ';
  @override
  String get medicationTestosteroneBenzoate => 'ټسټوسټېرون بېنزوېټ';
  @override
  String get medicationTestosteroneCypionateSuspension =>
      'د ټسټوسټېرون سایپیونېټ سسپېنشن';
  @override
  String get injection => 'پیچکاري';
  @override
  String get oral => 'د خولې له لارې';
  @override
  String get sublingual => 'تر ژبې لاندې';
  @override
  String get patch => 'پټۍ';
  @override
  String get gel => 'جېل';
  @override
  String get implant => 'اېمپلانټ';
  @override
  String get suppository => 'شیاف';
  @override
  String get transdermalSpray => 'د پوستکي سپرې';
  @override
  String get transdermalDrops => 'د پوستکي څاڅکي';
  @override
  String get deliveryForm => 'بڼه';
  @override
  String get deliveryFormPump => 'پمپ';
  @override
  String get deliveryFormSachet => 'کڅوړه';
  @override
  String get deliveryFormGram => 'ټیوب';
  @override
  String get valueComparisonEqual => 'مساوي له';
  @override
  String get valueComparisonBelow => 'مساوي یا ټیټ';
  @override
  String get valueComparisonAbove => 'مساوي یا لوړ';
  @override
  String get injectionSideLeft => 'کیڼ';
  @override
  String get injectionSideRight => 'ښي';
  @override
  String get placementLeft => 'کیڼ اړخ';
  @override
  String get placementRight => 'ښي اړخ';
  @override
  String get placementLeftThigh => 'کیڼ ورون';
  @override
  String get placementRightThigh => 'ښي ورون';
  @override
  String get placementLeftArm => 'کیڼ مټ';
  @override
  String get placementRightArm => 'ښي مټ';
  @override
  String get placementLeftButtock => 'کیڼه کوناټی';
  @override
  String get placementRightButtock => 'ښۍ کوناټی';
  @override
  String get placementLeftAbdomen => 'د خېټې کیڼ اړخ';
  @override
  String get placementRightAbdomen => 'د خېټې ښي اړخ';
  @override
  String get applicationSites => 'د کارولو ځایونه';
  @override
  String get applicationSitesDescription =>
      'هغه ځایونه اداره کړئ چې په وار یې کاروئ';
  @override
  String get applicationSitesInstructions =>
      'هغه ځایونه اداره کړئ چې په وار یې کاروئ. ځایونه ستاسو د دوزونو د تاریخچې پر بنسټ وړاندیز کېږي. د بیا ترتیبولو لپاره اوږد ټک ورکړئ.';
  @override
  String get addApplicationSite => 'ځای ورزیات کړئ';
  @override
  String get customSiteLabel => 'د دودیز ځای نوم';
  @override
  String get noApplicationSitesYet => 'تر اوسه هېڅ ځای نشته';
  @override
  String get addSiteToGetStarted => 'د پیل لپاره لاندې یو ځای ورزیات کړئ.';
  @override
  String get placementSuggestionPerScheduleTitle =>
      'د هر مهالویش لپاره وړاندیز';
  @override
  String get placementSuggestionPerScheduleDescription =>
      'د راتلونکي ځای وړاندیز یوازې د دې مهالویش پر تاریخچه ولاړ کړئ.';
  @override
  String get requiredField => 'اړین ډګر';
  @override
  String get mustBePositiveNumber => 'باید مثبت عدد وي';
  @override
  String get mustBeBetween1And28 => 'باید د 1 او 28 ترمنځ وي';
  @override
  String mustBeAtMost({required Object max}) => 'باید تر ټولو ډېر ${max} وي';
  @override
  String get invalidTotalAmount => 'ټوله اندازه ناسمه ده';
  @override
  String get cannotExceedTotalCapacity => 'له ټول ظرفیت څخه نه شي زیاتېدای';
  @override
  String get calculatorTickValue => 'د 1 کرښې ارزښت';
  @override
  String get calculatorTicks => 'کرښې';
  @override
  String get calculatorMolarMass => 'مولي کتله';
  @override
  String get calculatorEnterEstradiol => 'ستاسو د استرادیول کچه';
  @override
  String get calculatorEnterTestosterone => 'ستاسو د ټسټوسټېرون کچه';
  @override
  String get levelCalculator => 'د کچو محاسبه کوونکی';
  @override
  String get doseConcentration => 'غلظت';
  @override
  String get decimalSeparator => 'د لسیزې بېلوونکی';
  @override
  String get decimalPoint => 'ټکی (0.5)';
  @override
  String get decimalComma => 'کامه (0,5)';
  @override
  String get levelsWidgetTitle => 'د استرادیول کچې';
  @override
  String get levelsWidgetDescription =>
      'د اوس شاوخوا ستاسو د استرادیول اټکلي کچه ښیي';
  @override
  String get levelsWidgetPreviewSample => 'اوس 182 pg/mL';
  @override
  String get chartFutureIntake => '(راتلونکی دوز)';
  @override
  String get bloodTestSimulated => 'شبیه‌سازي شوی';
  @override
  String get bloodTestMissingIntakes =>
      'د کالیبریشن لپاره نه کارېږي: مخکیني دوزونه ثبت شوي نه دي';
  @override
  String get bloodTestNotExact =>
      'د کالیبریشن لپاره نه کارېږي: کچه دقیقه نه ده';
  @override
  String get simulateFutureIntake => 'راتلونکی دوز سمول کړئ';
  @override
  String get simulateRecurringIntakes => 'په تکراري ډول سمول کړئ';
  @override
  String daysAgoCount({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ps'))(
        count,
        one: '${count} ورځ مخکې',
        other: '${count} ورځې مخکې',
      );
  @override
  String inDaysCount({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ps'))(
        count,
        one: 'په ${count} ورځ کې',
        other: 'په ${count} ورځو کې',
      );
  @override
  String scheduleFrequencyEveryNDays({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ps'))(
        count,
        one: 'هره ورځ',
        other: 'په هرو ${count} ورځو کې',
      );
  @override
  String scheduleFrequencyOnDayEveryNMonths(
          {required num count, required Object day}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ps'))(
        count,
        one: 'په ${day} مه ورځ، هره میاشت',
        other: 'په ${day} مه ورځ، په هرو ${count} میاشتو کې',
      );
  @override
  String schedulesCreated({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ps'))(
        count,
        one: '${count} جوړ شوی',
        other: '${count} جوړ شوي',
      );
  @override
  String onHrtForDays({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ps'))(
        count,
        one: '1 ورځ کېږي چې په هورموني درملنه یاست',
        other: '${count} ورځې کېږي چې په هورموني درملنه یاست',
      );
  @override
  String onHrtForWeeks({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ps'))(
        count,
        one: '1 اونۍ کېږي چې په هورموني درملنه یاست',
        other: '${count} اونۍ کېږي چې په هورموني درملنه یاست',
      );
  @override
  String onHrtForMonths({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ps'))(
        count,
        one: '1 میاشت کېږي چې په هورموني درملنه یاست',
        other: '${count} میاشتې کېږي چې په هورموني درملنه یاست',
      );
  @override
  String onHrtForYears({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ps'))(
        count,
        one: '1 کال کېږي چې په هورموني درملنه یاست',
        other: '${count} کاله کېږي چې په هورموني درملنه یاست',
      );
  @override
  String intakesLoggedCount({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ps'))(
        count,
        one: '1 دوز ثبت شوی',
        other: '${count} دوزونه ثبت شوي',
      );
  @override
  String remaining({required num count, required Object unit}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ps'))(
        count,
        one: '${count} ${unit} پاتې دی',
        other: '${count} ${unit} پاتې دي',
      );
  @override
  String syringeRemaining({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ps'))(
        count,
        one: '1 سرنج پاتې دی',
        other: '${count} سرنجونه پاتې دي',
      );
  @override
  String wipeRemaining({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ps'))(
        count,
        one: '1 پاکوونکی دسمال پاتې دی',
        other: '${count} پاکوونکي دسمالونه پاتې دي',
      );
  @override
  String needleRemaining({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ps'))(
        count,
        one: '1 ستنه پاتې ده',
        other: '${count} ستنې پاتې دي',
      );
  @override
  String glovesRemaining({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ps'))(
        count,
        one: '1 دستکش پاتې دی',
        other: '${count} دستکشې پاتې دي',
      );
  @override
  String bandageRemaining({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ps'))(
        count,
        one: '1 پلستر پاتې دی',
        other: '${count} پلسترونه پاتې دي',
      );
  @override
  String administrationRouteUnitPill({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ps'))(
        count,
        one: 'ګولۍ',
        other: 'ګولۍ',
      );
  @override
  String administrationRouteUnitPatch({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ps'))(
        count,
        one: 'پټۍ',
        other: 'پټۍ',
      );
  @override
  String administrationRouteUnitPump({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ps'))(
        count,
        one: 'پمپ',
        other: 'پمپونه',
      );
  @override
  String administrationRouteUnitSachet({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ps'))(
        count,
        one: 'کڅوړه',
        other: 'کڅوړې',
      );
  @override
  String administrationRouteUnitGram({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ps'))(
        count,
        one: 'ګرام',
        other: 'ګرامه',
      );
  @override
  String administrationRouteUnitImplant({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ps'))(
        count,
        one: 'اېمپلانټ',
        other: 'اېمپلانټونه',
      );
  @override
  String administrationRouteUnitSuppository({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ps'))(
        count,
        one: 'شیاف',
        other: 'شیافونه',
      );
  @override
  String administrationRouteUnitSpray({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ps'))(
        count,
        one: 'سپرې',
        other: 'سپرې',
      );
}

/// The flat map containing all translations for locale <ps>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsPs {
  dynamic _flatMapFunction(String path) {
    return switch (path) {
      'nav_intakes' => 'دوزونه',
      'nav_levels' => 'کچې',
      'nav_supplies' => 'توکي',
      'takeAnIntake' => 'یو دوز ثبت کړئ',
      'addAnItem' => 'یو توکی ورزیات کړئ',
      'empty_home' => 'په امستنو کې د یو مهالویش په ورزیاتولو پیل وکړئ',
      'allDone' => 'ټول بشپړ شول!',
      'noIntakesDue' => 'نن هېڅ دوز نشته',
      'upcoming' => 'راتلونکي',
      'asNeeded' => 'د اړتیا پر مهال',
      'taken' => 'اخیستل شوی',
      'yesterday' => 'پرون',
      'tomorrow' => 'سبا',
      'lastTaken' => 'وروستی اخیستل',
      'neverTakenYet' => 'تر اوسه نه دی اخیستل شوی',
      'scheduleFrequencyDaily' => 'ورځنی',
      'scheduleFrequencyDailyDescription' => 'هره ورځ، په ټاکلو وختونو کې',
      'scheduleFrequencyInterval' => 'واټن',
      'scheduleFrequencyIntervalDescription' => 'په هرو څو ورځو کې',
      'scheduleFrequencyWeekly' => 'اونیز',
      'scheduleFrequencyWeeklyDescription' => 'د اونۍ ځینې ورځې',
      'scheduleFrequencyMonthly' => 'میاشتنی',
      'scheduleFrequencyMonthlyDescription' => 'د هرې میاشتې په همدغه ورځ',
      'scheduleFrequencyAsNeeded' => 'د اړتیا پر مهال',
      'scheduleFrequencyAsNeededDescription' => 'ثابت مهالویش نشته',
      'newUpdateAvailable' => 'نوې اوسمهالونه شتون لري!',
      'goToSettings' => 'امستنو ته ورشئ',
      'settingsTitle' => 'امستنې',
      'notifications' => 'خبرتیاوې',
      'schedulesAndNotifications' => 'مهالویشونه او خبرتیاوې',
      'general' => 'عمومي',
      'schedules' => 'مهالویشونه',
      'noSchedules' => 'هېڅ مهالویش نشته',
      'language' => 'ژبه',
      'languageFollowDevice' => 'د وسیلې ژبه تعقیب کړئ',
      'enableNotifications' => 'خبرتیاوې فعالې کړئ',
      'enableNotificationsDescription' => 'یادونې ولېږئ',
      'anchorToLastIntake' => 'د وروستي دوز پر بنسټ بیا محاسبه کړئ',
      'anchorToLastIntakeDescription' =>
        'راتلونکی دوز ستاسو د وروستي اخیستلو څخه یو بشپړ واټن وروسته ټاکي',
      'notificationsDisabledTitle' => 'خبرتیاوې غیر فعالې دي',
      'clickToOpenSettings' => 'د امستنو د پرانیستلو لپاره کلیک وکړئ',
      'exactRemindersDisabled' => 'د یادونو دقیق وختونه غیر فعال دي',
      'remindersDelayed' =>
        'کېدای شي یادونې لږ وځنډېږي. د امستنو د پرانیستلو لپاره ټک ورکړئ.',
      'medicalSettings' => 'طبي امستنې',
      'theme' => 'بڼه',
      'themeCustomizeColors' => 'د اپلیکېشن رنګونه دودیز کړئ',
      'customThemeEnabled' => 'دودیزه بڼه',
      'themeGenerate' => 'جوړول',
      'themeVariant' => 'ډول',
      'themeContrast' => 'توپیر',
      'themeContrastStandard' => 'معیاري',
      'themeContrastMedium' => 'منځنی',
      'themeContrastHigh' => 'لوړ',
      'autoUpdate' => 'خپلکاره اوسمهالول',
      'autoUpdateDescription' =>
        'د اپلیکېشن د پرانیستلو پر مهال په خپلکار ډول نوې اوسمهالونې وګورئ',
      'checkForUpdates' => 'اوسمهالونې وګورئ',
      'checkForUpdatesDescription' =>
        'وروستۍ نسخه په لاسي ډول وګورئ\nدا به تاسو له انټرنېټ سره ونښلوي\n(هېڅ معلومات نه لېږل کېږي)',
      'appVersion' => ({required Object version}) => 'Mona نسخه ${version}',
      'getInvolved' => 'ونډه واخلئ',
      'reportBug' => 'د ستونزې راپور ورکړئ',
      'reportBugDescription' => 'په GitHub کې یوه ستونزه پرانیزئ',
      'translateApp' => 'اپلیکېشن وژباړئ',
      'translateAppDescription' =>
        'په Weblate کې د Mona په ژباړه کې مرسته وکړئ',
      'missingTranslation' => 'ایا کومه ژباړه نشته؟',
      'donate' => 'بسپنه ورکړئ',
      'donateDescription' => 'په Ko-fi کې د Mona ملاتړ وکړئ',
      'backupSaved' => 'شاتړ خوندي شو',
      'exportFailed' => ({required Object error}) =>
          'صادرول ناکام شول: ${error}',
      'importDataTitle' => 'معلومات واردول',
      'importDataSubtitle' => 'د JSON له شاتړ څخه معلومات بېرته راوګرځوئ',
      'importDataOverwriteWarning' =>
        'دا به ستاسو ټول اوسني معلومات په شاتړ بدل کړي. دا کړنه نه شي بېرته کېدای. غواړئ دوام ورکړئ؟',
      'importConfirm' => 'واردول',
      'importSuccessfulTitle' => 'واردول بریالي شول',
      'importRestartRequired' =>
        'د بېرته راګرځول شویو معلوماتو د پلي کولو لپاره مهرباني وکړئ اپلیکېشن بیا پیل کړئ.',
      'closeApp' => 'اپلیکېشن بند کړئ',
      'importFailed' => ({required Object error}) =>
          'واردول ناکام شول: ${error}',
      'updates' => 'اوسمهالونې',
      'dataManagement' => 'د معلوماتو مدیریت',
      'exportDataTitle' => 'معلومات صادرول',
      'exportDataSubtitle' => 'خپل معلومات په یوه JSON فایل کې خوندي کړئ',
      'units' => 'واحدونه',
      'updateNoCompatibleApk' =>
        'ستاسو د وسیلې لپاره هېڅ مناسبه اوسمهالونه ونه موندل شوه.',
      'updateAppUpToDate' => 'ستاسو اپلیکېشن تازه دی!',
      'updateCheckNetworkError' => 'اوس مهال اوسمهالونې نه شي کتل کېدای.',
      'updateDialogTitle' => 'اوسمهالونه شتون لري',
      'updateDialogBody' => (
              {required Object latest, required Object current}) =>
          'نسخه ${latest} شتون لري! (اوسنۍ: ${current})\n\nستاسو له وسیلې سره مناسبه اوسمهالونه د نصبولو لپاره چمتو ده.',
      'updateDownloadAndInstall' => 'ښکته کول او نصبول',
      'updateInstallPermissionRequired' =>
        'د اوسمهالونو د نصبولو لپاره اجازه اړینه ده.',
      'updateDownloadingTitle' => 'اوسمهالونه ښکته کېږي...',
      'updateFailedOpenInstaller' => ({required Object message}) =>
          'د نصبونکي پرانیستل ناکام شول: ${message}',
      'updateDownloadFailed' =>
        'ښکته کول ناکام شول. مهرباني وکړئ خپله اړیکه وګورئ.',
      'secretSettings' => 'پټې امستنې',
      'slimeMode' => 'د سلایم حالت',
      'notificationMedicationReminderTitle' => (
              {required Object scheduleName}) =>
          'د ${scheduleName} د اخیستلو وخت دی',
      'notificationMedicationReminderBodyDate' => ({required Object date}) =>
          'د ${date} لپاره ټاکل شوی',
      'notificationMedicationReminderBodyTime' => ({required Object time}) =>
          'د ${time} بجو لپاره ټاکل شوی',
      'notificationMedicationReminderBodyWeekday' =>
        ({required Object weekday}) => 'د ${weekday} لپاره ټاکل شوی',
      'addSchedule' => 'یو مهالویش ورزیات کړئ',
      'addScheduleToGetStarted' => 'د پیل لپاره یو مهالویش ورزیات کړئ.',
      'newSchedule' => 'نوی مهالویش',
      'every' => 'هر',
      'days' => 'ورځې',
      'dayOfMonth' => 'د میاشتې ورځ',
      'months' => 'میاشتې',
      'startDate' => 'د پیل نېټه',
      'pickATime' => 'یو وخت وټاکئ',
      'addIntakeTime' => 'یو وخت ورزیات کړئ',
      'editScheduleInfo' => 'د مهالویش معلومات سم کړئ',
      'scheduling' => 'مهالویش جوړول',
      'editSchedule' => 'مهالویش سم کړئ',
      'deleteSchedule' => ({required Object name}) => '${name} ړنګ شي؟',
      'addNotification' => 'یوه خبرتیا ورزیاته کړئ',
      'empty_intakes' => 'اخیستل شوي دوزونه به دلته ښکاره شي',
      'LevelsCalibration' => 'کالیبریشن',
      'LevelsCalibrationDescription' =>
        'سمولېټر د وینې د ازموینو پر بنسټ کالیبره کړئ',
      'HrtCounter' => 'په هورموني درملنه کې تېر شوی وخت',
      'HrtCounterDescription' =>
        'وښایئ چې څومره وخت په هورموني درملنه یاست او ستاسو ټول دوزونه',
      'hrtStartDate' => 'د هورموني درملنې د پیل نېټه',
      'hrtStartDateDefault' => 'ستاسو د لومړي دوز نېټه',
      'hrtWidgetPlaceholder' => 'د خپل لومړي دوز د ثبتولو لپاره Mona پرانیزئ',
      'hrtWidgetPreviewSample' => '8 میاشتې کېږي چې په هورموني درملنه یاست',
      'hrtWidgetPreviewIntakeSample' => '16 دوزونه ثبت شوي',
      'startOfDay' => 'د ورځې پیل',
      'startOfDayDescription' => ({required Object time}) =>
          'له ${time} مخکې وخت د تېرې ورځې په حساب کېږي',
      'chooseSchedule' => 'یو مهالویش وټاکئ',
      'addSchedulesFirst' => 'لومړی مهالویشونه ورزیات کړئ.',
      'editIntake' => 'دوز سم کړئ',
      'date' => 'نېټه',
      'amount' => 'اندازه',
      'takenAmount' => 'اخیستل شوې اندازه',
      'wastedAmount' => 'ضایع شوې اندازه',
      'addWastedAmount' => 'ضایع شوې اندازه ورزیاته کړئ',
      'none' => 'هېڅ',
      'clear' => 'پاکول',
      'supplyItem' => 'توکی',
      'chooseItem' => 'یو توکی وټاکئ',
      'noItemsToAdd' => 'هېڅ توکی نشته',
      'injectionSide' => 'د پیچکارۍ اړخ',
      'deleteIntake' => 'دا دوز ړنګ شي؟',
      'takeMedication' => ({required Object scheduleName}) =>
          '${scheduleName} واخلئ',
      'takeIntake' => 'دوز ثبت کړئ',
      'intakeRecorded' => 'دوز ثبت شو',
      'deadSpace' => 'مړه فضا',
      'addDeadSpace' => 'مړه فضا ورزیاته کړئ',
      'suggested' => 'وړاندیز شوی',
      'deadSpaceStandard' => 'معیاري',
      'deadSpaceLowDeadSpaceSyringe' => 'د کمې مړې فضا سرنج',
      'deadSpaceLowDeadSpaceNeedle' => 'د کمې مړې فضا ستنه',
      'deadSpaceFixedNeedle' => 'د ثابتې ستنې سرنج',
      'deadSpaceCustom' => 'دودیز',
      'enterDeadSpace' => 'مړه فضا ولیکئ',
      'notes' => 'یادښتونه',
      'injectionType' => 'د پیچکارۍ ډول',
      'intramuscular' => 'په عضله کې',
      'subcutaneous' => 'تر پوستکي لاندې',
      'empty_levels' =>
        'د پیل لپاره د وینې یوه ازموینه ورزیاته کړئ یا د استرادیول یوه پیچکاري ثبت کړئ',
      'bloodTestsTitle' => 'د وینې ازموینې',
      'estradiolLevelsTitle' => 'د استرادیول کچې',
      'week' => 'ا',
      'twoWeeks' => '2 ا',
      'threeMonths' => '3 م',
      'sixMonths' => '6 م',
      'month' => 'م',
      'year' => 'ک',
      'empty_blood_tests' =>
        'ترسره شوې د وینې ازموینې به دلته ښکاره شي. د ورزیاتولو په تڼۍ پیل وکړئ!',
      'addBloodTest' => 'د وینې ازموینه ورزیاته کړئ',
      'editBloodTest' => 'د وینې ازموینه سمه کړئ',
      'newBloodTest' => 'د وینې نوې ازموینه',
      'deleteBloodTest' => 'دا د وینې ازموینه ړنګه شي؟',
      'estradiolLevelLabel' => 'د استرادیول کچه',
      'testosteroneLevelLabel' => 'د ټسټوسټېرون کچه',
      'bloodTestDateLabel' => 'د ازموینې نېټه',
      'chartNowConcentration' => ({required Object value}) => 'اوس ${value}',
      'empty_supplies' => 'هېڅ توکي نشته. د پیل لپاره یو توکی ورزیات کړئ.',
      'newItem' => 'نوی توکی',
      'adminRoute' => 'د کارولو لاره',
      'totalAmount' => 'ټوله اندازه',
      'concentration' => 'غلظت',
      'dosePerUnitLabel' => ({required Object unit}) => 'دوز په هر ${unit} کې',
      'editItem' => 'توکی سم کړئ',
      'usedAmount' => 'کارول شوې اندازه',
      'deleteItem' => ({required Object name}) => '${name} ړنګ شي؟',
      'allItemsFilter' => 'ټول',
      'medicationItemsFilter' => 'درمل',
      'genericItems' => 'مصرفي توکي',
      'medicationItemType' => 'درمل',
      'genericItemType' => 'مصرفي توکی',
      'supplyType' => 'ډول',
      'syringe' => 'سرنجونه',
      'wipe' => 'پاکوونکي دسمالونه',
      'needle' => 'ستنې',
      'gloves' => 'دستکشې',
      'bandage' => 'پلسترونه',
      'syringeType' => 'د سرنج ډول',
      'needleType' => 'د ستنې ډول',
      'notSpecified' => 'نه دی ټاکل شوی',
      'syringeTypeStandard' => 'معیاري',
      'syringeTypeLowDeadSpace' => 'کمه مړه فضا',
      'syringeTypeFixedNeedle' => 'ثابته ستنه',
      'needleTypeStandard' => 'معیاري',
      'needleTypeLowDeadSpace' => 'کمه مړه فضا',
      'add' => 'ورزیاتول',
      'save' => 'خوندي کول',
      'cancel' => 'لغوه کول',
      'ok' => 'سمه ده',
      'next' => 'بل',
      'delete' => 'ړنګول',
      'deleteElement' => 'دا توکی ړنګ شي؟',
      'irreversibleAction' => 'دا کړنه نه شي بېرته کېدای.',
      'name' => 'نوم',
      'molecule' => 'مالیکول',
      'ester' => 'اېسټر',
      'estradiol' => 'استرادیول',
      'progesterone' => 'پروجېسټېرون',
      'testosterone' => 'ټسټوسټېرون',
      'nandrolone' => 'نانډرولون',
      'dihydrotestosterone' => 'ډای هایډرو ټسټوسټېرون',
      'spironolactone' => 'سپیرونولاکټون',
      'cyproteroneAcetate' => 'سایپروټېرون اسېټېټ',
      'leuprorelinAcetate' => 'لیوپرورېلین اسېټېټ',
      'bicalutamide' => 'بیکالوټامایډ',
      'decapeptyl' => 'ډیکاپېپټیل',
      'raloxifene' => 'رالوکسیفین',
      'tamoxifen' => 'ټاموکسیفین',
      'finasteride' => 'فیناسټېرایډ',
      'dutasteride' => 'ډوټاسټېرایډ',
      'minoxidil' => 'مینوکسیډیل',
      'pioglitazone' => 'پیوګلیټازون',
      'enanthate' => 'اینانټېټ',
      'valerate' => 'والېرېټ',
      'cypionate' => 'سایپیونېټ',
      'undecylate' => 'انډېسیلېټ',
      'benzoate' => 'بېنزوېټ',
      'cypionateSuspension' => 'د سایپیونېټ سسپېنشن',
      'medicationEstradiolEnanthate' => 'استرادیول اینانټېټ',
      'medicationEstradiolValerate' => 'استرادیول والېرېټ',
      'medicationEstradiolCypionate' => 'استرادیول سایپیونېټ',
      'medicationEstradiolUndecylate' => 'استرادیول انډېسیلېټ',
      'medicationEstradiolBenzoate' => 'استرادیول بېنزوېټ',
      'medicationEstradiolCypionateSuspension' =>
        'د استرادیول سایپیونېټ سسپېنشن',
      'medicationTestosteroneEnanthate' => 'ټسټوسټېرون اینانټېټ',
      'medicationTestosteroneValerate' => 'ټسټوسټېرون والېرېټ',
      'medicationTestosteroneCypionate' => 'ټسټوسټېرون سایپیونېټ',
      'medicationTestosteroneUndecylate' => 'ټسټوسټېرون انډېسیلېټ',
      'medicationTestosteroneBenzoate' => 'ټسټوسټېرون بېنزوېټ',
      'medicationTestosteroneCypionateSuspension' =>
        'د ټسټوسټېرون سایپیونېټ سسپېنشن',
      'injection' => 'پیچکاري',
      'oral' => 'د خولې له لارې',
      'sublingual' => 'تر ژبې لاندې',
      'patch' => 'پټۍ',
      'gel' => 'جېل',
      'implant' => 'اېمپلانټ',
      'suppository' => 'شیاف',
      'transdermalSpray' => 'د پوستکي سپرې',
      'transdermalDrops' => 'د پوستکي څاڅکي',
      'deliveryForm' => 'بڼه',
      'deliveryFormPump' => 'پمپ',
      'deliveryFormSachet' => 'کڅوړه',
      'deliveryFormGram' => 'ټیوب',
      'valueComparisonEqual' => 'مساوي له',
      'valueComparisonBelow' => 'مساوي یا ټیټ',
      'valueComparisonAbove' => 'مساوي یا لوړ',
      'injectionSideLeft' => 'کیڼ',
      'injectionSideRight' => 'ښي',
      'placementLeft' => 'کیڼ اړخ',
      'placementRight' => 'ښي اړخ',
      'placementLeftThigh' => 'کیڼ ورون',
      'placementRightThigh' => 'ښي ورون',
      'placementLeftArm' => 'کیڼ مټ',
      'placementRightArm' => 'ښي مټ',
      'placementLeftButtock' => 'کیڼه کوناټی',
      'placementRightButtock' => 'ښۍ کوناټی',
      'placementLeftAbdomen' => 'د خېټې کیڼ اړخ',
      'placementRightAbdomen' => 'د خېټې ښي اړخ',
      'applicationSites' => 'د کارولو ځایونه',
      'applicationSitesDescription' =>
        'هغه ځایونه اداره کړئ چې په وار یې کاروئ',
      'applicationSitesInstructions' =>
        'هغه ځایونه اداره کړئ چې په وار یې کاروئ. ځایونه ستاسو د دوزونو د تاریخچې پر بنسټ وړاندیز کېږي. د بیا ترتیبولو لپاره اوږد ټک ورکړئ.',
      'addApplicationSite' => 'ځای ورزیات کړئ',
      'customSiteLabel' => 'د دودیز ځای نوم',
      'noApplicationSitesYet' => 'تر اوسه هېڅ ځای نشته',
      'addSiteToGetStarted' => 'د پیل لپاره لاندې یو ځای ورزیات کړئ.',
      'placementSuggestionPerScheduleTitle' => 'د هر مهالویش لپاره وړاندیز',
      'placementSuggestionPerScheduleDescription' =>
        'د راتلونکي ځای وړاندیز یوازې د دې مهالویش پر تاریخچه ولاړ کړئ.',
      'requiredField' => 'اړین ډګر',
      'mustBePositiveNumber' => 'باید مثبت عدد وي',
      'mustBeBetween1And28' => 'باید د 1 او 28 ترمنځ وي',
      'mustBeAtMost' => ({required Object max}) => 'باید تر ټولو ډېر ${max} وي',
      'invalidTotalAmount' => 'ټوله اندازه ناسمه ده',
      'cannotExceedTotalCapacity' => 'له ټول ظرفیت څخه نه شي زیاتېدای',
      'calculatorTickValue' => 'د 1 کرښې ارزښت',
      'calculatorTicks' => 'کرښې',
      'calculatorMolarMass' => 'مولي کتله',
      'calculatorEnterEstradiol' => 'ستاسو د استرادیول کچه',
      'calculatorEnterTestosterone' => 'ستاسو د ټسټوسټېرون کچه',
      'levelCalculator' => 'د کچو محاسبه کوونکی',
      'doseConcentration' => 'غلظت',
      'decimalSeparator' => 'د لسیزې بېلوونکی',
      'decimalPoint' => 'ټکی (0.5)',
      'decimalComma' => 'کامه (0,5)',
      'levelsWidgetTitle' => 'د استرادیول کچې',
      'levelsWidgetDescription' =>
        'د اوس شاوخوا ستاسو د استرادیول اټکلي کچه ښیي',
      'levelsWidgetPreviewSample' => 'اوس 182 pg/mL',
      'chartFutureIntake' => '(راتلونکی دوز)',
      'bloodTestSimulated' => 'شبیه‌سازي شوی',
      'bloodTestMissingIntakes' =>
        'د کالیبریشن لپاره نه کارېږي: مخکیني دوزونه ثبت شوي نه دي',
      'bloodTestNotExact' => 'د کالیبریشن لپاره نه کارېږي: کچه دقیقه نه ده',
      'simulateFutureIntake' => 'راتلونکی دوز سمول کړئ',
      'simulateRecurringIntakes' => 'په تکراري ډول سمول کړئ',
      'daysAgoCount' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ps'))(
            count,
            one: '${count} ورځ مخکې',
            other: '${count} ورځې مخکې',
          ),
      'inDaysCount' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ps'))(
            count,
            one: 'په ${count} ورځ کې',
            other: 'په ${count} ورځو کې',
          ),
      'scheduleFrequencyEveryNDays' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ps'))(
            count,
            one: 'هره ورځ',
            other: 'په هرو ${count} ورځو کې',
          ),
      'scheduleFrequencyOnDayEveryNMonths' => (
              {required num count, required Object day}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ps'))(
            count,
            one: 'په ${day} مه ورځ، هره میاشت',
            other: 'په ${day} مه ورځ، په هرو ${count} میاشتو کې',
          ),
      'schedulesCreated' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ps'))(
            count,
            one: '${count} جوړ شوی',
            other: '${count} جوړ شوي',
          ),
      'onHrtForDays' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ps'))(
            count,
            one: '1 ورځ کېږي چې په هورموني درملنه یاست',
            other: '${count} ورځې کېږي چې په هورموني درملنه یاست',
          ),
      'onHrtForWeeks' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ps'))(
            count,
            one: '1 اونۍ کېږي چې په هورموني درملنه یاست',
            other: '${count} اونۍ کېږي چې په هورموني درملنه یاست',
          ),
      'onHrtForMonths' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ps'))(
            count,
            one: '1 میاشت کېږي چې په هورموني درملنه یاست',
            other: '${count} میاشتې کېږي چې په هورموني درملنه یاست',
          ),
      'onHrtForYears' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ps'))(
            count,
            one: '1 کال کېږي چې په هورموني درملنه یاست',
            other: '${count} کاله کېږي چې په هورموني درملنه یاست',
          ),
      'intakesLoggedCount' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ps'))(
            count,
            one: '1 دوز ثبت شوی',
            other: '${count} دوزونه ثبت شوي',
          ),
      'remaining' => ({required num count, required Object unit}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ps'))(
            count,
            one: '${count} ${unit} پاتې دی',
            other: '${count} ${unit} پاتې دي',
          ),
      'syringeRemaining' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ps'))(
            count,
            one: '1 سرنج پاتې دی',
            other: '${count} سرنجونه پاتې دي',
          ),
      'wipeRemaining' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ps'))(
            count,
            one: '1 پاکوونکی دسمال پاتې دی',
            other: '${count} پاکوونکي دسمالونه پاتې دي',
          ),
      'needleRemaining' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ps'))(
            count,
            one: '1 ستنه پاتې ده',
            other: '${count} ستنې پاتې دي',
          ),
      'glovesRemaining' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ps'))(
            count,
            one: '1 دستکش پاتې دی',
            other: '${count} دستکشې پاتې دي',
          ),
      'bandageRemaining' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ps'))(
            count,
            one: '1 پلستر پاتې دی',
            other: '${count} پلسترونه پاتې دي',
          ),
      'administrationRouteUnitPill' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ps'))(
            count,
            one: 'ګولۍ',
            other: 'ګولۍ',
          ),
      'administrationRouteUnitPatch' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ps'))(
            count,
            one: 'پټۍ',
            other: 'پټۍ',
          ),
      'administrationRouteUnitPump' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ps'))(
            count,
            one: 'پمپ',
            other: 'پمپونه',
          ),
      'administrationRouteUnitSachet' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ps'))(
            count,
            one: 'کڅوړه',
            other: 'کڅوړې',
          ),
      'administrationRouteUnitGram' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ps'))(
            count,
            one: 'ګرام',
            other: 'ګرامه',
          ),
      'administrationRouteUnitImplant' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ps'))(
            count,
            one: 'اېمپلانټ',
            other: 'اېمپلانټونه',
          ),
      'administrationRouteUnitSuppository' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ps'))(
            count,
            one: 'شیاف',
            other: 'شیافونه',
          ),
      'administrationRouteUnitSpray' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ps'))(
            count,
            one: 'سپرې',
            other: 'سپرې',
          ),
      _ => null,
    };
  }
}
