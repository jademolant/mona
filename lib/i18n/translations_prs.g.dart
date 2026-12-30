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
class TranslationsPrs extends Translations
    with BaseTranslations<AppLocale, Translations> {
  /// You can call this constructor and build your own translation instance of this locale.
  /// Constructing via the enum [AppLocale.build] is preferred.
  TranslationsPrs(
      {Map<String, Node>? overrides,
      PluralResolver? cardinalResolver,
      PluralResolver? ordinalResolver,
      TranslationMetadata<AppLocale, Translations>? meta})
      : assert(overrides == null,
            'Set "translation_overrides: true" in order to enable this feature.'),
        $meta = meta ??
            TranslationMetadata(
              locale: AppLocale.prs,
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

  /// Metadata for the translations of <prs>.
  @override
  final TranslationMetadata<AppLocale, Translations> $meta;

  /// Access flat map
  @override
  dynamic operator [](String key) =>
      $meta.getTranslation(key) ?? super.$meta.getTranslation(key);

  late final TranslationsPrs _root = this; // ignore: unused_field

  @override
  TranslationsPrs $copyWith(
          {TranslationMetadata<AppLocale, Translations>? meta}) =>
      TranslationsPrs(meta: meta ?? this.$meta);

  // Translations
  @override
  String get appTitle => 'مونا';
  @override
  String get nav_home => 'مونا';
  @override
  String get nav_intakes => 'نوبت‌های مصرف';
  @override
  String get nav_levels => 'سطح هورمون‌ها';
  @override
  String get nav_supplies => 'موجودی دواها';
  @override
  String get takeAnIntake => 'ثبت نوبت مصرف';
  @override
  String get addAnItem => 'یک مورد اضافه کنید';
  @override
  String get empty_home => 'با افزودن یک زمان‌بندی در بخش تنظیمات شروع کنید';
  @override
  String get allDone => 'تمام شد!';
  @override
  String get noIntakesDue => 'امروز نیاز به مصرف نیست';
  @override
  String get upcoming => 'موارد پیش رو';
  @override
  String get asNeeded => 'در صورت نیاز';
  @override
  String get taken => 'مصرف‌شده';
  @override
  String get yesterday => 'دیروز';
  @override
  String get tomorrow => 'فردا';
  @override
  String get lastTaken => 'آخرین نوبت مصرف';
  @override
  String get neverTakenYet => 'هنوز مصرف نشده';
  @override
  String get scheduleFrequencyDaily => 'روزانه';
  @override
  String get scheduleFrequencyDailyDescription => 'هر روز، در زمان‌های مشخص';
  @override
  String get scheduleFrequencyInterval => 'فاصله مصرف';
  @override
  String get scheduleFrequencyIntervalDescription => 'هر چند روز یک‌بار';
  @override
  String get scheduleFrequencyWeekly => 'هفتگی';
  @override
  String get scheduleFrequencyWeeklyDescription => 'روزهای خاصی از هفته';
  @override
  String get scheduleFrequencyMonthly => 'ماهانه';
  @override
  String get scheduleFrequencyMonthlyDescription => 'همان روز در هر ماه';
  @override
  String get scheduleFrequencyAsNeeded => 'درصورت نیاز';
  @override
  String get scheduleFrequencyAsNeededDescription => 'بدون زمان‌بندی ثابت';
  @override
  String get newUpdateAvailable => 'به‌روزرسانی جدید در دسترس است!';
  @override
  String get goToSettings => 'به تنظیمات بروید';
  @override
  String get settingsTitle => 'تنظیمات';
  @override
  String get notifications => 'اعلان‌ها';
  @override
  String get schedulesAndNotifications => 'زمان‌بندی و اعلان‌ها';
  @override
  String get general => 'عمومی';
  @override
  String get schedules => 'زمان‌بندی مصرف دواها';
  @override
  String get noSchedules => 'بدون زمان‌بندی';
  @override
  String get language => 'زبان برنامه';
  @override
  String get languageFollowDevice => 'مطابق با زبان دستگاه';
  @override
  String get enableNotifications => 'فعال کردن اعلان‌ها';
  @override
  String get enableNotificationsDescription => 'ارسال یادآوری‌ها';
  @override
  String get anchorToLastIntake => 'محاسبه مجدد بر اساس آخرین میزان دریافتی';
  @override
  String get anchorToLastIntakeDescription =>
      'نوبت بعدی مصرف، دقیقاً به اندازه یک بازه زمانی پس از آخرین باری که دوا را مصرف کردید، تعیین می‌شود.';
  @override
  String get notificationsDisabledTitle => 'اعلان‌ها غیرفعال هستند';
  @override
  String get clickToOpenSettings => 'برای باز کردن تنظیمات ضربه بزنید';
  @override
  String get exactRemindersDisabled => 'زمان‌های دقیق یادآوری غیرفعال شده‌اند';
  @override
  String get remindersDelayed =>
      'ممکن است یادآوری‌ها با کمی تأخیر همراه باشند. برای باز کردن تنظیمات، ضربه بزنید.';
  @override
  String get medicalSettings => 'تنظیمات دوایی';
  @override
  String get theme => 'تم';
  @override
  String get themeCustomizeColors => 'شخصی‌سازی رنگ‌های برنامه';
  @override
  String get customThemeEnabled => 'تم شخصی';
  @override
  String get themeGenerate => 'تولید کردن';
  @override
  String get themeVariant => 'نوع تم';
  @override
  String get themeContrast => 'کنتراست';
  @override
  String get themeContrastStandard => 'استاندارد';
  @override
  String get themeContrastMedium => 'متوسط';
  @override
  String get themeContrastHigh => 'بالا';
  @override
  String get autoUpdate => 'به‌روزرسانی خودکار';
  @override
  String get autoUpdateDescription =>
      'بررسی خودکار به‌روزرسانی‌های جدید هنگام اجرای برنامه';
  @override
  String get checkForUpdates => 'بررسی به‌روزرسانی';
  @override
  String get checkForUpdatesDescription =>
      'بررسی دستی برای یافتن آخرین نسخه، این کار شما را به اینترنت متصل می‌کند. (هیچ‌گونه داده‌ای ارسال نخواهد شد)';
  @override
  String appVersion({required Object version}) => 'نسخه مونا ${version}';
  @override
  String get getInvolved => 'مشارکت کنید';
  @override
  String get reportBug => 'گزارش اشکال';
  @override
  String get reportBugDescription => 'در گیت‌هاب یک issue باز کنید';
  @override
  String get translateApp => 'برنامه را ترجمه کنید';
  @override
  String get translateAppDescription => 'به ترجمه مونا در Weblate کمک کنید';
  @override
  String get missingTranslation => 'آیا ترجمه‌ای جا افتاده است؟';
  @override
  String get donate => 'اهدا کردن';
  @override
  String get donateDescription => 'از مونا در Ko-fi حمایت کنید';
  @override
  String get backupSaved => 'نسخهٔ پشتیبان ذخیره شد';
  @override
  String exportFailed({required Object error}) =>
      'خروجی گرفتن از داده‌ها انجام نشد: ${error}';
  @override
  String get importDataTitle => 'وارد کردن داده‌ها';
  @override
  String get importDataSubtitle =>
      'داده‌ها را از یک نسخهٔ پشتیبان JSON بازیابی کنید';
  @override
  String get importDataOverwriteWarning =>
      'این کار تمام داده‌های فعلی شما را با نسخهٔ پشتیبان جایگزین می‌کند. این عمل قابل بازگشت نیست. آیا می‌خواهید ادامه دهید؟';
  @override
  String get importConfirm => 'وارد کردن';
  @override
  String get importSuccessfulTitle => 'واردسازی با موفقیت انجام شد';
  @override
  String get importRestartRequired =>
      'لطفاً برای اعمال داده‌های بازیابی‌شده، برنامه را مجدداً راه‌اندازی کنید.';
  @override
  String get closeApp => 'بستن برنامه';
  @override
  String importFailed({required Object error}) =>
      'وارد کردن داده‌ها ناموفق بود: ${error}';
  @override
  String get updates => 'به‌روزرسانی‌ها';
  @override
  String get dataManagement => 'مدیریت داده‌ها';
  @override
  String get exportDataTitle => 'خروجی گرفتن از داده‌ها';
  @override
  String get exportDataSubtitle => 'داده‌های خود را در یک فایل JSON ذخیره کنید';
  @override
  String get units => 'واحدهای اندازه‌گیری';
  @override
  String get updateNoCompatibleApk =>
      'هیچ به‌روزرسانی سازگاری، برای دستگاه شما یافت نشد.';
  @override
  String get updateAppUpToDate => 'برنامه شما به‌روز است!';
  @override
  String get updateCheckNetworkError =>
      'در حال حاضر نمی توان به‌روزرسانی‌ها را بررسی کرد.';
  @override
  String get updateDialogTitle => 'به‌روزرسانی موجود است';
  @override
  String updateDialogBody({required Object latest, required Object current}) =>
      'نسخه ${latest} در دسترس است! (نسخه فعلی: ${current})\nیک به‌روزرسانی سازگار با دستگاه شما آماده نصب است.';
  @override
  String get updateDownloadAndInstall => 'دانلود و نصب';
  @override
  String get updateInstallPermissionRequired =>
      'برای نصب به‌روزرسانی‌ها، دادن اجازه لازم است.';
  @override
  String get updateDownloadingTitle => 'در حال دانلود به‌روزرسانی...';
  @override
  String updateFailedOpenInstaller({required Object message}) =>
      'اجرای نصب‌کننده ناموفق بود: ${message}';
  @override
  String get updateDownloadFailed =>
      'دانلود ناموفق بود. لطفاً اتصال خود را بررسی کنید.';
  @override
  String get secretSettings => 'تنظیمات مخفی';
  @override
  String get slimeMode => 'حالت حرکت نرم نمودار';
  @override
  String notificationMedicationReminderTitle({required Object scheduleName}) =>
      'زمان مصرف ${scheduleName}';
  @override
  String notificationMedicationReminderBodyDate({required Object date}) =>
      'زمان‌بندی‌شده برای ${date}';
  @override
  String notificationMedicationReminderBodyTime({required Object time}) =>
      'زمان‌بندی‌شده برای ${time}';
  @override
  String notificationMedicationReminderBodyWeekday({required Object weekday}) =>
      'زمان‌بندی‌شده برای ${weekday}';
  @override
  String get addSchedule => 'یک برنامه مصرف اضافه کنید';
  @override
  String get addScheduleToGetStarted => 'برای شروع، یک زمان‌بندی اضافه کنید.';
  @override
  String get newSchedule => 'زمان‌بندی جدید';
  @override
  String get every => 'هر';
  @override
  String get days => 'روز';
  @override
  String get dayOfMonth => 'روزِ ماه';
  @override
  String get months => 'ماه';
  @override
  String get startDate => 'تاریخ شروع';
  @override
  String get pickATime => 'انتخاب ساعت';
  @override
  String get addIntakeTime => 'افزودن زمان';
  @override
  String get editScheduleInfo => 'ویرایش اطلاعات زمان‌بندی';
  @override
  String get scheduling => 'زمان‌بندی';
  @override
  String get editSchedule => 'ویرایش زمان‌بندی';
  @override
  String deleteSchedule({required Object name}) => 'آیا ${name} حذف شود؟';
  @override
  String get addNotification => 'افزودن اعلان';
  @override
  String get empty_intakes => 'موارد مصرف‌شده در اینجا نمایش داده خواهند شد';
  @override
  String get LevelsCalibration => 'کالیبراسیون';
  @override
  String get LevelsCalibrationDescription =>
      'کالیبره‌کردن شبیه‌ساز بر پایهٔ آزمایش‌های خون';
  @override
  String get HrtCounter => 'مدت‌زمان سپری‌شده از آغاز هورمون‌درمانی';
  @override
  String get HrtCounterDescription =>
      'زمان سپری‌شده از آغاز هورمون‌درمانی و مجموع مقدار دواهای مصرف‌شده را نشان می‌دهد.';
  @override
  String get hrtStartDate => 'تاریخ آغاز هورمون‌درمانی';
  @override
  String get hrtStartDateDefault => 'تاریخ نخستین نوبت مصرف شما';
  @override
  String get hrtWidgetPlaceholder =>
      'برای ثبت اولین نوبت مصرف، مونا را باز کنید';
  @override
  String get hrtWidgetPreviewSample => '۸ ماه هورمون درمانی';
  @override
  String get hrtWidgetPreviewIntakeSample => '۱۶ مورد ثبت شده';
  @override
  String get startOfDay => 'روز جدید از چه ساعتی شروع می‌شود؟';
  @override
  String startOfDayDescription({required Object time}) =>
      'زمان‌های پیش از ${time} به روز قبل تعلق دارند.';
  @override
  String get chooseSchedule => 'یک زمان‌بندی انتخاب کنید';
  @override
  String get addSchedulesFirst =>
      'ابتدا زمان‌بندی ها را از داخل تنظیمات بیافزایید';
  @override
  String get editIntake => 'ویرایش نوبت مصرف';
  @override
  String get date => 'تاریخ';
  @override
  String get amount => 'مقدار';
  @override
  String get takenAmount => 'مقدار مصرف‌شده';
  @override
  String get wastedAmount => 'حجم هدر رفته';
  @override
  String get addWastedAmount => 'افزودن حجم هدر رفته';
  @override
  String get none => 'هیچ‌کدام';
  @override
  String get clear => 'پاک‌کردن';
  @override
  String get supplyItem => 'مورد موجودی';
  @override
  String get chooseItem => 'یک مورد را انتخاب کنید';
  @override
  String get noItemsToAdd => 'هیچ موردی موجود نیست';
  @override
  String get injectionSide => 'محل تزریق';
  @override
  String get deleteIntake => 'این ورودی حذف شود؟';
  @override
  String takeMedication({required Object scheduleName}) =>
      'ثبت مصرف ${scheduleName}';
  @override
  String get takeIntake => 'ثبت نوبت مصرف';
  @override
  String get intakeRecorded => 'مصرف دوا ثبت شد';
  @override
  String get deadSpace => 'حجم فضای مرده';
  @override
  String get addDeadSpace => 'افزودن حجم فضای مرده';
  @override
  String get suggested => 'پیشنهادی';
  @override
  String get deadSpaceStandard => 'استاندارد';
  @override
  String get deadSpaceLowDeadSpaceSyringe => 'سرنگ با فضای مردهٔ کم';
  @override
  String get deadSpaceLowDeadSpaceNeedle => 'سوزن با فضای مردهٔ کم';
  @override
  String get deadSpaceFixedNeedle => 'سرنگ با سوزن ثابت';
  @override
  String get deadSpaceCustom => 'سفارشی';
  @override
  String get enterDeadSpace => 'حجم فضای مرده را وارد کنید';
  @override
  String get notes => 'یادداشت‌‌ها';
  @override
  String get injectionType => 'نوع تزریق';
  @override
  String get intramuscular => 'ماهیچه‌ای';
  @override
  String get subcutaneous => 'زیرپوستی';
  @override
  String get empty_levels =>
      'یک آزمایش خون اضافه کنید یا تزریق استرادیول ثبت کنید تا شروع به کار کنید';
  @override
  String get bloodTestsTitle => 'آزمایش‌های خون شما';
  @override
  String get estradiolLevelsTitle => 'سطوح استرادیول';
  @override
  String get week => 'هفته';
  @override
  String get twoWeeks => 'دو هفته';
  @override
  String get threeMonths => 'سه ماه';
  @override
  String get sixMonths => 'شش ماه';
  @override
  String get month => 'ماه';
  @override
  String get year => 'سال';
  @override
  String get empty_blood_tests =>
      'آزمایش های خون در اینجا ظاهر خواهند شد. با استفاده از گزینه (افزودن) شروع کنید!';
  @override
  String get addBloodTest => 'افزودن آزمایش خون';
  @override
  String get editBloodTest => 'ویرایش کردن آزمایش خون';
  @override
  String get newBloodTest => 'آزمایش خون جدید';
  @override
  String get deleteBloodTest => 'آیا این آزمایش خون حذف شود؟';
  @override
  String get estradiolLevelLabel => 'سطح استرادیول';
  @override
  String get testosteroneLevelLabel => 'سطح تستوسترون';
  @override
  String get bloodTestDateLabel => 'تاریخ آزمایش خون';
  @override
  String chartNowConcentration({required Object value}) => 'اکنون ${value}';
  @override
  String get empty_supplies =>
      'هیچ دوا یا وسیله‌ای ثبت نشده است. برای شروع، یک مورد را اضافه کنید.';
  @override
  String get newItem => 'مورد جدید';
  @override
  String get adminRoute => 'روش تجویز';
  @override
  String get totalAmount => 'کل مانده';
  @override
  String get concentration => 'غلظت';
  @override
  String dosePerUnitLabel({required Object unit}) =>
      'مقدار دوا به‌ازای هر ${unit}';
  @override
  String get editItem => 'ویرایش مورد';
  @override
  String get usedAmount => 'مقدار استفاده‌شده';
  @override
  String deleteItem({required Object name}) => 'آیا ${name} حذف شود؟';
  @override
  String get allItemsFilter => 'همه';
  @override
  String get medicationItemsFilter => 'دوا';
  @override
  String get genericItems => 'وسایل مصرفی';
  @override
  String get medicationItemType => 'دوا';
  @override
  String get genericItemType => 'مورد مصرفی';
  @override
  String get supplyType => 'نوع';
  @override
  String get syringe => 'سرنگ';
  @override
  String get wipe => 'دستمال‌ مرطوب';
  @override
  String get needle => 'سوزن';
  @override
  String get gloves => 'دستکش';
  @override
  String get bandage => 'بانداژ';
  @override
  String get syringeType => 'نوع سرنگ';
  @override
  String get needleType => 'نوع سوزن';
  @override
  String get notSpecified => 'مشخص نشده';
  @override
  String get syringeTypeStandard => 'استاندارد';
  @override
  String get syringeTypeLowDeadSpace => 'فضای مردهٔ کم';
  @override
  String get syringeTypeFixedNeedle => 'سوزن ثابت';
  @override
  String get needleTypeStandard => 'استاندارد';
  @override
  String get needleTypeLowDeadSpace => 'فضای مردهٔ کم';
  @override
  String get add => 'اضافه کردن';
  @override
  String get save => 'ذخیره';
  @override
  String get cancel => 'لغو';
  @override
  String get ok => 'تأیید';
  @override
  String get next => 'بعدی';
  @override
  String get delete => 'حذف';
  @override
  String get deleteElement => 'آیا این مورد حذف شود؟';
  @override
  String get irreversibleAction => 'این عمل قابل بازگشت نیست.';
  @override
  String get name => 'نام';
  @override
  String get molecule => 'نام ژنریک دوا';
  @override
  String get ester => 'نوع استر';
  @override
  String get estradiol => 'استرادیول';
  @override
  String get progesterone => 'پروژسترون';
  @override
  String get testosterone => 'تستوسترون';
  @override
  String get nandrolone => 'ناندرولون';
  @override
  String get dihydrotestosterone => 'دی‌هیدروتستوسترون';
  @override
  String get spironolactone => 'اسپیرونولاکتون';
  @override
  String get cyproteroneAcetate => 'سیپروترون استات';
  @override
  String get leuprorelinAcetate => 'لوپرورلین استات';
  @override
  String get bicalutamide => 'بیکالوتامید';
  @override
  String get decapeptyl => 'دکاپپتیل';
  @override
  String get raloxifene => 'رالوکسیفن';
  @override
  String get tamoxifen => 'تاموکسیفن';
  @override
  String get finasteride => 'فیناستراید';
  @override
  String get dutasteride => 'دوتاستراید';
  @override
  String get minoxidil => 'ماینوکسیدیل';
  @override
  String get pioglitazone => 'پیوگلیتازون';
  @override
  String get enanthate => 'انانتات';
  @override
  String get valerate => 'والرات';
  @override
  String get cypionate => 'سیپیونات';
  @override
  String get undecylate => 'آندسیلات';
  @override
  String get benzoate => 'بنزوات';
  @override
  String get cypionateSuspension => 'سوسپانسیون سیپیونات';
  @override
  String get medicationEstradiolEnanthate => 'استرادیول انانتات';
  @override
  String get medicationEstradiolValerate => 'استرادیول والرات';
  @override
  String get medicationEstradiolCypionate => 'استرادیول سیپیونات';
  @override
  String get medicationEstradiolUndecylate => 'استرادیول آندسیلات';
  @override
  String get medicationEstradiolBenzoate => 'استرادیول بنزوات';
  @override
  String get medicationEstradiolCypionateSuspension =>
      'سوسپانسیون استرادیول سیپیونات';
  @override
  String get medicationTestosteroneEnanthate => 'تستوسترون انانتات';
  @override
  String get medicationTestosteroneValerate => 'تستوسترون والرات';
  @override
  String get medicationTestosteroneCypionate => 'تستوسترون سیپیونات';
  @override
  String get medicationTestosteroneUndecylate => 'تستوسترون آندسیلات';
  @override
  String get medicationTestosteroneBenzoate => 'تستوسترون بنزوات';
  @override
  String get medicationTestosteroneCypionateSuspension =>
      'سوسپانسیون تستوسترون سیپیونات';
  @override
  String get injection => 'تزریقی';
  @override
  String get oral => 'خوراکی';
  @override
  String get sublingual => 'زیرزبانی';
  @override
  String get patch => 'پچ';
  @override
  String get gel => 'ژل';
  @override
  String get implant => 'ایمپلنت';
  @override
  String get suppository => 'شیاف';
  @override
  String get transdermalSpray => 'اسپری پوستی';
  @override
  String get transdermalDrops => 'قطرهٔ پوستی';
  @override
  String get deliveryForm => 'شکل دوایی';
  @override
  String get deliveryFormPump => 'پمپ';
  @override
  String get deliveryFormSachet => 'ساشه';
  @override
  String get deliveryFormGram => 'تیوب';
  @override
  String get valueComparisonEqual => 'برابر با';
  @override
  String get valueComparisonBelow => 'کوچک‌تر یا مساوی آن';
  @override
  String get valueComparisonAbove => 'بزرگ‌تر یا مساوی آن';
  @override
  String get injectionSideLeft => 'چپ';
  @override
  String get injectionSideRight => 'راست';
  @override
  String get placementLeft => 'سمت چپ';
  @override
  String get placementRight => 'سمت راست';
  @override
  String get placementLeftThigh => 'ران چپ';
  @override
  String get placementRightThigh => 'ران راست';
  @override
  String get placementLeftArm => 'بازوی چپ';
  @override
  String get placementRightArm => 'بازوی راست';
  @override
  String get placementLeftButtock => 'باسن چپ';
  @override
  String get placementRightButtock => 'باسن راست';
  @override
  String get placementLeftAbdomen => 'سمت چپ شکم';
  @override
  String get placementRightAbdomen => 'سمت راست شکم';
  @override
  String get applicationSites => 'محل‌های استعمال دوا';
  @override
  String get applicationSitesDescription =>
      'محل‌هایی که به‌صورت چرخشی از آنها استفاده می‌کنید را مدیریت کنید.';
  @override
  String get applicationSitesInstructions =>
      'محل‌هایی که به‌صورت متناوب از آنها استفاده می‌کنید را مدیریت کنید. محل‌های پیشنهادی بر اساس سوابق مصرف دوای شما نمایش داده می‌شوند. برای تغییر ترتیب، هر مورد را لمس کنید و نگه دارید.';
  @override
  String get addApplicationSite => 'افزودن محل استعمال دوا';
  @override
  String get customSiteLabel => 'نام سفارشی محل مصرف دوا';
  @override
  String get noApplicationSitesYet => 'هنوز محل استعمال دوایی، ثبت نشده';
  @override
  String get addSiteToGetStarted =>
      'برای شروع، یک محل مصرف دوا از زیر اضافه کنید.';
  @override
  String get placementSuggestionPerScheduleTitle =>
      'طبق زمان‌بندی پیشنهاد داده شود';
  @override
  String get placementSuggestionPerScheduleDescription =>
      'پیشنهاد محل مصرف دوا بعدی را صرفاً بر اساس سوابق این زمان‌بندی قرار دهید.';
  @override
  String get requiredField => 'فیلد الزامی';
  @override
  String get mustBePositiveNumber => 'باید یک عدد مثبت باشد';
  @override
  String get mustBeBetween1And28 => 'باید بین ۱ و ۲۸ باشد';
  @override
  String mustBeAtMost({required Object max}) => 'باید حداکثر ${max} باشد';
  @override
  String get invalidTotalAmount => 'مقدار کل نامعتبر';
  @override
  String get cannotExceedTotalCapacity => 'نمی‌توان از ظرفیت کل فراتر رفت';
  @override
  String get calculatorTickValue => 'مقدار هر درجه';
  @override
  String get calculatorTicks => 'درجه';
  @override
  String get calculatorMolarMass => 'جرم مولی';
  @override
  String get calculatorEnterEstradiol => 'سطح استرادیول شما';
  @override
  String get calculatorEnterTestosterone => 'سطح تستوسترون شما';
  @override
  String get levelCalculator => 'ماشین‌حساب سطح هورمون';
  @override
  String get doseConcentration => 'غلظت';
  @override
  String get decimalSeparator => 'جداکنندهٔ اعشار';
  @override
  String get decimalPoint => 'نقطه (0.5)';
  @override
  String get decimalComma => 'ویرگول (0,5)';
  @override
  String get levelsWidgetTitle => 'سطح استرادیول';
  @override
  String get levelsWidgetDescription =>
      'سطح تخمینی استرادیول شما را در حوالی زمان کنونی نشان می‌دهد';
  @override
  String get levelsWidgetPreviewSample => 'اکنون 182 pg/mL';
  @override
  String get chartFutureIntake => '(نوبت آینده)';
  @override
  String get bloodTestSimulated => 'شبیه‌سازی‌شده';
  @override
  String get bloodTestMissingIntakes =>
      'برای کالیبراسیون استفاده نمی‌شود: نوبت‌های قبلی ثبت نشده‌اند';
  @override
  String get bloodTestNotExact =>
      'برای کالیبراسیون استفاده نمی‌شود: مقدار دقیق نیست';
  @override
  String get simulateFutureIntake => 'شبیه‌سازی نوبت آینده';
  @override
  String get simulateRecurringIntakes => 'شبیه‌سازی تکراری';
  @override
  String daysAgoCount({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('prs'))(
        count,
        one: '${count} روز پیش',
        other: '${count} روز پیش',
      );
  @override
  String inDaysCount({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('prs'))(
        count,
        one: 'در ${count} روز',
        other: 'در ${count} روز',
      );
  @override
  String scheduleFrequencyEveryNDays({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('prs'))(
        count,
        one: 'هر روز',
        other: 'هر ${count} روز درمیان',
      );
  @override
  String scheduleFrequencyOnDayEveryNMonths(
          {required num count, required Object day}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('prs'))(
        count,
        one: 'روز ${day}، هر ماه',
        other: 'روز ${day}، هر ${count} ماه یک‌بار',
      );
  @override
  String schedulesCreated({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('prs'))(
        count,
        one: '${count} مورد ایجاد شد',
        other: '${count} مورد ایجاد شد',
      );
  @override
  String onHrtForDays({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('prs'))(
        count,
        one: 'یک روز از آغاز هورمون‌درمانی شما سپری شده',
        other: '${count} روز از آغاز هورمون‌درمانی شما سپری شده',
      );
  @override
  String onHrtForWeeks({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('prs'))(
        count,
        one: 'یک هفته از آغاز هورمون‌درمانی شما سپری شده',
        other: '${count} هفته از آغاز هورمون‌درمانی شما سپری شده',
      );
  @override
  String onHrtForMonths({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('prs'))(
        count,
        one: 'یک ماه از آغاز هورمون‌درمانی شما سپری شده',
        other: '${count} ماه از آغاز هورمون‌درمانی شما سپری شده',
      );
  @override
  String onHrtForYears({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('prs'))(
        count,
        one: 'یک سال از آغاز هورمون‌درمانی شما سپری شده',
        other: '${count} سال از آغاز هورمون‌درمانی شما سپری شده',
      );
  @override
  String intakesLoggedCount({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('prs'))(
        count,
        one: 'یک نوبت مصرف ثبت شد',
        other: '${count} نوبت مصرف ثبت شد',
      );
  @override
  String remaining({required num count, required Object unit}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('prs'))(
        count,
        one: '${count} ${unit} باقی‌مانده',
        other: '${count} ${unit} باقی‌مانده',
      );
  @override
  String syringeRemaining({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('prs'))(
        count,
        one: 'یک سرنگ باقی‌مانده است',
        other: '${count} سرنگ باقی‌مانده',
      );
  @override
  String wipeRemaining({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('prs'))(
        count,
        one: 'یک عدد دستمال مرطوب باقی‌مانده',
        other: '${count} عدد دستمال مرطوب باقی‌مانده',
      );
  @override
  String needleRemaining({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('prs'))(
        count,
        one: 'یک عدد سوزن باقی‌مانده',
        other: '${count} عدد سوزن باقی‌مانده',
      );
  @override
  String glovesRemaining({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('prs'))(
        count,
        one: 'یک عدد دستکش باقی‌مانده',
        other: '${count} عدد دستکش باقی‌مانده',
      );
  @override
  String bandageRemaining({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('prs'))(
        count,
        one: 'یک عدد بانداژ باقی‌مانده',
        other: '${count} عدد بانداژ باقی‌مانده',
      );
  @override
  String administrationRouteUnitPill({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('prs'))(
        count,
        one: 'قرص',
        other: 'قرص',
      );
  @override
  String administrationRouteUnitPatch({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('prs'))(
        count,
        one: 'پچ پوستی',
        other: 'پچ پوستی',
      );
  @override
  String administrationRouteUnitPump({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('prs'))(
        count,
        one: 'پمپ',
        other: 'پمپ',
      );
  @override
  String administrationRouteUnitSachet({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('prs'))(
        count,
        one: 'ساشه',
        other: 'ساشه',
      );
  @override
  String administrationRouteUnitGram({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('prs'))(
        count,
        one: 'گرم',
        other: 'گرم',
      );
  @override
  String administrationRouteUnitImplant({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('prs'))(
        count,
        one: 'ایمپلنت',
        other: 'ایمپلنت',
      );
  @override
  String administrationRouteUnitSuppository({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('prs'))(
        count,
        one: 'شیاف',
        other: 'شیاف',
      );
  @override
  String administrationRouteUnitSpray({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('prs'))(
        count,
        one: 'اسپری',
        other: 'اسپری',
      );
}

/// The flat map containing all translations for locale <prs>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsPrs {
  dynamic _flatMapFunction(String path) {
    return switch (path) {
      'appTitle' => 'مونا',
      'nav_home' => 'مونا',
      'nav_intakes' => 'نوبت‌های مصرف',
      'nav_levels' => 'سطح هورمون‌ها',
      'nav_supplies' => 'موجودی دواها',
      'takeAnIntake' => 'ثبت نوبت مصرف',
      'addAnItem' => 'یک مورد اضافه کنید',
      'empty_home' => 'با افزودن یک زمان‌بندی در بخش تنظیمات شروع کنید',
      'allDone' => 'تمام شد!',
      'noIntakesDue' => 'امروز نیاز به مصرف نیست',
      'upcoming' => 'موارد پیش رو',
      'asNeeded' => 'در صورت نیاز',
      'taken' => 'مصرف‌شده',
      'yesterday' => 'دیروز',
      'tomorrow' => 'فردا',
      'lastTaken' => 'آخرین نوبت مصرف',
      'neverTakenYet' => 'هنوز مصرف نشده',
      'scheduleFrequencyDaily' => 'روزانه',
      'scheduleFrequencyDailyDescription' => 'هر روز، در زمان‌های مشخص',
      'scheduleFrequencyInterval' => 'فاصله مصرف',
      'scheduleFrequencyIntervalDescription' => 'هر چند روز یک‌بار',
      'scheduleFrequencyWeekly' => 'هفتگی',
      'scheduleFrequencyWeeklyDescription' => 'روزهای خاصی از هفته',
      'scheduleFrequencyMonthly' => 'ماهانه',
      'scheduleFrequencyMonthlyDescription' => 'همان روز در هر ماه',
      'scheduleFrequencyAsNeeded' => 'درصورت نیاز',
      'scheduleFrequencyAsNeededDescription' => 'بدون زمان‌بندی ثابت',
      'newUpdateAvailable' => 'به‌روزرسانی جدید در دسترس است!',
      'goToSettings' => 'به تنظیمات بروید',
      'settingsTitle' => 'تنظیمات',
      'notifications' => 'اعلان‌ها',
      'schedulesAndNotifications' => 'زمان‌بندی و اعلان‌ها',
      'general' => 'عمومی',
      'schedules' => 'زمان‌بندی مصرف دواها',
      'noSchedules' => 'بدون زمان‌بندی',
      'language' => 'زبان برنامه',
      'languageFollowDevice' => 'مطابق با زبان دستگاه',
      'enableNotifications' => 'فعال کردن اعلان‌ها',
      'enableNotificationsDescription' => 'ارسال یادآوری‌ها',
      'anchorToLastIntake' => 'محاسبه مجدد بر اساس آخرین میزان دریافتی',
      'anchorToLastIntakeDescription' =>
        'نوبت بعدی مصرف، دقیقاً به اندازه یک بازه زمانی پس از آخرین باری که دوا را مصرف کردید، تعیین می‌شود.',
      'notificationsDisabledTitle' => 'اعلان‌ها غیرفعال هستند',
      'clickToOpenSettings' => 'برای باز کردن تنظیمات ضربه بزنید',
      'exactRemindersDisabled' => 'زمان‌های دقیق یادآوری غیرفعال شده‌اند',
      'remindersDelayed' =>
        'ممکن است یادآوری‌ها با کمی تأخیر همراه باشند. برای باز کردن تنظیمات، ضربه بزنید.',
      'medicalSettings' => 'تنظیمات دوایی',
      'theme' => 'تم',
      'themeCustomizeColors' => 'شخصی‌سازی رنگ‌های برنامه',
      'customThemeEnabled' => 'تم شخصی',
      'themeGenerate' => 'تولید کردن',
      'themeVariant' => 'نوع تم',
      'themeContrast' => 'کنتراست',
      'themeContrastStandard' => 'استاندارد',
      'themeContrastMedium' => 'متوسط',
      'themeContrastHigh' => 'بالا',
      'autoUpdate' => 'به‌روزرسانی خودکار',
      'autoUpdateDescription' =>
        'بررسی خودکار به‌روزرسانی‌های جدید هنگام اجرای برنامه',
      'checkForUpdates' => 'بررسی به‌روزرسانی',
      'checkForUpdatesDescription' =>
        'بررسی دستی برای یافتن آخرین نسخه، این کار شما را به اینترنت متصل می‌کند. (هیچ‌گونه داده‌ای ارسال نخواهد شد)',
      'appVersion' => ({required Object version}) => 'نسخه مونا ${version}',
      'getInvolved' => 'مشارکت کنید',
      'reportBug' => 'گزارش اشکال',
      'reportBugDescription' => 'در گیت‌هاب یک issue باز کنید',
      'translateApp' => 'برنامه را ترجمه کنید',
      'translateAppDescription' => 'به ترجمه مونا در Weblate کمک کنید',
      'missingTranslation' => 'آیا ترجمه‌ای جا افتاده است؟',
      'donate' => 'اهدا کردن',
      'donateDescription' => 'از مونا در Ko-fi حمایت کنید',
      'backupSaved' => 'نسخهٔ پشتیبان ذخیره شد',
      'exportFailed' => ({required Object error}) =>
          'خروجی گرفتن از داده‌ها انجام نشد: ${error}',
      'importDataTitle' => 'وارد کردن داده‌ها',
      'importDataSubtitle' =>
        'داده‌ها را از یک نسخهٔ پشتیبان JSON بازیابی کنید',
      'importDataOverwriteWarning' =>
        'این کار تمام داده‌های فعلی شما را با نسخهٔ پشتیبان جایگزین می‌کند. این عمل قابل بازگشت نیست. آیا می‌خواهید ادامه دهید؟',
      'importConfirm' => 'وارد کردن',
      'importSuccessfulTitle' => 'واردسازی با موفقیت انجام شد',
      'importRestartRequired' =>
        'لطفاً برای اعمال داده‌های بازیابی‌شده، برنامه را مجدداً راه‌اندازی کنید.',
      'closeApp' => 'بستن برنامه',
      'importFailed' => ({required Object error}) =>
          'وارد کردن داده‌ها ناموفق بود: ${error}',
      'updates' => 'به‌روزرسانی‌ها',
      'dataManagement' => 'مدیریت داده‌ها',
      'exportDataTitle' => 'خروجی گرفتن از داده‌ها',
      'exportDataSubtitle' => 'داده‌های خود را در یک فایل JSON ذخیره کنید',
      'units' => 'واحدهای اندازه‌گیری',
      'updateNoCompatibleApk' =>
        'هیچ به‌روزرسانی سازگاری، برای دستگاه شما یافت نشد.',
      'updateAppUpToDate' => 'برنامه شما به‌روز است!',
      'updateCheckNetworkError' =>
        'در حال حاضر نمی توان به‌روزرسانی‌ها را بررسی کرد.',
      'updateDialogTitle' => 'به‌روزرسانی موجود است',
      'updateDialogBody' => (
              {required Object latest, required Object current}) =>
          'نسخه ${latest} در دسترس است! (نسخه فعلی: ${current})\nیک به‌روزرسانی سازگار با دستگاه شما آماده نصب است.',
      'updateDownloadAndInstall' => 'دانلود و نصب',
      'updateInstallPermissionRequired' =>
        'برای نصب به‌روزرسانی‌ها، دادن اجازه لازم است.',
      'updateDownloadingTitle' => 'در حال دانلود به‌روزرسانی...',
      'updateFailedOpenInstaller' => ({required Object message}) =>
          'اجرای نصب‌کننده ناموفق بود: ${message}',
      'updateDownloadFailed' =>
        'دانلود ناموفق بود. لطفاً اتصال خود را بررسی کنید.',
      'secretSettings' => 'تنظیمات مخفی',
      'slimeMode' => 'حالت حرکت نرم نمودار',
      'notificationMedicationReminderTitle' =>
        ({required Object scheduleName}) => 'زمان مصرف ${scheduleName}',
      'notificationMedicationReminderBodyDate' => ({required Object date}) =>
          'زمان‌بندی‌شده برای ${date}',
      'notificationMedicationReminderBodyTime' => ({required Object time}) =>
          'زمان‌بندی‌شده برای ${time}',
      'notificationMedicationReminderBodyWeekday' =>
        ({required Object weekday}) => 'زمان‌بندی‌شده برای ${weekday}',
      'addSchedule' => 'یک برنامه مصرف اضافه کنید',
      'addScheduleToGetStarted' => 'برای شروع، یک زمان‌بندی اضافه کنید.',
      'newSchedule' => 'زمان‌بندی جدید',
      'every' => 'هر',
      'days' => 'روز',
      'dayOfMonth' => 'روزِ ماه',
      'months' => 'ماه',
      'startDate' => 'تاریخ شروع',
      'pickATime' => 'انتخاب ساعت',
      'addIntakeTime' => 'افزودن زمان',
      'editScheduleInfo' => 'ویرایش اطلاعات زمان‌بندی',
      'scheduling' => 'زمان‌بندی',
      'editSchedule' => 'ویرایش زمان‌بندی',
      'deleteSchedule' => ({required Object name}) => 'آیا ${name} حذف شود؟',
      'addNotification' => 'افزودن اعلان',
      'empty_intakes' => 'موارد مصرف‌شده در اینجا نمایش داده خواهند شد',
      'LevelsCalibration' => 'کالیبراسیون',
      'LevelsCalibrationDescription' =>
        'کالیبره‌کردن شبیه‌ساز بر پایهٔ آزمایش‌های خون',
      'HrtCounter' => 'مدت‌زمان سپری‌شده از آغاز هورمون‌درمانی',
      'HrtCounterDescription' =>
        'زمان سپری‌شده از آغاز هورمون‌درمانی و مجموع مقدار دواهای مصرف‌شده را نشان می‌دهد.',
      'hrtStartDate' => 'تاریخ آغاز هورمون‌درمانی',
      'hrtStartDateDefault' => 'تاریخ نخستین نوبت مصرف شما',
      'hrtWidgetPlaceholder' => 'برای ثبت اولین نوبت مصرف، مونا را باز کنید',
      'hrtWidgetPreviewSample' => '۸ ماه هورمون درمانی',
      'hrtWidgetPreviewIntakeSample' => '۱۶ مورد ثبت شده',
      'startOfDay' => 'روز جدید از چه ساعتی شروع می‌شود؟',
      'startOfDayDescription' => ({required Object time}) =>
          'زمان‌های پیش از ${time} به روز قبل تعلق دارند.',
      'chooseSchedule' => 'یک زمان‌بندی انتخاب کنید',
      'addSchedulesFirst' => 'ابتدا زمان‌بندی ها را از داخل تنظیمات بیافزایید',
      'editIntake' => 'ویرایش نوبت مصرف',
      'date' => 'تاریخ',
      'amount' => 'مقدار',
      'takenAmount' => 'مقدار مصرف‌شده',
      'wastedAmount' => 'حجم هدر رفته',
      'addWastedAmount' => 'افزودن حجم هدر رفته',
      'none' => 'هیچ‌کدام',
      'clear' => 'پاک‌کردن',
      'supplyItem' => 'مورد موجودی',
      'chooseItem' => 'یک مورد را انتخاب کنید',
      'noItemsToAdd' => 'هیچ موردی موجود نیست',
      'injectionSide' => 'محل تزریق',
      'deleteIntake' => 'این ورودی حذف شود؟',
      'takeMedication' => ({required Object scheduleName}) =>
          'ثبت مصرف ${scheduleName}',
      'takeIntake' => 'ثبت نوبت مصرف',
      'intakeRecorded' => 'مصرف دوا ثبت شد',
      'deadSpace' => 'حجم فضای مرده',
      'addDeadSpace' => 'افزودن حجم فضای مرده',
      'suggested' => 'پیشنهادی',
      'deadSpaceStandard' => 'استاندارد',
      'deadSpaceLowDeadSpaceSyringe' => 'سرنگ با فضای مردهٔ کم',
      'deadSpaceLowDeadSpaceNeedle' => 'سوزن با فضای مردهٔ کم',
      'deadSpaceFixedNeedle' => 'سرنگ با سوزن ثابت',
      'deadSpaceCustom' => 'سفارشی',
      'enterDeadSpace' => 'حجم فضای مرده را وارد کنید',
      'notes' => 'یادداشت‌‌ها',
      'injectionType' => 'نوع تزریق',
      'intramuscular' => 'ماهیچه‌ای',
      'subcutaneous' => 'زیرپوستی',
      'empty_levels' =>
        'یک آزمایش خون اضافه کنید یا تزریق استرادیول ثبت کنید تا شروع به کار کنید',
      'bloodTestsTitle' => 'آزمایش‌های خون شما',
      'estradiolLevelsTitle' => 'سطوح استرادیول',
      'week' => 'هفته',
      'twoWeeks' => 'دو هفته',
      'threeMonths' => 'سه ماه',
      'sixMonths' => 'شش ماه',
      'month' => 'ماه',
      'year' => 'سال',
      'empty_blood_tests' =>
        'آزمایش های خون در اینجا ظاهر خواهند شد. با استفاده از گزینه (افزودن) شروع کنید!',
      'addBloodTest' => 'افزودن آزمایش خون',
      'editBloodTest' => 'ویرایش کردن آزمایش خون',
      'newBloodTest' => 'آزمایش خون جدید',
      'deleteBloodTest' => 'آیا این آزمایش خون حذف شود؟',
      'estradiolLevelLabel' => 'سطح استرادیول',
      'testosteroneLevelLabel' => 'سطح تستوسترون',
      'bloodTestDateLabel' => 'تاریخ آزمایش خون',
      'chartNowConcentration' => ({required Object value}) => 'اکنون ${value}',
      'empty_supplies' =>
        'هیچ دوا یا وسیله‌ای ثبت نشده است. برای شروع، یک مورد را اضافه کنید.',
      'newItem' => 'مورد جدید',
      'adminRoute' => 'روش تجویز',
      'totalAmount' => 'کل مانده',
      'concentration' => 'غلظت',
      'dosePerUnitLabel' => ({required Object unit}) =>
          'مقدار دوا به‌ازای هر ${unit}',
      'editItem' => 'ویرایش مورد',
      'usedAmount' => 'مقدار استفاده‌شده',
      'deleteItem' => ({required Object name}) => 'آیا ${name} حذف شود؟',
      'allItemsFilter' => 'همه',
      'medicationItemsFilter' => 'دوا',
      'genericItems' => 'وسایل مصرفی',
      'medicationItemType' => 'دوا',
      'genericItemType' => 'مورد مصرفی',
      'supplyType' => 'نوع',
      'syringe' => 'سرنگ',
      'wipe' => 'دستمال‌ مرطوب',
      'needle' => 'سوزن',
      'gloves' => 'دستکش',
      'bandage' => 'بانداژ',
      'syringeType' => 'نوع سرنگ',
      'needleType' => 'نوع سوزن',
      'notSpecified' => 'مشخص نشده',
      'syringeTypeStandard' => 'استاندارد',
      'syringeTypeLowDeadSpace' => 'فضای مردهٔ کم',
      'syringeTypeFixedNeedle' => 'سوزن ثابت',
      'needleTypeStandard' => 'استاندارد',
      'needleTypeLowDeadSpace' => 'فضای مردهٔ کم',
      'add' => 'اضافه کردن',
      'save' => 'ذخیره',
      'cancel' => 'لغو',
      'ok' => 'تأیید',
      'next' => 'بعدی',
      'delete' => 'حذف',
      'deleteElement' => 'آیا این مورد حذف شود؟',
      'irreversibleAction' => 'این عمل قابل بازگشت نیست.',
      'name' => 'نام',
      'molecule' => 'نام ژنریک دوا',
      'ester' => 'نوع استر',
      'estradiol' => 'استرادیول',
      'progesterone' => 'پروژسترون',
      'testosterone' => 'تستوسترون',
      'nandrolone' => 'ناندرولون',
      'dihydrotestosterone' => 'دی‌هیدروتستوسترون',
      'spironolactone' => 'اسپیرونولاکتون',
      'cyproteroneAcetate' => 'سیپروترون استات',
      'leuprorelinAcetate' => 'لوپرورلین استات',
      'bicalutamide' => 'بیکالوتامید',
      'decapeptyl' => 'دکاپپتیل',
      'raloxifene' => 'رالوکسیفن',
      'tamoxifen' => 'تاموکسیفن',
      'finasteride' => 'فیناستراید',
      'dutasteride' => 'دوتاستراید',
      'minoxidil' => 'ماینوکسیدیل',
      'pioglitazone' => 'پیوگلیتازون',
      'enanthate' => 'انانتات',
      'valerate' => 'والرات',
      'cypionate' => 'سیپیونات',
      'undecylate' => 'آندسیلات',
      'benzoate' => 'بنزوات',
      'cypionateSuspension' => 'سوسپانسیون سیپیونات',
      'medicationEstradiolEnanthate' => 'استرادیول انانتات',
      'medicationEstradiolValerate' => 'استرادیول والرات',
      'medicationEstradiolCypionate' => 'استرادیول سیپیونات',
      'medicationEstradiolUndecylate' => 'استرادیول آندسیلات',
      'medicationEstradiolBenzoate' => 'استرادیول بنزوات',
      'medicationEstradiolCypionateSuspension' =>
        'سوسپانسیون استرادیول سیپیونات',
      'medicationTestosteroneEnanthate' => 'تستوسترون انانتات',
      'medicationTestosteroneValerate' => 'تستوسترون والرات',
      'medicationTestosteroneCypionate' => 'تستوسترون سیپیونات',
      'medicationTestosteroneUndecylate' => 'تستوسترون آندسیلات',
      'medicationTestosteroneBenzoate' => 'تستوسترون بنزوات',
      'medicationTestosteroneCypionateSuspension' =>
        'سوسپانسیون تستوسترون سیپیونات',
      'injection' => 'تزریقی',
      'oral' => 'خوراکی',
      'sublingual' => 'زیرزبانی',
      'patch' => 'پچ',
      'gel' => 'ژل',
      'implant' => 'ایمپلنت',
      'suppository' => 'شیاف',
      'transdermalSpray' => 'اسپری پوستی',
      'transdermalDrops' => 'قطرهٔ پوستی',
      'deliveryForm' => 'شکل دوایی',
      'deliveryFormPump' => 'پمپ',
      'deliveryFormSachet' => 'ساشه',
      'deliveryFormGram' => 'تیوب',
      'valueComparisonEqual' => 'برابر با',
      'valueComparisonBelow' => 'کوچک‌تر یا مساوی آن',
      'valueComparisonAbove' => 'بزرگ‌تر یا مساوی آن',
      'injectionSideLeft' => 'چپ',
      'injectionSideRight' => 'راست',
      'placementLeft' => 'سمت چپ',
      'placementRight' => 'سمت راست',
      'placementLeftThigh' => 'ران چپ',
      'placementRightThigh' => 'ران راست',
      'placementLeftArm' => 'بازوی چپ',
      'placementRightArm' => 'بازوی راست',
      'placementLeftButtock' => 'باسن چپ',
      'placementRightButtock' => 'باسن راست',
      'placementLeftAbdomen' => 'سمت چپ شکم',
      'placementRightAbdomen' => 'سمت راست شکم',
      'applicationSites' => 'محل‌های استعمال دوا',
      'applicationSitesDescription' =>
        'محل‌هایی که به‌صورت چرخشی از آنها استفاده می‌کنید را مدیریت کنید.',
      'applicationSitesInstructions' =>
        'محل‌هایی که به‌صورت متناوب از آنها استفاده می‌کنید را مدیریت کنید. محل‌های پیشنهادی بر اساس سوابق مصرف دوای شما نمایش داده می‌شوند. برای تغییر ترتیب، هر مورد را لمس کنید و نگه دارید.',
      'addApplicationSite' => 'افزودن محل استعمال دوا',
      'customSiteLabel' => 'نام سفارشی محل مصرف دوا',
      'noApplicationSitesYet' => 'هنوز محل استعمال دوایی، ثبت نشده',
      'addSiteToGetStarted' => 'برای شروع، یک محل مصرف دوا از زیر اضافه کنید.',
      'placementSuggestionPerScheduleTitle' => 'طبق زمان‌بندی پیشنهاد داده شود',
      'placementSuggestionPerScheduleDescription' =>
        'پیشنهاد محل مصرف دوا بعدی را صرفاً بر اساس سوابق این زمان‌بندی قرار دهید.',
      'requiredField' => 'فیلد الزامی',
      'mustBePositiveNumber' => 'باید یک عدد مثبت باشد',
      'mustBeBetween1And28' => 'باید بین ۱ و ۲۸ باشد',
      'mustBeAtMost' => ({required Object max}) => 'باید حداکثر ${max} باشد',
      'invalidTotalAmount' => 'مقدار کل نامعتبر',
      'cannotExceedTotalCapacity' => 'نمی‌توان از ظرفیت کل فراتر رفت',
      'calculatorTickValue' => 'مقدار هر درجه',
      'calculatorTicks' => 'درجه',
      'calculatorMolarMass' => 'جرم مولی',
      'calculatorEnterEstradiol' => 'سطح استرادیول شما',
      'calculatorEnterTestosterone' => 'سطح تستوسترون شما',
      'levelCalculator' => 'ماشین‌حساب سطح هورمون',
      'doseConcentration' => 'غلظت',
      'decimalSeparator' => 'جداکنندهٔ اعشار',
      'decimalPoint' => 'نقطه (0.5)',
      'decimalComma' => 'ویرگول (0,5)',
      'levelsWidgetTitle' => 'سطح استرادیول',
      'levelsWidgetDescription' =>
        'سطح تخمینی استرادیول شما را در حوالی زمان کنونی نشان می‌دهد',
      'levelsWidgetPreviewSample' => 'اکنون 182 pg/mL',
      'chartFutureIntake' => '(نوبت آینده)',
      'bloodTestSimulated' => 'شبیه‌سازی‌شده',
      'bloodTestMissingIntakes' =>
        'برای کالیبراسیون استفاده نمی‌شود: نوبت‌های قبلی ثبت نشده‌اند',
      'bloodTestNotExact' =>
        'برای کالیبراسیون استفاده نمی‌شود: مقدار دقیق نیست',
      'simulateFutureIntake' => 'شبیه‌سازی نوبت آینده',
      'simulateRecurringIntakes' => 'شبیه‌سازی تکراری',
      'daysAgoCount' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('prs'))(
            count,
            one: '${count} روز پیش',
            other: '${count} روز پیش',
          ),
      'inDaysCount' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('prs'))(
            count,
            one: 'در ${count} روز',
            other: 'در ${count} روز',
          ),
      'scheduleFrequencyEveryNDays' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('prs'))(
            count,
            one: 'هر روز',
            other: 'هر ${count} روز درمیان',
          ),
      'scheduleFrequencyOnDayEveryNMonths' => (
              {required num count, required Object day}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('prs'))(
            count,
            one: 'روز ${day}، هر ماه',
            other: 'روز ${day}، هر ${count} ماه یک‌بار',
          ),
      'schedulesCreated' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('prs'))(
            count,
            one: '${count} مورد ایجاد شد',
            other: '${count} مورد ایجاد شد',
          ),
      'onHrtForDays' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('prs'))(
            count,
            one: 'یک روز از آغاز هورمون‌درمانی شما سپری شده',
            other: '${count} روز از آغاز هورمون‌درمانی شما سپری شده',
          ),
      'onHrtForWeeks' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('prs'))(
            count,
            one: 'یک هفته از آغاز هورمون‌درمانی شما سپری شده',
            other: '${count} هفته از آغاز هورمون‌درمانی شما سپری شده',
          ),
      'onHrtForMonths' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('prs'))(
            count,
            one: 'یک ماه از آغاز هورمون‌درمانی شما سپری شده',
            other: '${count} ماه از آغاز هورمون‌درمانی شما سپری شده',
          ),
      'onHrtForYears' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('prs'))(
            count,
            one: 'یک سال از آغاز هورمون‌درمانی شما سپری شده',
            other: '${count} سال از آغاز هورمون‌درمانی شما سپری شده',
          ),
      'intakesLoggedCount' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('prs'))(
            count,
            one: 'یک نوبت مصرف ثبت شد',
            other: '${count} نوبت مصرف ثبت شد',
          ),
      'remaining' => ({required num count, required Object unit}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('prs'))(
            count,
            one: '${count} ${unit} باقی‌مانده',
            other: '${count} ${unit} باقی‌مانده',
          ),
      'syringeRemaining' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('prs'))(
            count,
            one: 'یک سرنگ باقی‌مانده است',
            other: '${count} سرنگ باقی‌مانده',
          ),
      'wipeRemaining' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('prs'))(
            count,
            one: 'یک عدد دستمال مرطوب باقی‌مانده',
            other: '${count} عدد دستمال مرطوب باقی‌مانده',
          ),
      'needleRemaining' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('prs'))(
            count,
            one: 'یک عدد سوزن باقی‌مانده',
            other: '${count} عدد سوزن باقی‌مانده',
          ),
      'glovesRemaining' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('prs'))(
            count,
            one: 'یک عدد دستکش باقی‌مانده',
            other: '${count} عدد دستکش باقی‌مانده',
          ),
      'bandageRemaining' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('prs'))(
            count,
            one: 'یک عدد بانداژ باقی‌مانده',
            other: '${count} عدد بانداژ باقی‌مانده',
          ),
      'administrationRouteUnitPill' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('prs'))(
            count,
            one: 'قرص',
            other: 'قرص',
          ),
      'administrationRouteUnitPatch' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('prs'))(
            count,
            one: 'پچ پوستی',
            other: 'پچ پوستی',
          ),
      'administrationRouteUnitPump' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('prs'))(
            count,
            one: 'پمپ',
            other: 'پمپ',
          ),
      'administrationRouteUnitSachet' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('prs'))(
            count,
            one: 'ساشه',
            other: 'ساشه',
          ),
      'administrationRouteUnitGram' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('prs'))(
            count,
            one: 'گرم',
            other: 'گرم',
          ),
      'administrationRouteUnitImplant' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('prs'))(
            count,
            one: 'ایمپلنت',
            other: 'ایمپلنت',
          ),
      'administrationRouteUnitSuppository' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('prs'))(
            count,
            one: 'شیاف',
            other: 'شیاف',
          ),
      'administrationRouteUnitSpray' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('prs'))(
            count,
            one: 'اسپری',
            other: 'اسپری',
          ),
      _ => null,
    };
  }
}
