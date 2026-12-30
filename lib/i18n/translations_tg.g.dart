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
class TranslationsTg extends Translations
    with BaseTranslations<AppLocale, Translations> {
  /// You can call this constructor and build your own translation instance of this locale.
  /// Constructing via the enum [AppLocale.build] is preferred.
  TranslationsTg(
      {Map<String, Node>? overrides,
      PluralResolver? cardinalResolver,
      PluralResolver? ordinalResolver,
      TranslationMetadata<AppLocale, Translations>? meta})
      : assert(overrides == null,
            'Set "translation_overrides: true" in order to enable this feature.'),
        $meta = meta ??
            TranslationMetadata(
              locale: AppLocale.tg,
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

  /// Metadata for the translations of <tg>.
  @override
  final TranslationMetadata<AppLocale, Translations> $meta;

  /// Access flat map
  @override
  dynamic operator [](String key) =>
      $meta.getTranslation(key) ?? super.$meta.getTranslation(key);

  late final TranslationsTg _root = this; // ignore: unused_field

  @override
  TranslationsTg $copyWith(
          {TranslationMetadata<AppLocale, Translations>? meta}) =>
      TranslationsTg(meta: meta ?? this.$meta);

  // Translations
  @override
  String get nav_intakes => 'Вояҳо';
  @override
  String get nav_levels => 'Сатҳҳо';
  @override
  String get nav_supplies => 'Захираҳо';
  @override
  String get takeAnIntake => 'Сабти як воя';
  @override
  String get addAnItem => 'Илова кардани ашё';
  @override
  String get empty_home => 'Аз илова кардани ҷадвал дар Танзимот оғоз кунед';
  @override
  String get allDone => 'Ҳамааш иҷро шуд!';
  @override
  String get noIntakesDue => 'Имрӯз ягон воя нест';
  @override
  String get upcoming => 'Дар пеш';
  @override
  String get asNeeded => 'Ҳангоми зарурат';
  @override
  String get taken => 'Қабул шуд';
  @override
  String get yesterday => 'дирӯз';
  @override
  String get tomorrow => 'фардо';
  @override
  String get lastTaken => 'Қабули охирин';
  @override
  String get neverTakenYet => 'Ҳанӯз қабул нашудааст';
  @override
  String get scheduleFrequencyDaily => 'Ҳаррӯза';
  @override
  String get scheduleFrequencyDailyDescription => 'Ҳар рӯз, дар вақтҳои муайян';
  @override
  String get scheduleFrequencyInterval => 'Фосила';
  @override
  String get scheduleFrequencyIntervalDescription => 'Ҳар чанд рӯз';
  @override
  String get scheduleFrequencyWeekly => 'Ҳафтаина';
  @override
  String get scheduleFrequencyWeeklyDescription => 'Рӯзҳои муайяни ҳафта';
  @override
  String get scheduleFrequencyMonthly => 'Моҳона';
  @override
  String get scheduleFrequencyMonthlyDescription => 'Ҳамон як рӯзи ҳар моҳ';
  @override
  String get scheduleFrequencyAsNeeded => 'Ҳангоми зарурат';
  @override
  String get scheduleFrequencyAsNeededDescription => 'Бе ҷадвали собит';
  @override
  String get newUpdateAvailable => 'Навсозии нав дастрас аст!';
  @override
  String get goToSettings => 'Ба Танзимот гузаред';
  @override
  String get settingsTitle => 'Танзимот';
  @override
  String get notifications => 'Огоҳиномаҳо';
  @override
  String get schedulesAndNotifications => 'Ҷадвалҳо ва огоҳиномаҳо';
  @override
  String get general => 'Умумӣ';
  @override
  String get schedules => 'Ҷадвалҳо';
  @override
  String get noSchedules => 'Ҷадвал нест';
  @override
  String get language => 'Забон';
  @override
  String get languageFollowDevice => 'Мувофиқи забони дастгоҳ';
  @override
  String get enableNotifications => 'Фаъол кардани огоҳиномаҳо';
  @override
  String get enableNotificationsDescription => 'Фиристодани ёдраскуниҳо';
  @override
  String get anchorToLastIntake => 'Аз рӯи вояи охирин аз нав ҳисоб кардан';
  @override
  String get anchorToLastIntakeDescription =>
      'Вояи навбатиро пас аз як фосилаи пурра аз қабули охирин ба нақша мегирад';
  @override
  String get notificationsDisabledTitle => 'Огоҳиномаҳо ғайрифаъоланд';
  @override
  String get clickToOpenSettings => 'Барои кушодани танзимот клик кунед';
  @override
  String get exactRemindersDisabled => 'Вақтҳои дақиқи ёдраскунӣ ғайрифаъоланд';
  @override
  String get remindersDelayed =>
      'Ёдраскуниҳо метавонанд каме дер расанд. Барои кушодани танзимот ламс кунед.';
  @override
  String get medicalSettings => 'Танзимоти тиббӣ';
  @override
  String get theme => 'Мавзӯъ';
  @override
  String get themeCustomizeColors => 'Рангҳои барномаро танзим кунед';
  @override
  String get customThemeEnabled => 'Мавзӯи фардӣ';
  @override
  String get themeGenerate => 'Сохтан';
  @override
  String get themeVariant => 'Вариант';
  @override
  String get themeContrast => 'Тазод';
  @override
  String get themeContrastStandard => 'Стандартӣ';
  @override
  String get themeContrastMedium => 'Миёна';
  @override
  String get themeContrastHigh => 'Баланд';
  @override
  String get autoUpdate => 'Навсозии худкор';
  @override
  String get autoUpdateDescription =>
      'Ҳангоми кушодани барнома навсозиҳоро худкор тафтиш кардан';
  @override
  String get checkForUpdates => 'Тафтиши навсозиҳо';
  @override
  String get checkForUpdatesDescription =>
      'Версияи охиринро дастӣ тафтиш кунед\nИн шуморо ба Интернет пайваст мекунад\n(Ягон маълумот фиристода намешавад)';
  @override
  String appVersion({required Object version}) => 'Mona версияи ${version}';
  @override
  String get getInvolved => 'Ҳамроҳ шавед';
  @override
  String get reportBug => 'Хабар додан дар бораи хато';
  @override
  String get reportBugDescription => 'Дар GitHub масъала кушоед';
  @override
  String get translateApp => 'Тарҷумаи барнома';
  @override
  String get translateAppDescription =>
      'Дар тарҷумаи Mona дар Weblate кумак кунед';
  @override
  String get missingTranslation => 'Тарҷумае намерасад?';
  @override
  String get donate => 'Хайрия кардан';
  @override
  String get donateDescription => 'Mona-ро дар Ko-fi дастгирӣ кунед';
  @override
  String get backupSaved => 'Нусхаи эҳтиётӣ захира шуд';
  @override
  String exportFailed({required Object error}) =>
      'Содирот иҷро нашуд: ${error}';
  @override
  String get importDataTitle => 'Воридоти маълумот';
  @override
  String get importDataSubtitle =>
      'Барқарор кардани маълумот аз нусхаи эҳтиётии JSON';
  @override
  String get importDataOverwriteWarning =>
      'Ин ҳамаи маълумоти ҷории шуморо бо нусхаи эҳтиётӣ иваз мекунад. Ин амалро бекор кардан намешавад. Идома медиҳед?';
  @override
  String get importConfirm => 'Ворид кардан';
  @override
  String get importSuccessfulTitle => 'Воридот бомуваффақият анҷом ёфт';
  @override
  String get importRestartRequired =>
      'Барои татбиқи маълумоти барқароршуда лутфан барномаро аз нав оғоз кунед.';
  @override
  String get closeApp => 'Пӯшидани барнома';
  @override
  String importFailed({required Object error}) =>
      'Воридот иҷро нашуд: ${error}';
  @override
  String get updates => 'Навсозиҳо';
  @override
  String get dataManagement => 'Идоракунии маълумот';
  @override
  String get exportDataTitle => 'Содироти маълумот';
  @override
  String get exportDataSubtitle =>
      'Маълумоти худро дар файли JSON захира кунед';
  @override
  String get units => 'Воҳидҳо';
  @override
  String get updateNoCompatibleApk =>
      'Барои дастгоҳи шумо навсозии мувофиқ ёфт нашуд.';
  @override
  String get updateAppUpToDate => 'Барномаи шумо навтарин аст!';
  @override
  String get updateCheckNetworkError =>
      'Ҳозир навсозиҳоро тафтиш карда наметавонад.';
  @override
  String get updateDialogTitle => 'Навсозӣ дастрас аст';
  @override
  String updateDialogBody({required Object latest, required Object current}) =>
      'Версияи ${latest} дастрас аст! (Ҷорӣ: ${current})\n\nНавсозии ба дастгоҳи шумо мувофиқ барои насб омода аст.';
  @override
  String get updateDownloadAndInstall => 'Боргирӣ ва насб';
  @override
  String get updateInstallPermissionRequired =>
      'Барои насби навсозиҳо иҷозат лозим аст.';
  @override
  String get updateDownloadingTitle => 'Навсозӣ боргирӣ мешавад...';
  @override
  String updateFailedOpenInstaller({required Object message}) =>
      'Кушодани насбкунанда иҷро нашуд: ${message}';
  @override
  String get updateDownloadFailed =>
      'Боргирӣ иҷро нашуд. Лутфан пайвасти худро тафтиш кунед.';
  @override
  String get secretSettings => 'Танзимоти махфӣ';
  @override
  String get slimeMode => 'Ҳолати слайм';
  @override
  String notificationMedicationReminderTitle({required Object scheduleName}) =>
      'Вақти қабули ${scheduleName}';
  @override
  String notificationMedicationReminderBodyDate({required Object date}) =>
      'Барои ${date} ба нақша гирифта шудааст';
  @override
  String notificationMedicationReminderBodyTime({required Object time}) =>
      'Барои соати ${time} ба нақша гирифта шудааст';
  @override
  String notificationMedicationReminderBodyWeekday({required Object weekday}) =>
      'Барои ${weekday} ба нақша гирифта шудааст';
  @override
  String get addSchedule => 'Илова кардани ҷадвал';
  @override
  String get addScheduleToGetStarted => 'Барои оғоз ҷадвал илова кунед.';
  @override
  String get newSchedule => 'Ҷадвали нав';
  @override
  String get every => 'Ҳар';
  @override
  String get days => 'рӯз';
  @override
  String get dayOfMonth => 'Рӯзи моҳ';
  @override
  String get months => 'моҳ';
  @override
  String get startDate => 'Санаи оғоз';
  @override
  String get pickATime => 'Вақтро интихоб кунед';
  @override
  String get addIntakeTime => 'Илова кардани вақт';
  @override
  String get editScheduleInfo => 'Таҳрири маълумоти ҷадвал';
  @override
  String get scheduling => 'Банақшагирӣ';
  @override
  String get editSchedule => 'Таҳрири ҷадвал';
  @override
  String deleteSchedule({required Object name}) => '${name} нест карда шавад?';
  @override
  String get addNotification => 'Илова кардани огоҳинома';
  @override
  String get empty_intakes => 'Вояҳои қабулшуда дар ин ҷо пайдо мешаванд';
  @override
  String get LevelsCalibration => 'Калибрченкунӣ';
  @override
  String get LevelsCalibrationDescription =>
      'Калибр кардани симулятор аз рӯи санҷишҳои хун';
  @override
  String get HrtCounter => 'Вақт дар табобати гормонӣ';
  @override
  String get HrtCounterDescription =>
      'Нишон додани он ки шумо чанд вақт дар табобати гормонӣ ҳастед ва шумораи умумии вояҳо';
  @override
  String get hrtStartDate => 'Санаи оғози табобати гормонӣ';
  @override
  String get hrtStartDateDefault => 'Санаи вояи аввалини шумо';
  @override
  String get hrtWidgetPlaceholder => 'Барои сабти вояи аввалин Mona-ро кушоед';
  @override
  String get hrtWidgetPreviewSample => '8 моҳ дар табобати гормонӣ';
  @override
  String get hrtWidgetPreviewIntakeSample => '16 воя сабт шуд';
  @override
  String get startOfDay => 'Оғози рӯз';
  @override
  String startOfDayDescription({required Object time}) =>
      'Вақти пеш аз ${time} ба рӯзи гузашта ҳисоб мешавад';
  @override
  String get chooseSchedule => 'Ҷадвалро интихоб кунед';
  @override
  String get addSchedulesFirst => 'Аввал ҷадвалҳо илова кунед.';
  @override
  String get editIntake => 'Таҳрири воя';
  @override
  String get date => 'Сана';
  @override
  String get amount => 'Миқдор';
  @override
  String get takenAmount => 'Миқдори қабулшуда';
  @override
  String get wastedAmount => 'Миқдори талафшуда';
  @override
  String get addWastedAmount => 'Илова кардани миқдори талафшуда';
  @override
  String get none => 'Ҳеҷ';
  @override
  String get clear => 'Тоза кардан';
  @override
  String get supplyItem => 'Ашёи захира';
  @override
  String get chooseItem => 'Ашёро интихоб кунед';
  @override
  String get noItemsToAdd => 'Ягон ашё дастрас нест';
  @override
  String get injectionSide => 'Тарафи сӯзандору';
  @override
  String get deleteIntake => 'Ин воя нест карда шавад?';
  @override
  String takeMedication({required Object scheduleName}) =>
      'Қабули ${scheduleName}';
  @override
  String get takeIntake => 'Сабти воя';
  @override
  String get intakeRecorded => 'Воя сабт шуд';
  @override
  String get deadSpace => 'Фазои мурда';
  @override
  String get addDeadSpace => 'Илова кардани фазои мурда';
  @override
  String get suggested => 'Тавсияшуда';
  @override
  String get deadSpaceStandard => 'Стандартӣ';
  @override
  String get deadSpaceLowDeadSpaceSyringe => 'Сӯзандоруи фазои мурдааш кам';
  @override
  String get deadSpaceLowDeadSpaceNeedle => 'Сӯзани фазои мурдааш кам';
  @override
  String get deadSpaceFixedNeedle => 'Сӯзандору бо сӯзани собит';
  @override
  String get deadSpaceCustom => 'Фардӣ';
  @override
  String get enterDeadSpace => 'Фазои мурдаро ворид кунед';
  @override
  String get notes => 'Қайдҳо';
  @override
  String get injectionType => 'Навъи тазриқ';
  @override
  String get intramuscular => 'Дохили мушак';
  @override
  String get subcutaneous => 'Зери пӯст';
  @override
  String get empty_levels =>
      'Барои оғоз санҷиши хун илова кунед ё тазриқи эстрадиолро сабт кунед';
  @override
  String get bloodTestsTitle => 'Санҷишҳои хун';
  @override
  String get estradiolLevelsTitle => 'Сатҳҳои эстрадиол';
  @override
  String get week => 'Ҳ';
  @override
  String get twoWeeks => '2 Ҳ';
  @override
  String get threeMonths => '3 М';
  @override
  String get sixMonths => '6 М';
  @override
  String get month => 'М';
  @override
  String get year => 'С';
  @override
  String get empty_blood_tests =>
      'Санҷишҳои хуни гузаронидашуда дар ин ҷо пайдо мешаванд. Аз тугмаи Илова оғоз кунед!';
  @override
  String get addBloodTest => 'Илова кардани санҷиши хун';
  @override
  String get editBloodTest => 'Таҳрири санҷиши хун';
  @override
  String get newBloodTest => 'Санҷиши нави хун';
  @override
  String get deleteBloodTest => 'Ин санҷиши хун нест карда шавад?';
  @override
  String get estradiolLevelLabel => 'Сатҳи эстрадиол';
  @override
  String get testosteroneLevelLabel => 'Сатҳи тестостерон';
  @override
  String get bloodTestDateLabel => 'Санаи санҷиш';
  @override
  String chartNowConcentration({required Object value}) => 'Ҳозир ${value}';
  @override
  String get empty_supplies => 'Захира нест. Барои оғоз ашё илова кунед.';
  @override
  String get newItem => 'Ашёи нав';
  @override
  String get adminRoute => 'Роҳи истеъмол';
  @override
  String get totalAmount => 'Миқдори умумӣ';
  @override
  String get concentration => 'Ғилзат';
  @override
  String dosePerUnitLabel({required Object unit}) => 'Воя барои ҳар ${unit}';
  @override
  String get editItem => 'Таҳрири ашё';
  @override
  String get usedAmount => 'Миқдори истифодашуда';
  @override
  String deleteItem({required Object name}) => '${name} нест карда шавад?';
  @override
  String get allItemsFilter => 'Ҳама';
  @override
  String get medicationItemsFilter => 'Доруҳо';
  @override
  String get genericItems => 'Маводи масрафӣ';
  @override
  String get medicationItemType => 'Дору';
  @override
  String get genericItemType => 'Маводи масрафӣ';
  @override
  String get supplyType => 'Навъ';
  @override
  String get syringe => 'Сӯзандоруҳо';
  @override
  String get wipe => 'Дастмолҳои тозакунанда';
  @override
  String get needle => 'Сӯзанҳо';
  @override
  String get gloves => 'Дастпӯшакҳо';
  @override
  String get bandage => 'Лейкопластирҳо';
  @override
  String get syringeType => 'Навъи сӯзандору';
  @override
  String get needleType => 'Навъи сӯзан';
  @override
  String get notSpecified => 'Муайян нашудааст';
  @override
  String get syringeTypeStandard => 'Стандартӣ';
  @override
  String get syringeTypeLowDeadSpace => 'Фазои мурдаи кам';
  @override
  String get syringeTypeFixedNeedle => 'Сӯзани собит';
  @override
  String get needleTypeStandard => 'Стандартӣ';
  @override
  String get needleTypeLowDeadSpace => 'Фазои мурдаи кам';
  @override
  String get add => 'Илова кардан';
  @override
  String get save => 'Захира кардан';
  @override
  String get cancel => 'Бекор кардан';
  @override
  String get ok => 'Хуб';
  @override
  String get next => 'Навбатӣ';
  @override
  String get delete => 'Нест кардан';
  @override
  String get deleteElement => 'Ин ашё нест карда шавад?';
  @override
  String get irreversibleAction => 'Ин амалро бекор кардан намешавад.';
  @override
  String get name => 'Ном';
  @override
  String get molecule => 'Молекула';
  @override
  String get ester => 'Эфир';
  @override
  String get estradiol => 'Эстрадиол';
  @override
  String get progesterone => 'Прогестерон';
  @override
  String get testosterone => 'Тестостерон';
  @override
  String get nandrolone => 'Нандролон';
  @override
  String get dihydrotestosterone => 'Дигидротестостерон';
  @override
  String get spironolactone => 'Спиронолактон';
  @override
  String get cyproteroneAcetate => 'Ципротерон атсетат';
  @override
  String get leuprorelinAcetate => 'Лейпрорелин атсетат';
  @override
  String get bicalutamide => 'Бикалутамид';
  @override
  String get decapeptyl => 'Декапептил';
  @override
  String get raloxifene => 'Ралоксифен';
  @override
  String get tamoxifen => 'Тамоксифен';
  @override
  String get finasteride => 'Финастерид';
  @override
  String get dutasteride => 'Дутастерид';
  @override
  String get minoxidil => 'Миноксидил';
  @override
  String get pioglitazone => 'Пиоглитазон';
  @override
  String get enanthate => 'Энантат';
  @override
  String get valerate => 'Валерат';
  @override
  String get cypionate => 'Ципионат';
  @override
  String get undecylate => 'Ундетсилат';
  @override
  String get benzoate => 'Бензоат';
  @override
  String get cypionateSuspension => 'Суспензияи ципионат';
  @override
  String get medicationEstradiolEnanthate => 'Эстрадиол энантат';
  @override
  String get medicationEstradiolValerate => 'Эстрадиол валерат';
  @override
  String get medicationEstradiolCypionate => 'Эстрадиол ципионат';
  @override
  String get medicationEstradiolUndecylate => 'Эстрадиол ундетсилат';
  @override
  String get medicationEstradiolBenzoate => 'Эстрадиол бензоат';
  @override
  String get medicationEstradiolCypionateSuspension =>
      'Суспензияи эстрадиол ципионат';
  @override
  String get medicationTestosteroneEnanthate => 'Тестостерон энантат';
  @override
  String get medicationTestosteroneValerate => 'Тестостерон валерат';
  @override
  String get medicationTestosteroneCypionate => 'Тестостерон ципионат';
  @override
  String get medicationTestosteroneUndecylate => 'Тестостерон ундетсилат';
  @override
  String get medicationTestosteroneBenzoate => 'Тестостерон бензоат';
  @override
  String get medicationTestosteroneCypionateSuspension =>
      'Суспензияи тестостерон ципионат';
  @override
  String get injection => 'Тазриқ';
  @override
  String get oral => 'Аз роҳи даҳон';
  @override
  String get sublingual => 'Зери забон';
  @override
  String get patch => 'Часпак';
  @override
  String get gel => 'Гел';
  @override
  String get implant => 'Имплант';
  @override
  String get suppository => 'Шамъча';
  @override
  String get transdermalSpray => 'Спрейи пӯст';
  @override
  String get transdermalDrops => 'Қатраҳои пӯст';
  @override
  String get deliveryForm => 'Шакл';
  @override
  String get deliveryFormPump => 'Насос';
  @override
  String get deliveryFormSachet => 'Халтача';
  @override
  String get deliveryFormGram => 'Тюбик';
  @override
  String get valueComparisonEqual => 'Баробар ба';
  @override
  String get valueComparisonBelow => 'Баробар ё камтар';
  @override
  String get valueComparisonAbove => 'Баробар ё зиёдтар';
  @override
  String get injectionSideLeft => 'Чап';
  @override
  String get injectionSideRight => 'Рост';
  @override
  String get placementLeft => 'Тарафи чап';
  @override
  String get placementRight => 'Тарафи рост';
  @override
  String get placementLeftThigh => 'Рони чап';
  @override
  String get placementRightThigh => 'Рони рост';
  @override
  String get placementLeftArm => 'Бозуи чап';
  @override
  String get placementRightArm => 'Бозуи рост';
  @override
  String get placementLeftButtock => 'Сурини чап';
  @override
  String get placementRightButtock => 'Сурини рост';
  @override
  String get placementLeftAbdomen => 'Тарафи чапи шикам';
  @override
  String get placementRightAbdomen => 'Тарафи рости шикам';
  @override
  String get applicationSites => 'Ҷойҳои истеъмол';
  @override
  String get applicationSitesDescription =>
      'Ҷойҳоеро, ки навбат ба навбат истифода мебаред, идора кунед';
  @override
  String get applicationSitesInstructions =>
      'Ҷойҳоеро, ки навбат ба навбат истифода мебаред, идора кунед. Ҷойҳо аз рӯи таърихи вояҳои шумо тавсия дода мешаванд. Барои тағйири тартиб дароз пахш кунед.';
  @override
  String get addApplicationSite => 'Илова кардани ҷой';
  @override
  String get customSiteLabel => 'Номи ҷойи фардӣ';
  @override
  String get noApplicationSitesYet => 'Ҳанӯз ҷой нест';
  @override
  String get addSiteToGetStarted => 'Барои оғоз дар поён ҷой илова кунед.';
  @override
  String get placementSuggestionPerScheduleTitle => 'Тавсия барои ҳар ҷадвал';
  @override
  String get placementSuggestionPerScheduleDescription =>
      'Тавсияи ҷойи навбатиро танҳо ба таърихи ҳамин ҷадвал асос кунед.';
  @override
  String get requiredField => 'Майдони ҳатмӣ';
  @override
  String get mustBePositiveNumber => 'Бояд адади мусбат бошад';
  @override
  String get mustBeBetween1And28 => 'Бояд аз 1 то 28 бошад';
  @override
  String mustBeAtMost({required Object max}) => 'Бояд на зиёда аз ${max} бошад';
  @override
  String get invalidTotalAmount => 'Миқдори умумӣ нодуруст аст';
  @override
  String get cannotExceedTotalCapacity =>
      'Аз ғунҷоиши умумӣ зиёд буда наметавонад';
  @override
  String get calculatorTickValue => 'Қимати 1 хатча';
  @override
  String get calculatorTicks => 'хатча';
  @override
  String get calculatorMolarMass => 'Массаи молярӣ';
  @override
  String get calculatorEnterEstradiol => 'Сатҳи эстрадиоли шумо';
  @override
  String get calculatorEnterTestosterone => 'Сатҳи тестостерони шумо';
  @override
  String get levelCalculator => 'Ҳисобкунаки сатҳҳо';
  @override
  String get doseConcentration => 'Ғилзат';
  @override
  String get decimalSeparator => 'Ҷудокунандаи даҳӣ';
  @override
  String get decimalPoint => 'Нуқта (0.5)';
  @override
  String get decimalComma => 'Вергул (0,5)';
  @override
  String get levelsWidgetTitle => 'Сатҳҳои эстрадиол';
  @override
  String get levelsWidgetDescription =>
      'Сатҳи тахминии эстрадиоли шуморо дар атрофи ҳозир нишон медиҳад';
  @override
  String get levelsWidgetPreviewSample => 'Ҳозир 182 pg/mL';
  @override
  String get chartFutureIntake => '(қабули оянда)';
  @override
  String get bloodTestSimulated => 'Ҳисобшуда';
  @override
  String get bloodTestMissingIntakes =>
      'Барои калибровка истифода намешавад: қабулҳои пешина сабт нашудаанд';
  @override
  String get bloodTestNotExact =>
      'Барои калибровка истифода намешавад: сатҳ дақиқ нест';
  @override
  String get simulateFutureIntake => 'Моделсозии қабули оянда';
  @override
  String get simulateRecurringIntakes => 'Моделсозии такроршаванда';
  @override
  String daysAgoCount({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tg'))(
        count,
        one: '${count} рӯз пеш',
        other: '${count} рӯз пеш',
      );
  @override
  String inDaysCount({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tg'))(
        count,
        one: 'пас аз ${count} рӯз',
        other: 'пас аз ${count} рӯз',
      );
  @override
  String scheduleFrequencyEveryNDays({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tg'))(
        count,
        one: 'Ҳар рӯз',
        other: 'Ҳар ${count} рӯз',
      );
  @override
  String scheduleFrequencyOnDayEveryNMonths(
          {required num count, required Object day}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tg'))(
        count,
        one: 'Рӯзи ${day}, ҳар моҳ',
        other: 'Рӯзи ${day}, ҳар ${count} моҳ',
      );
  @override
  String schedulesCreated({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tg'))(
        count,
        one: '${count} сохта шуд',
        other: '${count} сохта шуд',
      );
  @override
  String onHrtForDays({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tg'))(
        count,
        one: '1 рӯз дар табобати гормонӣ',
        other: '${count} рӯз дар табобати гормонӣ',
      );
  @override
  String onHrtForWeeks({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tg'))(
        count,
        one: '1 ҳафта дар табобати гормонӣ',
        other: '${count} ҳафта дар табобати гормонӣ',
      );
  @override
  String onHrtForMonths({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tg'))(
        count,
        one: '1 моҳ дар табобати гормонӣ',
        other: '${count} моҳ дар табобати гормонӣ',
      );
  @override
  String onHrtForYears({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tg'))(
        count,
        one: '1 сол дар табобати гормонӣ',
        other: '${count} сол дар табобати гормонӣ',
      );
  @override
  String intakesLoggedCount({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tg'))(
        count,
        one: '1 воя сабт шуд',
        other: '${count} воя сабт шуд',
      );
  @override
  String remaining({required num count, required Object unit}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tg'))(
        count,
        one: '${count} ${unit} боқӣ мондааст',
        other: '${count} ${unit} боқӣ мондааст',
      );
  @override
  String syringeRemaining({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tg'))(
        count,
        one: '1 сӯзандору боқӣ мондааст',
        other: '${count} сӯзандору боқӣ мондааст',
      );
  @override
  String wipeRemaining({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tg'))(
        count,
        one: '1 дастмол боқӣ мондааст',
        other: '${count} дастмол боқӣ мондааст',
      );
  @override
  String needleRemaining({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tg'))(
        count,
        one: '1 сӯзан боқӣ мондааст',
        other: '${count} сӯзан боқӣ мондааст',
      );
  @override
  String glovesRemaining({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tg'))(
        count,
        one: '1 дастпӯшак боқӣ мондааст',
        other: '${count} дастпӯшак боқӣ мондааст',
      );
  @override
  String bandageRemaining({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tg'))(
        count,
        one: '1 лейкопластир боқӣ мондааст',
        other: '${count} лейкопластир боқӣ мондааст',
      );
  @override
  String administrationRouteUnitPill({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tg'))(
        count,
        one: 'ҳаб',
        other: 'ҳаб',
      );
  @override
  String administrationRouteUnitPatch({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tg'))(
        count,
        one: 'часпак',
        other: 'часпак',
      );
  @override
  String administrationRouteUnitPump({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tg'))(
        count,
        one: 'пахш',
        other: 'пахш',
      );
  @override
  String administrationRouteUnitSachet({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tg'))(
        count,
        one: 'халтача',
        other: 'халтача',
      );
  @override
  String administrationRouteUnitGram({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tg'))(
        count,
        one: 'грамм',
        other: 'грамм',
      );
  @override
  String administrationRouteUnitImplant({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tg'))(
        count,
        one: 'имплант',
        other: 'имплант',
      );
  @override
  String administrationRouteUnitSuppository({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tg'))(
        count,
        one: 'шамъча',
        other: 'шамъча',
      );
  @override
  String administrationRouteUnitSpray({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tg'))(
        count,
        one: 'пошиш',
        other: 'пошиш',
      );
}

/// The flat map containing all translations for locale <tg>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsTg {
  dynamic _flatMapFunction(String path) {
    return switch (path) {
      'nav_intakes' => 'Вояҳо',
      'nav_levels' => 'Сатҳҳо',
      'nav_supplies' => 'Захираҳо',
      'takeAnIntake' => 'Сабти як воя',
      'addAnItem' => 'Илова кардани ашё',
      'empty_home' => 'Аз илова кардани ҷадвал дар Танзимот оғоз кунед',
      'allDone' => 'Ҳамааш иҷро шуд!',
      'noIntakesDue' => 'Имрӯз ягон воя нест',
      'upcoming' => 'Дар пеш',
      'asNeeded' => 'Ҳангоми зарурат',
      'taken' => 'Қабул шуд',
      'yesterday' => 'дирӯз',
      'tomorrow' => 'фардо',
      'lastTaken' => 'Қабули охирин',
      'neverTakenYet' => 'Ҳанӯз қабул нашудааст',
      'scheduleFrequencyDaily' => 'Ҳаррӯза',
      'scheduleFrequencyDailyDescription' => 'Ҳар рӯз, дар вақтҳои муайян',
      'scheduleFrequencyInterval' => 'Фосила',
      'scheduleFrequencyIntervalDescription' => 'Ҳар чанд рӯз',
      'scheduleFrequencyWeekly' => 'Ҳафтаина',
      'scheduleFrequencyWeeklyDescription' => 'Рӯзҳои муайяни ҳафта',
      'scheduleFrequencyMonthly' => 'Моҳона',
      'scheduleFrequencyMonthlyDescription' => 'Ҳамон як рӯзи ҳар моҳ',
      'scheduleFrequencyAsNeeded' => 'Ҳангоми зарурат',
      'scheduleFrequencyAsNeededDescription' => 'Бе ҷадвали собит',
      'newUpdateAvailable' => 'Навсозии нав дастрас аст!',
      'goToSettings' => 'Ба Танзимот гузаред',
      'settingsTitle' => 'Танзимот',
      'notifications' => 'Огоҳиномаҳо',
      'schedulesAndNotifications' => 'Ҷадвалҳо ва огоҳиномаҳо',
      'general' => 'Умумӣ',
      'schedules' => 'Ҷадвалҳо',
      'noSchedules' => 'Ҷадвал нест',
      'language' => 'Забон',
      'languageFollowDevice' => 'Мувофиқи забони дастгоҳ',
      'enableNotifications' => 'Фаъол кардани огоҳиномаҳо',
      'enableNotificationsDescription' => 'Фиристодани ёдраскуниҳо',
      'anchorToLastIntake' => 'Аз рӯи вояи охирин аз нав ҳисоб кардан',
      'anchorToLastIntakeDescription' =>
        'Вояи навбатиро пас аз як фосилаи пурра аз қабули охирин ба нақша мегирад',
      'notificationsDisabledTitle' => 'Огоҳиномаҳо ғайрифаъоланд',
      'clickToOpenSettings' => 'Барои кушодани танзимот клик кунед',
      'exactRemindersDisabled' => 'Вақтҳои дақиқи ёдраскунӣ ғайрифаъоланд',
      'remindersDelayed' =>
        'Ёдраскуниҳо метавонанд каме дер расанд. Барои кушодани танзимот ламс кунед.',
      'medicalSettings' => 'Танзимоти тиббӣ',
      'theme' => 'Мавзӯъ',
      'themeCustomizeColors' => 'Рангҳои барномаро танзим кунед',
      'customThemeEnabled' => 'Мавзӯи фардӣ',
      'themeGenerate' => 'Сохтан',
      'themeVariant' => 'Вариант',
      'themeContrast' => 'Тазод',
      'themeContrastStandard' => 'Стандартӣ',
      'themeContrastMedium' => 'Миёна',
      'themeContrastHigh' => 'Баланд',
      'autoUpdate' => 'Навсозии худкор',
      'autoUpdateDescription' =>
        'Ҳангоми кушодани барнома навсозиҳоро худкор тафтиш кардан',
      'checkForUpdates' => 'Тафтиши навсозиҳо',
      'checkForUpdatesDescription' =>
        'Версияи охиринро дастӣ тафтиш кунед\nИн шуморо ба Интернет пайваст мекунад\n(Ягон маълумот фиристода намешавад)',
      'appVersion' => ({required Object version}) => 'Mona версияи ${version}',
      'getInvolved' => 'Ҳамроҳ шавед',
      'reportBug' => 'Хабар додан дар бораи хато',
      'reportBugDescription' => 'Дар GitHub масъала кушоед',
      'translateApp' => 'Тарҷумаи барнома',
      'translateAppDescription' => 'Дар тарҷумаи Mona дар Weblate кумак кунед',
      'missingTranslation' => 'Тарҷумае намерасад?',
      'donate' => 'Хайрия кардан',
      'donateDescription' => 'Mona-ро дар Ko-fi дастгирӣ кунед',
      'backupSaved' => 'Нусхаи эҳтиётӣ захира шуд',
      'exportFailed' => ({required Object error}) =>
          'Содирот иҷро нашуд: ${error}',
      'importDataTitle' => 'Воридоти маълумот',
      'importDataSubtitle' =>
        'Барқарор кардани маълумот аз нусхаи эҳтиётии JSON',
      'importDataOverwriteWarning' =>
        'Ин ҳамаи маълумоти ҷории шуморо бо нусхаи эҳтиётӣ иваз мекунад. Ин амалро бекор кардан намешавад. Идома медиҳед?',
      'importConfirm' => 'Ворид кардан',
      'importSuccessfulTitle' => 'Воридот бомуваффақият анҷом ёфт',
      'importRestartRequired' =>
        'Барои татбиқи маълумоти барқароршуда лутфан барномаро аз нав оғоз кунед.',
      'closeApp' => 'Пӯшидани барнома',
      'importFailed' => ({required Object error}) =>
          'Воридот иҷро нашуд: ${error}',
      'updates' => 'Навсозиҳо',
      'dataManagement' => 'Идоракунии маълумот',
      'exportDataTitle' => 'Содироти маълумот',
      'exportDataSubtitle' => 'Маълумоти худро дар файли JSON захира кунед',
      'units' => 'Воҳидҳо',
      'updateNoCompatibleApk' =>
        'Барои дастгоҳи шумо навсозии мувофиқ ёфт нашуд.',
      'updateAppUpToDate' => 'Барномаи шумо навтарин аст!',
      'updateCheckNetworkError' =>
        'Ҳозир навсозиҳоро тафтиш карда наметавонад.',
      'updateDialogTitle' => 'Навсозӣ дастрас аст',
      'updateDialogBody' => (
              {required Object latest, required Object current}) =>
          'Версияи ${latest} дастрас аст! (Ҷорӣ: ${current})\n\nНавсозии ба дастгоҳи шумо мувофиқ барои насб омода аст.',
      'updateDownloadAndInstall' => 'Боргирӣ ва насб',
      'updateInstallPermissionRequired' =>
        'Барои насби навсозиҳо иҷозат лозим аст.',
      'updateDownloadingTitle' => 'Навсозӣ боргирӣ мешавад...',
      'updateFailedOpenInstaller' => ({required Object message}) =>
          'Кушодани насбкунанда иҷро нашуд: ${message}',
      'updateDownloadFailed' =>
        'Боргирӣ иҷро нашуд. Лутфан пайвасти худро тафтиш кунед.',
      'secretSettings' => 'Танзимоти махфӣ',
      'slimeMode' => 'Ҳолати слайм',
      'notificationMedicationReminderTitle' =>
        ({required Object scheduleName}) => 'Вақти қабули ${scheduleName}',
      'notificationMedicationReminderBodyDate' => ({required Object date}) =>
          'Барои ${date} ба нақша гирифта шудааст',
      'notificationMedicationReminderBodyTime' => ({required Object time}) =>
          'Барои соати ${time} ба нақша гирифта шудааст',
      'notificationMedicationReminderBodyWeekday' => (
              {required Object weekday}) =>
          'Барои ${weekday} ба нақша гирифта шудааст',
      'addSchedule' => 'Илова кардани ҷадвал',
      'addScheduleToGetStarted' => 'Барои оғоз ҷадвал илова кунед.',
      'newSchedule' => 'Ҷадвали нав',
      'every' => 'Ҳар',
      'days' => 'рӯз',
      'dayOfMonth' => 'Рӯзи моҳ',
      'months' => 'моҳ',
      'startDate' => 'Санаи оғоз',
      'pickATime' => 'Вақтро интихоб кунед',
      'addIntakeTime' => 'Илова кардани вақт',
      'editScheduleInfo' => 'Таҳрири маълумоти ҷадвал',
      'scheduling' => 'Банақшагирӣ',
      'editSchedule' => 'Таҳрири ҷадвал',
      'deleteSchedule' => ({required Object name}) =>
          '${name} нест карда шавад?',
      'addNotification' => 'Илова кардани огоҳинома',
      'empty_intakes' => 'Вояҳои қабулшуда дар ин ҷо пайдо мешаванд',
      'LevelsCalibration' => 'Калибрченкунӣ',
      'LevelsCalibrationDescription' =>
        'Калибр кардани симулятор аз рӯи санҷишҳои хун',
      'HrtCounter' => 'Вақт дар табобати гормонӣ',
      'HrtCounterDescription' =>
        'Нишон додани он ки шумо чанд вақт дар табобати гормонӣ ҳастед ва шумораи умумии вояҳо',
      'hrtStartDate' => 'Санаи оғози табобати гормонӣ',
      'hrtStartDateDefault' => 'Санаи вояи аввалини шумо',
      'hrtWidgetPlaceholder' => 'Барои сабти вояи аввалин Mona-ро кушоед',
      'hrtWidgetPreviewSample' => '8 моҳ дар табобати гормонӣ',
      'hrtWidgetPreviewIntakeSample' => '16 воя сабт шуд',
      'startOfDay' => 'Оғози рӯз',
      'startOfDayDescription' => ({required Object time}) =>
          'Вақти пеш аз ${time} ба рӯзи гузашта ҳисоб мешавад',
      'chooseSchedule' => 'Ҷадвалро интихоб кунед',
      'addSchedulesFirst' => 'Аввал ҷадвалҳо илова кунед.',
      'editIntake' => 'Таҳрири воя',
      'date' => 'Сана',
      'amount' => 'Миқдор',
      'takenAmount' => 'Миқдори қабулшуда',
      'wastedAmount' => 'Миқдори талафшуда',
      'addWastedAmount' => 'Илова кардани миқдори талафшуда',
      'none' => 'Ҳеҷ',
      'clear' => 'Тоза кардан',
      'supplyItem' => 'Ашёи захира',
      'chooseItem' => 'Ашёро интихоб кунед',
      'noItemsToAdd' => 'Ягон ашё дастрас нест',
      'injectionSide' => 'Тарафи сӯзандору',
      'deleteIntake' => 'Ин воя нест карда шавад?',
      'takeMedication' => ({required Object scheduleName}) =>
          'Қабули ${scheduleName}',
      'takeIntake' => 'Сабти воя',
      'intakeRecorded' => 'Воя сабт шуд',
      'deadSpace' => 'Фазои мурда',
      'addDeadSpace' => 'Илова кардани фазои мурда',
      'suggested' => 'Тавсияшуда',
      'deadSpaceStandard' => 'Стандартӣ',
      'deadSpaceLowDeadSpaceSyringe' => 'Сӯзандоруи фазои мурдааш кам',
      'deadSpaceLowDeadSpaceNeedle' => 'Сӯзани фазои мурдааш кам',
      'deadSpaceFixedNeedle' => 'Сӯзандору бо сӯзани собит',
      'deadSpaceCustom' => 'Фардӣ',
      'enterDeadSpace' => 'Фазои мурдаро ворид кунед',
      'notes' => 'Қайдҳо',
      'injectionType' => 'Навъи тазриқ',
      'intramuscular' => 'Дохили мушак',
      'subcutaneous' => 'Зери пӯст',
      'empty_levels' =>
        'Барои оғоз санҷиши хун илова кунед ё тазриқи эстрадиолро сабт кунед',
      'bloodTestsTitle' => 'Санҷишҳои хун',
      'estradiolLevelsTitle' => 'Сатҳҳои эстрадиол',
      'week' => 'Ҳ',
      'twoWeeks' => '2 Ҳ',
      'threeMonths' => '3 М',
      'sixMonths' => '6 М',
      'month' => 'М',
      'year' => 'С',
      'empty_blood_tests' =>
        'Санҷишҳои хуни гузаронидашуда дар ин ҷо пайдо мешаванд. Аз тугмаи Илова оғоз кунед!',
      'addBloodTest' => 'Илова кардани санҷиши хун',
      'editBloodTest' => 'Таҳрири санҷиши хун',
      'newBloodTest' => 'Санҷиши нави хун',
      'deleteBloodTest' => 'Ин санҷиши хун нест карда шавад?',
      'estradiolLevelLabel' => 'Сатҳи эстрадиол',
      'testosteroneLevelLabel' => 'Сатҳи тестостерон',
      'bloodTestDateLabel' => 'Санаи санҷиш',
      'chartNowConcentration' => ({required Object value}) => 'Ҳозир ${value}',
      'empty_supplies' => 'Захира нест. Барои оғоз ашё илова кунед.',
      'newItem' => 'Ашёи нав',
      'adminRoute' => 'Роҳи истеъмол',
      'totalAmount' => 'Миқдори умумӣ',
      'concentration' => 'Ғилзат',
      'dosePerUnitLabel' => ({required Object unit}) => 'Воя барои ҳар ${unit}',
      'editItem' => 'Таҳрири ашё',
      'usedAmount' => 'Миқдори истифодашуда',
      'deleteItem' => ({required Object name}) => '${name} нест карда шавад?',
      'allItemsFilter' => 'Ҳама',
      'medicationItemsFilter' => 'Доруҳо',
      'genericItems' => 'Маводи масрафӣ',
      'medicationItemType' => 'Дору',
      'genericItemType' => 'Маводи масрафӣ',
      'supplyType' => 'Навъ',
      'syringe' => 'Сӯзандоруҳо',
      'wipe' => 'Дастмолҳои тозакунанда',
      'needle' => 'Сӯзанҳо',
      'gloves' => 'Дастпӯшакҳо',
      'bandage' => 'Лейкопластирҳо',
      'syringeType' => 'Навъи сӯзандору',
      'needleType' => 'Навъи сӯзан',
      'notSpecified' => 'Муайян нашудааст',
      'syringeTypeStandard' => 'Стандартӣ',
      'syringeTypeLowDeadSpace' => 'Фазои мурдаи кам',
      'syringeTypeFixedNeedle' => 'Сӯзани собит',
      'needleTypeStandard' => 'Стандартӣ',
      'needleTypeLowDeadSpace' => 'Фазои мурдаи кам',
      'add' => 'Илова кардан',
      'save' => 'Захира кардан',
      'cancel' => 'Бекор кардан',
      'ok' => 'Хуб',
      'next' => 'Навбатӣ',
      'delete' => 'Нест кардан',
      'deleteElement' => 'Ин ашё нест карда шавад?',
      'irreversibleAction' => 'Ин амалро бекор кардан намешавад.',
      'name' => 'Ном',
      'molecule' => 'Молекула',
      'ester' => 'Эфир',
      'estradiol' => 'Эстрадиол',
      'progesterone' => 'Прогестерон',
      'testosterone' => 'Тестостерон',
      'nandrolone' => 'Нандролон',
      'dihydrotestosterone' => 'Дигидротестостерон',
      'spironolactone' => 'Спиронолактон',
      'cyproteroneAcetate' => 'Ципротерон атсетат',
      'leuprorelinAcetate' => 'Лейпрорелин атсетат',
      'bicalutamide' => 'Бикалутамид',
      'decapeptyl' => 'Декапептил',
      'raloxifene' => 'Ралоксифен',
      'tamoxifen' => 'Тамоксифен',
      'finasteride' => 'Финастерид',
      'dutasteride' => 'Дутастерид',
      'minoxidil' => 'Миноксидил',
      'pioglitazone' => 'Пиоглитазон',
      'enanthate' => 'Энантат',
      'valerate' => 'Валерат',
      'cypionate' => 'Ципионат',
      'undecylate' => 'Ундетсилат',
      'benzoate' => 'Бензоат',
      'cypionateSuspension' => 'Суспензияи ципионат',
      'medicationEstradiolEnanthate' => 'Эстрадиол энантат',
      'medicationEstradiolValerate' => 'Эстрадиол валерат',
      'medicationEstradiolCypionate' => 'Эстрадиол ципионат',
      'medicationEstradiolUndecylate' => 'Эстрадиол ундетсилат',
      'medicationEstradiolBenzoate' => 'Эстрадиол бензоат',
      'medicationEstradiolCypionateSuspension' =>
        'Суспензияи эстрадиол ципионат',
      'medicationTestosteroneEnanthate' => 'Тестостерон энантат',
      'medicationTestosteroneValerate' => 'Тестостерон валерат',
      'medicationTestosteroneCypionate' => 'Тестостерон ципионат',
      'medicationTestosteroneUndecylate' => 'Тестостерон ундетсилат',
      'medicationTestosteroneBenzoate' => 'Тестостерон бензоат',
      'medicationTestosteroneCypionateSuspension' =>
        'Суспензияи тестостерон ципионат',
      'injection' => 'Тазриқ',
      'oral' => 'Аз роҳи даҳон',
      'sublingual' => 'Зери забон',
      'patch' => 'Часпак',
      'gel' => 'Гел',
      'implant' => 'Имплант',
      'suppository' => 'Шамъча',
      'transdermalSpray' => 'Спрейи пӯст',
      'transdermalDrops' => 'Қатраҳои пӯст',
      'deliveryForm' => 'Шакл',
      'deliveryFormPump' => 'Насос',
      'deliveryFormSachet' => 'Халтача',
      'deliveryFormGram' => 'Тюбик',
      'valueComparisonEqual' => 'Баробар ба',
      'valueComparisonBelow' => 'Баробар ё камтар',
      'valueComparisonAbove' => 'Баробар ё зиёдтар',
      'injectionSideLeft' => 'Чап',
      'injectionSideRight' => 'Рост',
      'placementLeft' => 'Тарафи чап',
      'placementRight' => 'Тарафи рост',
      'placementLeftThigh' => 'Рони чап',
      'placementRightThigh' => 'Рони рост',
      'placementLeftArm' => 'Бозуи чап',
      'placementRightArm' => 'Бозуи рост',
      'placementLeftButtock' => 'Сурини чап',
      'placementRightButtock' => 'Сурини рост',
      'placementLeftAbdomen' => 'Тарафи чапи шикам',
      'placementRightAbdomen' => 'Тарафи рости шикам',
      'applicationSites' => 'Ҷойҳои истеъмол',
      'applicationSitesDescription' =>
        'Ҷойҳоеро, ки навбат ба навбат истифода мебаред, идора кунед',
      'applicationSitesInstructions' =>
        'Ҷойҳоеро, ки навбат ба навбат истифода мебаред, идора кунед. Ҷойҳо аз рӯи таърихи вояҳои шумо тавсия дода мешаванд. Барои тағйири тартиб дароз пахш кунед.',
      'addApplicationSite' => 'Илова кардани ҷой',
      'customSiteLabel' => 'Номи ҷойи фардӣ',
      'noApplicationSitesYet' => 'Ҳанӯз ҷой нест',
      'addSiteToGetStarted' => 'Барои оғоз дар поён ҷой илова кунед.',
      'placementSuggestionPerScheduleTitle' => 'Тавсия барои ҳар ҷадвал',
      'placementSuggestionPerScheduleDescription' =>
        'Тавсияи ҷойи навбатиро танҳо ба таърихи ҳамин ҷадвал асос кунед.',
      'requiredField' => 'Майдони ҳатмӣ',
      'mustBePositiveNumber' => 'Бояд адади мусбат бошад',
      'mustBeBetween1And28' => 'Бояд аз 1 то 28 бошад',
      'mustBeAtMost' => ({required Object max}) =>
          'Бояд на зиёда аз ${max} бошад',
      'invalidTotalAmount' => 'Миқдори умумӣ нодуруст аст',
      'cannotExceedTotalCapacity' => 'Аз ғунҷоиши умумӣ зиёд буда наметавонад',
      'calculatorTickValue' => 'Қимати 1 хатча',
      'calculatorTicks' => 'хатча',
      'calculatorMolarMass' => 'Массаи молярӣ',
      'calculatorEnterEstradiol' => 'Сатҳи эстрадиоли шумо',
      'calculatorEnterTestosterone' => 'Сатҳи тестостерони шумо',
      'levelCalculator' => 'Ҳисобкунаки сатҳҳо',
      'doseConcentration' => 'Ғилзат',
      'decimalSeparator' => 'Ҷудокунандаи даҳӣ',
      'decimalPoint' => 'Нуқта (0.5)',
      'decimalComma' => 'Вергул (0,5)',
      'levelsWidgetTitle' => 'Сатҳҳои эстрадиол',
      'levelsWidgetDescription' =>
        'Сатҳи тахминии эстрадиоли шуморо дар атрофи ҳозир нишон медиҳад',
      'levelsWidgetPreviewSample' => 'Ҳозир 182 pg/mL',
      'chartFutureIntake' => '(қабули оянда)',
      'bloodTestSimulated' => 'Ҳисобшуда',
      'bloodTestMissingIntakes' =>
        'Барои калибровка истифода намешавад: қабулҳои пешина сабт нашудаанд',
      'bloodTestNotExact' =>
        'Барои калибровка истифода намешавад: сатҳ дақиқ нест',
      'simulateFutureIntake' => 'Моделсозии қабули оянда',
      'simulateRecurringIntakes' => 'Моделсозии такроршаванда',
      'daysAgoCount' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tg'))(
            count,
            one: '${count} рӯз пеш',
            other: '${count} рӯз пеш',
          ),
      'inDaysCount' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tg'))(
            count,
            one: 'пас аз ${count} рӯз',
            other: 'пас аз ${count} рӯз',
          ),
      'scheduleFrequencyEveryNDays' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tg'))(
            count,
            one: 'Ҳар рӯз',
            other: 'Ҳар ${count} рӯз',
          ),
      'scheduleFrequencyOnDayEveryNMonths' => (
              {required num count, required Object day}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tg'))(
            count,
            one: 'Рӯзи ${day}, ҳар моҳ',
            other: 'Рӯзи ${day}, ҳар ${count} моҳ',
          ),
      'schedulesCreated' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tg'))(
            count,
            one: '${count} сохта шуд',
            other: '${count} сохта шуд',
          ),
      'onHrtForDays' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tg'))(
            count,
            one: '1 рӯз дар табобати гормонӣ',
            other: '${count} рӯз дар табобати гормонӣ',
          ),
      'onHrtForWeeks' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tg'))(
            count,
            one: '1 ҳафта дар табобати гормонӣ',
            other: '${count} ҳафта дар табобати гормонӣ',
          ),
      'onHrtForMonths' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tg'))(
            count,
            one: '1 моҳ дар табобати гормонӣ',
            other: '${count} моҳ дар табобати гормонӣ',
          ),
      'onHrtForYears' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tg'))(
            count,
            one: '1 сол дар табобати гормонӣ',
            other: '${count} сол дар табобати гормонӣ',
          ),
      'intakesLoggedCount' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tg'))(
            count,
            one: '1 воя сабт шуд',
            other: '${count} воя сабт шуд',
          ),
      'remaining' => ({required num count, required Object unit}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tg'))(
            count,
            one: '${count} ${unit} боқӣ мондааст',
            other: '${count} ${unit} боқӣ мондааст',
          ),
      'syringeRemaining' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tg'))(
            count,
            one: '1 сӯзандору боқӣ мондааст',
            other: '${count} сӯзандору боқӣ мондааст',
          ),
      'wipeRemaining' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tg'))(
            count,
            one: '1 дастмол боқӣ мондааст',
            other: '${count} дастмол боқӣ мондааст',
          ),
      'needleRemaining' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tg'))(
            count,
            one: '1 сӯзан боқӣ мондааст',
            other: '${count} сӯзан боқӣ мондааст',
          ),
      'glovesRemaining' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tg'))(
            count,
            one: '1 дастпӯшак боқӣ мондааст',
            other: '${count} дастпӯшак боқӣ мондааст',
          ),
      'bandageRemaining' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tg'))(
            count,
            one: '1 лейкопластир боқӣ мондааст',
            other: '${count} лейкопластир боқӣ мондааст',
          ),
      'administrationRouteUnitPill' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tg'))(
            count,
            one: 'ҳаб',
            other: 'ҳаб',
          ),
      'administrationRouteUnitPatch' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tg'))(
            count,
            one: 'часпак',
            other: 'часпак',
          ),
      'administrationRouteUnitPump' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tg'))(
            count,
            one: 'пахш',
            other: 'пахш',
          ),
      'administrationRouteUnitSachet' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tg'))(
            count,
            one: 'халтача',
            other: 'халтача',
          ),
      'administrationRouteUnitGram' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tg'))(
            count,
            one: 'грамм',
            other: 'грамм',
          ),
      'administrationRouteUnitImplant' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tg'))(
            count,
            one: 'имплант',
            other: 'имплант',
          ),
      'administrationRouteUnitSuppository' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tg'))(
            count,
            one: 'шамъча',
            other: 'шамъча',
          ),
      'administrationRouteUnitSpray' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tg'))(
            count,
            one: 'пошиш',
            other: 'пошиш',
          ),
      _ => null,
    };
  }
}
