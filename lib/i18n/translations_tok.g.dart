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
class TranslationsTok extends Translations
    with BaseTranslations<AppLocale, Translations> {
  /// You can call this constructor and build your own translation instance of this locale.
  /// Constructing via the enum [AppLocale.build] is preferred.
  TranslationsTok(
      {Map<String, Node>? overrides,
      PluralResolver? cardinalResolver,
      PluralResolver? ordinalResolver,
      TranslationMetadata<AppLocale, Translations>? meta})
      : assert(overrides == null,
            'Set "translation_overrides: true" in order to enable this feature.'),
        $meta = meta ??
            TranslationMetadata(
              locale: AppLocale.tok,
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

  /// Metadata for the translations of <tok>.
  @override
  final TranslationMetadata<AppLocale, Translations> $meta;

  /// Access flat map
  @override
  dynamic operator [](String key) =>
      $meta.getTranslation(key) ?? super.$meta.getTranslation(key);

  late final TranslationsTok _root = this; // ignore: unused_field

  @override
  TranslationsTok $copyWith(
          {TranslationMetadata<AppLocale, Translations>? meta}) =>
      TranslationsTok(meta: meta ?? this.$meta);

  // Translations
  @override
  String get appTitle => 'Mona';
  @override
  String get nav_home => 'Mona';
  @override
  String get nav_intakes => 'moku';
  @override
  String get nav_levels => 'nanpa sijelo';
  @override
  String get nav_supplies => 'jo';
  @override
  String get addAnItem => 'misikeke sin';
  @override
  String get empty_home => 'o pana e nasin tenpo lon poki nasin';
  @override
  String get allDone => 'ale li pini!';
  @override
  String get noIntakesDue => 'o moku ala e misikeke lon suno ni';
  @override
  String get upcoming => 'kama';
  @override
  String get yesterday => 'tenpo suno pini';
  @override
  String get tomorrow => 'tenpo suno kama';
  @override
  String get goToSettings => 'o tawa poki nasin';
  @override
  String get settingsTitle => 'poki nasin';
  @override
  String get notifications => 'pana toki';
  @override
  String get schedulesAndNotifications => 'nasin tenpo en pana toki';
  @override
  String get general => 'ale';
  @override
  String get schedules => 'nasin tenpo';
  @override
  String get noSchedules => 'nasin tenpo li lon ala';
  @override
  String get language => 'toki';
  @override
  String get languageFollowDevice => 'o kepeken e toki ilo';
  @override
  String get enableNotifications => 'o open e pana toki';
  @override
  String get notificationsDisabledTitle => 'pana toki li lon ala';
  @override
  String get checkForUpdates => 'o alasa e sin';
  @override
  String get updateDialogTitle => 'sin li lon';
  @override
  String get addSchedule => 'o pana e nasin tenpo sin';
  @override
  String get addScheduleToGetStarted => 'o pana e nasin tenpo sin la o open.';
  @override
  String get newSchedule => 'nasin tenpo sin';
  @override
  String get days => 'tenpo suno';
  @override
  String get startDate => 'tenpo open';
  @override
  String get addIntakeTime => 'o pana e tenpo';
  @override
  String get editScheduleInfo => 'o ante e sona pi nasin tenpo';
  @override
  String get scheduling => 'nasin tenpo';
  @override
  String get editSchedule => 'o ante e nasin tenpo';
  @override
  String deleteSchedule({required Object name}) =>
      'o weka ala weka e nasin tenpo ${name}?';
  @override
  String get addNotification => 'o pana e pana toki sin';
  @override
  String get editIntake => 'o ante e open';
  @override
  String get date => 'tenpo';
  @override
  String get none => 'ala';
  @override
  String get supplyItem => 'ijo jo';
  @override
  String get deleteIntake => 'o weka ala weka e open ni?';
  @override
  String get notes => 'lipu';
  @override
  String get microliters => 'μL';
  @override
  String chartBloodTestLevelTooltip(
          {required Object date, required Object level}) =>
      '${date}: ${level}';
  @override
  String chartLevelTooltip({required Object date, required Object level}) =>
      '${date}: ${level}';
  @override
  String get empty_supplies => 'jo li lon ala. o pana e ijo sin la o open.';
  @override
  String get allItemsFilter => 'ale';
  @override
  String get newItem => 'ijo sin';
  @override
  String get adminRoute => 'nasin pana';
  @override
  String get concentration => 'wawa';
  @override
  String get editItem => 'o ante e ijo';
  @override
  String deleteItem({required Object name}) => 'o weka ala weka e ${name}?';
  @override
  String get add => 'o pana e ijo';
  @override
  String get cancel => 'o weka';
  @override
  String get next => 'o tawa lipu kama';
  @override
  String get deleteElement => 'mi o weka ala weka e ijo ni?';
  @override
  String get irreversibleAction => 'mi ken ala weka e wile sina ni.';
  @override
  String get name => 'nimi';
  @override
  String get unitMilligram => 'mg';
  @override
  String get unitPgPerMl => 'pg/mL';
  @override
  String get unitPmolPerL => 'pmol/L';
  @override
  String get unitNgPerDl => 'ng/dL';
  @override
  String get unitNmolPerL => 'nmol/L';
  @override
  String get requiredField => 'poki ni li wile e nimi';
  @override
  String get takeAnIntake => 'moku sin';
  @override
  String get taken => 'pini';
  @override
  String get scheduleFrequencyDaily => 'suno ale';
  @override
  String get scheduleFrequencyInterval => 'sike pi tenpo suno';
  @override
  String get scheduleFrequencyWeekly => 'sike pi tenpo esun';
  @override
  String get scheduleFrequencyMonthly => 'sike pi tenpo mun';
  @override
  String get theme => 'nasin kule';
  @override
  String get themeGenerate => 'o kama e kule sin';
  @override
  String get themeVariant => 'o wile e kule nasin ni wan';
  @override
  String get themeContrastStandard => 'ante lili';
  @override
  String get themeContrastMedium => 'ante mute';
  @override
  String get themeContrastHigh => 'ante mute a';
  @override
  String notificationMedicationReminderTitle({required Object scheduleName}) =>
      'o moku e ${scheduleName}';
  @override
  String notificationMedicationReminderBodyDate({required Object date}) =>
      'sina o ni lon ${date}';
  @override
  String notificationMedicationReminderBodyTime({required Object time}) =>
      'sina o ni lon tenpo ${time}';
  @override
  String notificationMedicationReminderBodyWeekday({required Object weekday}) =>
      'sina o ni lon ${weekday}';
  @override
  String get totalAmount => 'ale poki la';
  @override
  String get save => 'o awen e ni';
  @override
  String get delete => 'o weka e ona';
  @override
  String get injection => 'palisa li insa e ona lon selo sijelo';
  @override
  String get oral => 'uta la mi moku e ona';
  @override
  String get sublingual => 'ona li awen lon uta li kama telo';
  @override
  String get patch => 'lipu li lon selo sijelo li awen pana e ona';
  @override
  String get gel => 'mi pana e ko tawa selo. ona li kama lon insa';
  @override
  String get transdermalSpray =>
      'mi pana e telo kon tawa selo. ona li kama lon insa';
  @override
  String get transdermalDrops =>
      'mi pana e telo tawa selo. ona li kama lon insa';
  @override
  String get placementLeft => 'poka sijelo nanpa wan';
  @override
  String get placementRight => 'poka sijelo nanpa tu';
  @override
  String get placementLeftThigh => 'poka noka nanpa wan';
  @override
  String get placementRightThigh => 'poka noka nanpa tu';
  @override
  String get placementRightArm => 'poka luka nanpa tu';
  @override
  String get placementLeftArm => 'poka luka nanpa wan';
  @override
  String get placementRightButtock => 'monsi la poka nanpa tu';
  @override
  String get placementLeftAbdomen => 'sinpin la poka nanpa wan';
  @override
  String get placementRightAbdomen => 'sinpin la poka nanpa tu';
  @override
  String get applicationSitesDescription =>
      'ma seme pi sijelo sina la palisa li ken insa e telo';
  @override
  String get addApplicationSite => 'ma sijelo sin';
  @override
  String get noApplicationSitesYet => 'ma sijelo ala li lon';
  @override
  String get addSiteToGetStarted => 'open la o pana e ma sijelo sin.';
  @override
  String get mustBePositiveNumber => 'nanpa o lon o suli tawa 0';
  @override
  String get mustBeBetween1And28 => '1 en 28 la nanpa o lon insa';
  @override
  String get placementLeftButtock => 'monsi la poka nanpa wan';
  @override
  String get customSiteLabel => 'ma sijelo nimi';
  @override
  String get asNeeded => 'lon tenpo wile';
  @override
  String get lastTaken => 'tenpo pi moku pini sin';
  @override
  String get neverTakenYet => 'li moku ala';
  @override
  String get scheduleFrequencyDailyDescription =>
      'tenpo pi nasin wan la suno ale';
  @override
  String get scheduleFrequencyIntervalDescription =>
      'tenpo suno lili la ona wan';
  @override
  String get scheduleFrequencyWeeklyDescription =>
      'tenpo suno wan pi tenpo esun';
  @override
  String get scheduleFrequencyMonthlyDescription =>
      'tenpo mun ale la tenpo suno sama';
  @override
  String get scheduleFrequencyAsNeeded => 'lon tenpo wile';
  @override
  String get scheduleFrequencyAsNeededDescription => 'nasin tenpo li lon ala';
  @override
  String get newUpdateAvailable => 'sin li lon!';
  @override
  String get enableNotificationsDescription => 'o pana e toki pi awen sona';
  @override
  String get anchorToLastIntake => 'o nanpa sin tan moku pini';
  @override
  String get anchorToLastIntakeDescription =>
      'moku kama li lon tenpo sike wan tan moku pini sina';
  @override
  String get clickToOpenSettings => 'o luka e ni la poki nasin li open';
  @override
  String get exactRemindersDisabled =>
      'tenpo pi pana toki li ken ala lon tenpo ni taso';
  @override
  String get remindersDelayed =>
      'pana toki li ken kama lon tenpo lili kama. o luka e ni la poki nasin li open.';
  @override
  String get medicalSettings => 'nasin misikeke';
  @override
  String get themeCustomizeColors => 'o ante e kule ilo';
  @override
  String get customThemeEnabled => 'nasin kule sina';
  @override
  String get themeContrast => 'ante kule';
  @override
  String get autoUpdate => 'sin li kama kepeken wawa ona';
  @override
  String get autoUpdateDescription => 'ilo li open la ona li alasa e sin';
  @override
  String get checkForUpdatesDescription =>
      'o alasa e sin kepeken luka sina\nni li kepeken e linja kulupu\n(sona ala li tawa)';
  @override
  String appVersion({required Object version}) => 'ilo Mona nanpa ${version}';
  @override
  String get getInvolved => 'o pali lon kulupu';
  @override
  String get reportBug => 'o toki e pakala';
  @override
  String get reportBugDescription => 'o pana e lipu pakala lon ilo GitHub';
  @override
  String get translateApp => 'o ante toki e ilo';
  @override
  String get translateAppDescription =>
      'o pana e pona tawa ante toki pi ilo Mona lon ilo Weblate';
  @override
  String get missingTranslation => 'ante toki li lon ala anu seme?';
  @override
  String get donate => 'o pana e mani';
  @override
  String get donateDescription => 'o pana e pona tawa ilo Mona lon ilo Ko-fi';
  @override
  String get backupSaved => 'sona awen li awen';
  @override
  String exportFailed({required Object error}) =>
      'mi ken ala pana e sona: ${error}';
  @override
  String get importDataTitle => 'o kama jo e sona';
  @override
  String get importDataSubtitle => 'o kama jo e sona tan lipu awen JSON';
  @override
  String get importDataOverwriteWarning =>
      'ni li weka e sona ale sina li pana e sona tan lipu awen. sina ken ala weka e pali ni. sina wile ala wile?';
  @override
  String get importConfirm => 'o kama jo';
  @override
  String get importSuccessfulTitle => 'sona li kama pona';
  @override
  String get importRestartRequired => 'o open sin e ilo la sona sin li lon.';
  @override
  String get closeApp => 'o pini e ilo';
  @override
  String importFailed({required Object error}) =>
      'mi ken ala kama jo e sona: ${error}';
  @override
  String get updates => 'sin';
  @override
  String get dataManagement => 'lawa sona';
  @override
  String get exportDataTitle => 'o pana e sona';
  @override
  String get exportDataSubtitle => 'o awen e sona sina lon lipu JSON';
  @override
  String get units => 'nasin nanpa';
  @override
  String get updateNoCompatibleApk => 'sin pona tawa ilo sina li lon ala.';
  @override
  String get updateAppUpToDate => 'ilo sina li sin!';
  @override
  String get updateCheckNetworkError => 'mi ken ala alasa e sin lon tenpo ni.';
  @override
  String updateDialogBody({required Object latest, required Object current}) =>
      'nanpa ${latest} li lon! (nanpa pi tenpo ni: ${current})\n\nsin pona tawa ilo sina li ken kama.';
  @override
  String get updateDownloadAndInstall => 'o kama jo e sin';
  @override
  String get updateInstallPermissionRequired =>
      'sina o ken e ni: ilo li kama jo e sin.';
  @override
  String get updateDownloadingTitle => 'sin li kama...';
  @override
  String updateFailedOpenInstaller({required Object message}) =>
      'mi ken ala open e ilo pi kama sin: ${message}';
  @override
  String get updateDownloadFailed => 'sin li kama ala. o lukin e linja sina.';
  @override
  String get secretSettings => 'nasin len';
  @override
  String get slimeMode => 'nasin ko';
  @override
  String get every => 'sike ale la';
  @override
  String get dayOfMonth => 'tenpo suno pi tenpo mun';
  @override
  String get months => 'tenpo mun';
  @override
  String get pickATime => 'o wile e tenpo';
  @override
  String get empty_intakes => 'moku pini li kama lon ni';
  @override
  String get LevelsCalibration => 'pona nanpa';
  @override
  String get LevelsCalibrationDescription =>
      'o pona e ilo sona kepeken lukin pi telo loje';
  @override
  String get HrtCounter => 'tenpo pi misikeke HRT';
  @override
  String get HrtCounterDescription =>
      'o pana lukin e tenpo pi misikeke HRT sina e nanpa pi moku ale sina';
  @override
  String get hrtStartDate => 'tenpo open pi misikeke HRT';
  @override
  String get hrtStartDateDefault => 'tenpo pi moku nanpa wan sina';
  @override
  String get hrtWidgetPlaceholder =>
      'o open e ilo Mona la o pana e moku nanpa wan sina';
  @override
  String get hrtWidgetPreviewSample =>
      'sina kepeken e misikeke HRT lon tenpo mun 8';
  @override
  String get hrtWidgetPreviewIntakeSample => 'moku 16 li lon lipu';
  @override
  String get startOfDay => 'open pi tenpo suno';
  @override
  String startOfDayDescription({required Object time}) =>
      'tenpo pi open ala ${time} li tenpo suno pini';
  @override
  String get chooseSchedule => 'o wile e nasin tenpo';
  @override
  String get addSchedulesFirst => 'o pana e nasin tenpo lon open.';
  @override
  String get amount => 'mute';
  @override
  String get takenAmount => 'mute moku';
  @override
  String get wastedAmount => 'mute weka';
  @override
  String get addWastedAmount => 'o pana e mute weka';
  @override
  String get clear => 'o weka e nimi';
  @override
  String get chooseItem => 'o wile e ijo';
  @override
  String get noItemsToAdd => 'ijo li lon ala';
  @override
  String get injectionSide => 'poka palisa';
  @override
  String takeMedication({required Object scheduleName}) =>
      'o moku e ${scheduleName}';
  @override
  String get takeIntake => 'o pana e moku';
  @override
  String get intakeRecorded => 'moku li lon lipu';
  @override
  String get deadSpace => 'telo awen lon ilo';
  @override
  String get addDeadSpace => 'o pana e telo awen lon ilo';
  @override
  String get suggested => 'pona tawa sina';
  @override
  String get deadSpaceStandard => 'nasin pi jan mute';
  @override
  String get deadSpaceLowDeadSpaceSyringe => 'ilo palisa pi telo awen lili';
  @override
  String get deadSpaceLowDeadSpaceNeedle => 'palisa pi telo awen lili';
  @override
  String get deadSpaceFixedNeedle => 'ilo palisa pi palisa awen';
  @override
  String get deadSpaceCustom => 'nasin sina';
  @override
  String get enterDeadSpace => 'o pana e nanpa pi telo awen';
  @override
  String get injectionType => 'nasin palisa';
  @override
  String get intramuscular => 'lon insa pi wawa sijelo';
  @override
  String get subcutaneous => 'lon anpa pi selo sijelo';
  @override
  String get empty_levels =>
      'o pana e lukin pi telo loje anu palisa pi misikeke Estradiol la o open';
  @override
  String get bloodTestsTitle => 'lukin pi telo loje';
  @override
  String get estradiolLevelsTitle => 'nanpa pi misikeke Estradiol';
  @override
  String get week => 'E';
  @override
  String get twoWeeks => 'E 2';
  @override
  String get threeMonths => 'M 3';
  @override
  String get sixMonths => 'M 6';
  @override
  String get month => 'M';
  @override
  String get year => 'S';
  @override
  String get empty_blood_tests =>
      'lukin pini pi telo loje li kama lon ni. o kepeken e nena pana la o open!';
  @override
  String get addBloodTest => 'o pana e lukin pi telo loje';
  @override
  String get editBloodTest => 'o ante e lukin pi telo loje';
  @override
  String get newBloodTest => 'lukin sin pi telo loje';
  @override
  String get deleteBloodTest => 'o weka ala weka e lukin ni pi telo loje?';
  @override
  String get estradiolLevelLabel => 'nanpa pi misikeke Estradiol';
  @override
  String get testosteroneLevelLabel => 'nanpa pi misikeke Testosterone';
  @override
  String get bloodTestDateLabel => 'tenpo lukin';
  @override
  String chartNowConcentration({required Object value}) =>
      'tenpo ni la ${value}';
  @override
  String dosePerUnitLabel({required Object unit}) => 'mute lon ${unit} wan';
  @override
  String get usedAmount => 'mute pini';
  @override
  String get medicationItemsFilter => 'misikeke';
  @override
  String get genericItems => 'ijo pi kepeken wan';
  @override
  String get medicationItemType => 'misikeke';
  @override
  String get genericItemType => 'ijo pi kepeken wan';
  @override
  String get supplyType => 'kulupu ijo';
  @override
  String get syringe => 'ilo palisa';
  @override
  String get wipe => 'len pi weka jaki';
  @override
  String get needle => 'palisa';
  @override
  String get gloves => 'len luka';
  @override
  String get bandage => 'len pi pakala selo';
  @override
  String get syringeType => 'nasin pi ilo palisa';
  @override
  String get needleType => 'nasin palisa';
  @override
  String get notSpecified => 'sona ala';
  @override
  String get syringeTypeStandard => 'nasin pi jan mute';
  @override
  String get syringeTypeLowDeadSpace => 'telo awen lili';
  @override
  String get syringeTypeFixedNeedle => 'palisa awen';
  @override
  String get needleTypeStandard => 'nasin pi jan mute';
  @override
  String get needleTypeLowDeadSpace => 'telo awen lili';
  @override
  String get ok => 'pona';
  @override
  String get molecule => 'ijo lili pi misikeke';
  @override
  String get ester => 'nasin Ester';
  @override
  String get implant => 'ijo lon insa sijelo';
  @override
  String get suppository => 'misikeke pi lupa monsi';
  @override
  String get deliveryForm => 'selo misikeke';
  @override
  String get deliveryFormPump => 'ilo pi pana ko';
  @override
  String get deliveryFormSachet => 'poki lipu lili';
  @override
  String get deliveryFormGram => 'poki ko';
  @override
  String get valueComparisonEqual => 'sama';
  @override
  String get valueComparisonBelow => 'sama anu lili';
  @override
  String get valueComparisonAbove => 'sama anu suli';
  @override
  String get injectionSideLeft => 'poka nanpa wan';
  @override
  String get injectionSideRight => 'poka nanpa tu';
  @override
  String get applicationSites => 'ma sijelo pi pana misikeke';
  @override
  String get applicationSitesInstructions =>
      'o lawa e ma sijelo ante sina. ilo li pana e ma tan moku pini sina. o luka awen la sina ken ante e nasin ona.';
  @override
  String get placementSuggestionPerScheduleTitle => 'nasin tenpo wan la ma wan';
  @override
  String get placementSuggestionPerScheduleDescription =>
      'ma kama li tan moku pini pi nasin tenpo ni taso.';
  @override
  String mustBeAtMost({required Object max}) => 'nanpa o suli ala tawa ${max}';
  @override
  String get invalidTotalAmount => 'mute ale li pakala';
  @override
  String get cannotExceedTotalCapacity => 'ona li ken ala suli tawa poki ale';
  @override
  String get calculatorTickValue => 'linja wan li seme';
  @override
  String get calculatorTicks => 'linja';
  @override
  String get calculatorMolarMass => 'suli pi ijo lili';
  @override
  String get calculatorEnterEstradiol => 'nanpa sina pi misikeke Estradiol';
  @override
  String get calculatorEnterTestosterone =>
      'nanpa sina pi misikeke Testosterone';
  @override
  String get levelCalculator => 'ilo nanpa pi nanpa sijelo';
  @override
  String get doseConcentration => 'wawa';
  @override
  String get decimalSeparator => 'sitelen pi nanpa lili';
  @override
  String get decimalPoint => 'sike lili (0.5)';
  @override
  String get decimalComma => 'linja lili (0,5)';
  @override
  String get levelsWidgetTitle => 'nanpa pi misikeke Estradiol';
  @override
  String get levelsWidgetDescription =>
      'o pana lukin e nanpa pi misikeke Estradiol sina lon poka pi tenpo ni';
  @override
  String get levelsWidgetPreviewSample => 'tenpo ni la 182 pg/mL';
  @override
  String get chartFutureIntake => '(pali pi tenpo kama)';
  @override
  String get bloodTestSimulated => 'nanpa pi ilo nanpa';
  @override
  String get bloodTestMissingIntakes =>
      'ilo li kepeken ala ni: pali pi tenpo pini li lon ala';
  @override
  String get bloodTestNotExact => 'ilo li kepeken ala ni: nanpa li pona ala';
  @override
  String get simulateFutureIntake => 'o sitelen e pali pi tenpo kama';
  @override
  String get simulateRecurringIntakes => 'o sitelen sin e pali mute';
  @override
  String scheduleFrequencyEveryNDays({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tok'))(
        count,
        other: 'suno ${count} la ona wan',
      );
  @override
  String daysAgoCount({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tok'))(
        count,
        one: '${count} day ago',
        other: 'tan suno ${count}',
      );
  @override
  String inDaysCount({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tok'))(
        count,
        one: 'in ${count} day',
        other: 'lon suno kama ${count}',
      );
  @override
  String scheduleFrequencyOnDayEveryNMonths(
          {required num count, required Object day}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tok'))(
        count,
        other: 'tenpo suno nanpa ${day}, tenpo mun ${count} la ona wan',
      );
  @override
  String schedulesCreated({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tok'))(
        count,
        other: '${count} li lon',
      );
  @override
  String onHrtForDays({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tok'))(
        count,
        other: 'sina kepeken e misikeke HRT lon tenpo suno ${count}',
      );
  @override
  String onHrtForWeeks({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tok'))(
        count,
        other: 'sina kepeken e misikeke HRT lon tenpo esun ${count}',
      );
  @override
  String onHrtForMonths({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tok'))(
        count,
        other: 'sina kepeken e misikeke HRT lon tenpo mun ${count}',
      );
  @override
  String onHrtForYears({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tok'))(
        count,
        other: 'sina kepeken e misikeke HRT lon tenpo sike ${count}',
      );
  @override
  String intakesLoggedCount({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tok'))(
        count,
        other: 'moku ${count} li lon lipu',
      );
  @override
  String remaining({required num count, required Object unit}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tok'))(
        count,
        other: '${unit} ${count} li awen',
      );
  @override
  String syringeRemaining({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tok'))(
        count,
        other: 'ilo palisa ${count} li awen',
      );
  @override
  String wipeRemaining({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tok'))(
        count,
        other: 'len ${count} pi weka jaki li awen',
      );
  @override
  String needleRemaining({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tok'))(
        count,
        other: 'palisa ${count} li awen',
      );
  @override
  String glovesRemaining({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tok'))(
        count,
        other: 'len luka ${count} li awen',
      );
  @override
  String bandageRemaining({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tok'))(
        count,
        other: 'len ${count} pi pakala selo li awen',
      );
  @override
  String administrationRouteUnitPill({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tok'))(
        count,
        other: 'misikeke lili',
      );
  @override
  String administrationRouteUnitPatch({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tok'))(
        count,
        other: 'lipu selo',
      );
  @override
  String administrationRouteUnitPump({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tok'))(
        count,
        other: 'pana pi ilo ko',
      );
  @override
  String administrationRouteUnitSachet({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tok'))(
        count,
        other: 'poki lipu lili',
      );
  @override
  String administrationRouteUnitGram({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tok'))(
        count,
        other: 'mute Gram',
      );
  @override
  String administrationRouteUnitImplant({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tok'))(
        count,
        other: 'ijo lon insa sijelo',
      );
  @override
  String administrationRouteUnitSuppository({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tok'))(
        count,
        other: 'misikeke pi lupa monsi',
      );
  @override
  String administrationRouteUnitSpray({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tok'))(
        count,
        other: 'pana pi telo kon',
      );
}

/// The flat map containing all translations for locale <tok>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsTok {
  dynamic _flatMapFunction(String path) {
    return switch (path) {
      'appTitle' => 'Mona',
      'nav_home' => 'Mona',
      'nav_intakes' => 'moku',
      'nav_levels' => 'nanpa sijelo',
      'nav_supplies' => 'jo',
      'addAnItem' => 'misikeke sin',
      'empty_home' => 'o pana e nasin tenpo lon poki nasin',
      'allDone' => 'ale li pini!',
      'noIntakesDue' => 'o moku ala e misikeke lon suno ni',
      'upcoming' => 'kama',
      'yesterday' => 'tenpo suno pini',
      'tomorrow' => 'tenpo suno kama',
      'goToSettings' => 'o tawa poki nasin',
      'settingsTitle' => 'poki nasin',
      'notifications' => 'pana toki',
      'schedulesAndNotifications' => 'nasin tenpo en pana toki',
      'general' => 'ale',
      'schedules' => 'nasin tenpo',
      'noSchedules' => 'nasin tenpo li lon ala',
      'language' => 'toki',
      'languageFollowDevice' => 'o kepeken e toki ilo',
      'enableNotifications' => 'o open e pana toki',
      'notificationsDisabledTitle' => 'pana toki li lon ala',
      'checkForUpdates' => 'o alasa e sin',
      'updateDialogTitle' => 'sin li lon',
      'addSchedule' => 'o pana e nasin tenpo sin',
      'addScheduleToGetStarted' => 'o pana e nasin tenpo sin la o open.',
      'newSchedule' => 'nasin tenpo sin',
      'days' => 'tenpo suno',
      'startDate' => 'tenpo open',
      'addIntakeTime' => 'o pana e tenpo',
      'editScheduleInfo' => 'o ante e sona pi nasin tenpo',
      'scheduling' => 'nasin tenpo',
      'editSchedule' => 'o ante e nasin tenpo',
      'deleteSchedule' => ({required Object name}) =>
          'o weka ala weka e nasin tenpo ${name}?',
      'addNotification' => 'o pana e pana toki sin',
      'editIntake' => 'o ante e open',
      'date' => 'tenpo',
      'none' => 'ala',
      'supplyItem' => 'ijo jo',
      'deleteIntake' => 'o weka ala weka e open ni?',
      'notes' => 'lipu',
      'microliters' => 'μL',
      'chartBloodTestLevelTooltip' =>
        ({required Object date, required Object level}) => '${date}: ${level}',
      'chartLevelTooltip' => ({required Object date, required Object level}) =>
          '${date}: ${level}',
      'empty_supplies' => 'jo li lon ala. o pana e ijo sin la o open.',
      'allItemsFilter' => 'ale',
      'newItem' => 'ijo sin',
      'adminRoute' => 'nasin pana',
      'concentration' => 'wawa',
      'editItem' => 'o ante e ijo',
      'deleteItem' => ({required Object name}) => 'o weka ala weka e ${name}?',
      'add' => 'o pana e ijo',
      'cancel' => 'o weka',
      'next' => 'o tawa lipu kama',
      'deleteElement' => 'mi o weka ala weka e ijo ni?',
      'irreversibleAction' => 'mi ken ala weka e wile sina ni.',
      'name' => 'nimi',
      'unitMilligram' => 'mg',
      'unitPgPerMl' => 'pg/mL',
      'unitPmolPerL' => 'pmol/L',
      'unitNgPerDl' => 'ng/dL',
      'unitNmolPerL' => 'nmol/L',
      'requiredField' => 'poki ni li wile e nimi',
      'takeAnIntake' => 'moku sin',
      'taken' => 'pini',
      'scheduleFrequencyDaily' => 'suno ale',
      'scheduleFrequencyInterval' => 'sike pi tenpo suno',
      'scheduleFrequencyWeekly' => 'sike pi tenpo esun',
      'scheduleFrequencyMonthly' => 'sike pi tenpo mun',
      'theme' => 'nasin kule',
      'themeGenerate' => 'o kama e kule sin',
      'themeVariant' => 'o wile e kule nasin ni wan',
      'themeContrastStandard' => 'ante lili',
      'themeContrastMedium' => 'ante mute',
      'themeContrastHigh' => 'ante mute a',
      'notificationMedicationReminderTitle' =>
        ({required Object scheduleName}) => 'o moku e ${scheduleName}',
      'notificationMedicationReminderBodyDate' => ({required Object date}) =>
          'sina o ni lon ${date}',
      'notificationMedicationReminderBodyTime' => ({required Object time}) =>
          'sina o ni lon tenpo ${time}',
      'notificationMedicationReminderBodyWeekday' =>
        ({required Object weekday}) => 'sina o ni lon ${weekday}',
      'totalAmount' => 'ale poki la',
      'save' => 'o awen e ni',
      'delete' => 'o weka e ona',
      'injection' => 'palisa li insa e ona lon selo sijelo',
      'oral' => 'uta la mi moku e ona',
      'sublingual' => 'ona li awen lon uta li kama telo',
      'patch' => 'lipu li lon selo sijelo li awen pana e ona',
      'gel' => 'mi pana e ko tawa selo. ona li kama lon insa',
      'transdermalSpray' =>
        'mi pana e telo kon tawa selo. ona li kama lon insa',
      'transdermalDrops' => 'mi pana e telo tawa selo. ona li kama lon insa',
      'placementLeft' => 'poka sijelo nanpa wan',
      'placementRight' => 'poka sijelo nanpa tu',
      'placementLeftThigh' => 'poka noka nanpa wan',
      'placementRightThigh' => 'poka noka nanpa tu',
      'placementRightArm' => 'poka luka nanpa tu',
      'placementLeftArm' => 'poka luka nanpa wan',
      'placementRightButtock' => 'monsi la poka nanpa tu',
      'placementLeftAbdomen' => 'sinpin la poka nanpa wan',
      'placementRightAbdomen' => 'sinpin la poka nanpa tu',
      'applicationSitesDescription' =>
        'ma seme pi sijelo sina la palisa li ken insa e telo',
      'addApplicationSite' => 'ma sijelo sin',
      'noApplicationSitesYet' => 'ma sijelo ala li lon',
      'addSiteToGetStarted' => 'open la o pana e ma sijelo sin.',
      'mustBePositiveNumber' => 'nanpa o lon o suli tawa 0',
      'mustBeBetween1And28' => '1 en 28 la nanpa o lon insa',
      'placementLeftButtock' => 'monsi la poka nanpa wan',
      'customSiteLabel' => 'ma sijelo nimi',
      'asNeeded' => 'lon tenpo wile',
      'lastTaken' => 'tenpo pi moku pini sin',
      'neverTakenYet' => 'li moku ala',
      'scheduleFrequencyDailyDescription' => 'tenpo pi nasin wan la suno ale',
      'scheduleFrequencyIntervalDescription' => 'tenpo suno lili la ona wan',
      'scheduleFrequencyWeeklyDescription' => 'tenpo suno wan pi tenpo esun',
      'scheduleFrequencyMonthlyDescription' =>
        'tenpo mun ale la tenpo suno sama',
      'scheduleFrequencyAsNeeded' => 'lon tenpo wile',
      'scheduleFrequencyAsNeededDescription' => 'nasin tenpo li lon ala',
      'newUpdateAvailable' => 'sin li lon!',
      'enableNotificationsDescription' => 'o pana e toki pi awen sona',
      'anchorToLastIntake' => 'o nanpa sin tan moku pini',
      'anchorToLastIntakeDescription' =>
        'moku kama li lon tenpo sike wan tan moku pini sina',
      'clickToOpenSettings' => 'o luka e ni la poki nasin li open',
      'exactRemindersDisabled' =>
        'tenpo pi pana toki li ken ala lon tenpo ni taso',
      'remindersDelayed' =>
        'pana toki li ken kama lon tenpo lili kama. o luka e ni la poki nasin li open.',
      'medicalSettings' => 'nasin misikeke',
      'themeCustomizeColors' => 'o ante e kule ilo',
      'customThemeEnabled' => 'nasin kule sina',
      'themeContrast' => 'ante kule',
      'autoUpdate' => 'sin li kama kepeken wawa ona',
      'autoUpdateDescription' => 'ilo li open la ona li alasa e sin',
      'checkForUpdatesDescription' =>
        'o alasa e sin kepeken luka sina\nni li kepeken e linja kulupu\n(sona ala li tawa)',
      'appVersion' => ({required Object version}) =>
          'ilo Mona nanpa ${version}',
      'getInvolved' => 'o pali lon kulupu',
      'reportBug' => 'o toki e pakala',
      'reportBugDescription' => 'o pana e lipu pakala lon ilo GitHub',
      'translateApp' => 'o ante toki e ilo',
      'translateAppDescription' =>
        'o pana e pona tawa ante toki pi ilo Mona lon ilo Weblate',
      'missingTranslation' => 'ante toki li lon ala anu seme?',
      'donate' => 'o pana e mani',
      'donateDescription' => 'o pana e pona tawa ilo Mona lon ilo Ko-fi',
      'backupSaved' => 'sona awen li awen',
      'exportFailed' => ({required Object error}) =>
          'mi ken ala pana e sona: ${error}',
      'importDataTitle' => 'o kama jo e sona',
      'importDataSubtitle' => 'o kama jo e sona tan lipu awen JSON',
      'importDataOverwriteWarning' =>
        'ni li weka e sona ale sina li pana e sona tan lipu awen. sina ken ala weka e pali ni. sina wile ala wile?',
      'importConfirm' => 'o kama jo',
      'importSuccessfulTitle' => 'sona li kama pona',
      'importRestartRequired' => 'o open sin e ilo la sona sin li lon.',
      'closeApp' => 'o pini e ilo',
      'importFailed' => ({required Object error}) =>
          'mi ken ala kama jo e sona: ${error}',
      'updates' => 'sin',
      'dataManagement' => 'lawa sona',
      'exportDataTitle' => 'o pana e sona',
      'exportDataSubtitle' => 'o awen e sona sina lon lipu JSON',
      'units' => 'nasin nanpa',
      'updateNoCompatibleApk' => 'sin pona tawa ilo sina li lon ala.',
      'updateAppUpToDate' => 'ilo sina li sin!',
      'updateCheckNetworkError' => 'mi ken ala alasa e sin lon tenpo ni.',
      'updateDialogBody' => (
              {required Object latest, required Object current}) =>
          'nanpa ${latest} li lon! (nanpa pi tenpo ni: ${current})\n\nsin pona tawa ilo sina li ken kama.',
      'updateDownloadAndInstall' => 'o kama jo e sin',
      'updateInstallPermissionRequired' =>
        'sina o ken e ni: ilo li kama jo e sin.',
      'updateDownloadingTitle' => 'sin li kama...',
      'updateFailedOpenInstaller' => ({required Object message}) =>
          'mi ken ala open e ilo pi kama sin: ${message}',
      'updateDownloadFailed' => 'sin li kama ala. o lukin e linja sina.',
      'secretSettings' => 'nasin len',
      'slimeMode' => 'nasin ko',
      'every' => 'sike ale la',
      'dayOfMonth' => 'tenpo suno pi tenpo mun',
      'months' => 'tenpo mun',
      'pickATime' => 'o wile e tenpo',
      'empty_intakes' => 'moku pini li kama lon ni',
      'LevelsCalibration' => 'pona nanpa',
      'LevelsCalibrationDescription' =>
        'o pona e ilo sona kepeken lukin pi telo loje',
      'HrtCounter' => 'tenpo pi misikeke HRT',
      'HrtCounterDescription' =>
        'o pana lukin e tenpo pi misikeke HRT sina e nanpa pi moku ale sina',
      'hrtStartDate' => 'tenpo open pi misikeke HRT',
      'hrtStartDateDefault' => 'tenpo pi moku nanpa wan sina',
      'hrtWidgetPlaceholder' =>
        'o open e ilo Mona la o pana e moku nanpa wan sina',
      'hrtWidgetPreviewSample' => 'sina kepeken e misikeke HRT lon tenpo mun 8',
      'hrtWidgetPreviewIntakeSample' => 'moku 16 li lon lipu',
      'startOfDay' => 'open pi tenpo suno',
      'startOfDayDescription' => ({required Object time}) =>
          'tenpo pi open ala ${time} li tenpo suno pini',
      'chooseSchedule' => 'o wile e nasin tenpo',
      'addSchedulesFirst' => 'o pana e nasin tenpo lon open.',
      'amount' => 'mute',
      'takenAmount' => 'mute moku',
      'wastedAmount' => 'mute weka',
      'addWastedAmount' => 'o pana e mute weka',
      'clear' => 'o weka e nimi',
      'chooseItem' => 'o wile e ijo',
      'noItemsToAdd' => 'ijo li lon ala',
      'injectionSide' => 'poka palisa',
      'takeMedication' => ({required Object scheduleName}) =>
          'o moku e ${scheduleName}',
      'takeIntake' => 'o pana e moku',
      'intakeRecorded' => 'moku li lon lipu',
      'deadSpace' => 'telo awen lon ilo',
      'addDeadSpace' => 'o pana e telo awen lon ilo',
      'suggested' => 'pona tawa sina',
      'deadSpaceStandard' => 'nasin pi jan mute',
      'deadSpaceLowDeadSpaceSyringe' => 'ilo palisa pi telo awen lili',
      'deadSpaceLowDeadSpaceNeedle' => 'palisa pi telo awen lili',
      'deadSpaceFixedNeedle' => 'ilo palisa pi palisa awen',
      'deadSpaceCustom' => 'nasin sina',
      'enterDeadSpace' => 'o pana e nanpa pi telo awen',
      'injectionType' => 'nasin palisa',
      'intramuscular' => 'lon insa pi wawa sijelo',
      'subcutaneous' => 'lon anpa pi selo sijelo',
      'empty_levels' =>
        'o pana e lukin pi telo loje anu palisa pi misikeke Estradiol la o open',
      'bloodTestsTitle' => 'lukin pi telo loje',
      'estradiolLevelsTitle' => 'nanpa pi misikeke Estradiol',
      'week' => 'E',
      'twoWeeks' => 'E 2',
      'threeMonths' => 'M 3',
      'sixMonths' => 'M 6',
      'month' => 'M',
      'year' => 'S',
      'empty_blood_tests' =>
        'lukin pini pi telo loje li kama lon ni. o kepeken e nena pana la o open!',
      'addBloodTest' => 'o pana e lukin pi telo loje',
      'editBloodTest' => 'o ante e lukin pi telo loje',
      'newBloodTest' => 'lukin sin pi telo loje',
      'deleteBloodTest' => 'o weka ala weka e lukin ni pi telo loje?',
      'estradiolLevelLabel' => 'nanpa pi misikeke Estradiol',
      'testosteroneLevelLabel' => 'nanpa pi misikeke Testosterone',
      'bloodTestDateLabel' => 'tenpo lukin',
      'chartNowConcentration' => ({required Object value}) =>
          'tenpo ni la ${value}',
      'dosePerUnitLabel' => ({required Object unit}) => 'mute lon ${unit} wan',
      'usedAmount' => 'mute pini',
      'medicationItemsFilter' => 'misikeke',
      'genericItems' => 'ijo pi kepeken wan',
      'medicationItemType' => 'misikeke',
      'genericItemType' => 'ijo pi kepeken wan',
      'supplyType' => 'kulupu ijo',
      'syringe' => 'ilo palisa',
      'wipe' => 'len pi weka jaki',
      'needle' => 'palisa',
      'gloves' => 'len luka',
      'bandage' => 'len pi pakala selo',
      'syringeType' => 'nasin pi ilo palisa',
      'needleType' => 'nasin palisa',
      'notSpecified' => 'sona ala',
      'syringeTypeStandard' => 'nasin pi jan mute',
      'syringeTypeLowDeadSpace' => 'telo awen lili',
      'syringeTypeFixedNeedle' => 'palisa awen',
      'needleTypeStandard' => 'nasin pi jan mute',
      'needleTypeLowDeadSpace' => 'telo awen lili',
      'ok' => 'pona',
      'molecule' => 'ijo lili pi misikeke',
      'ester' => 'nasin Ester',
      'implant' => 'ijo lon insa sijelo',
      'suppository' => 'misikeke pi lupa monsi',
      'deliveryForm' => 'selo misikeke',
      'deliveryFormPump' => 'ilo pi pana ko',
      'deliveryFormSachet' => 'poki lipu lili',
      'deliveryFormGram' => 'poki ko',
      'valueComparisonEqual' => 'sama',
      'valueComparisonBelow' => 'sama anu lili',
      'valueComparisonAbove' => 'sama anu suli',
      'injectionSideLeft' => 'poka nanpa wan',
      'injectionSideRight' => 'poka nanpa tu',
      'applicationSites' => 'ma sijelo pi pana misikeke',
      'applicationSitesInstructions' =>
        'o lawa e ma sijelo ante sina. ilo li pana e ma tan moku pini sina. o luka awen la sina ken ante e nasin ona.',
      'placementSuggestionPerScheduleTitle' => 'nasin tenpo wan la ma wan',
      'placementSuggestionPerScheduleDescription' =>
        'ma kama li tan moku pini pi nasin tenpo ni taso.',
      'mustBeAtMost' => ({required Object max}) =>
          'nanpa o suli ala tawa ${max}',
      'invalidTotalAmount' => 'mute ale li pakala',
      'cannotExceedTotalCapacity' => 'ona li ken ala suli tawa poki ale',
      'calculatorTickValue' => 'linja wan li seme',
      'calculatorTicks' => 'linja',
      'calculatorMolarMass' => 'suli pi ijo lili',
      'calculatorEnterEstradiol' => 'nanpa sina pi misikeke Estradiol',
      'calculatorEnterTestosterone' => 'nanpa sina pi misikeke Testosterone',
      'levelCalculator' => 'ilo nanpa pi nanpa sijelo',
      'doseConcentration' => 'wawa',
      'decimalSeparator' => 'sitelen pi nanpa lili',
      'decimalPoint' => 'sike lili (0.5)',
      'decimalComma' => 'linja lili (0,5)',
      'levelsWidgetTitle' => 'nanpa pi misikeke Estradiol',
      'levelsWidgetDescription' =>
        'o pana lukin e nanpa pi misikeke Estradiol sina lon poka pi tenpo ni',
      'levelsWidgetPreviewSample' => 'tenpo ni la 182 pg/mL',
      'chartFutureIntake' => '(pali pi tenpo kama)',
      'bloodTestSimulated' => 'nanpa pi ilo nanpa',
      'bloodTestMissingIntakes' =>
        'ilo li kepeken ala ni: pali pi tenpo pini li lon ala',
      'bloodTestNotExact' => 'ilo li kepeken ala ni: nanpa li pona ala',
      'simulateFutureIntake' => 'o sitelen e pali pi tenpo kama',
      'simulateRecurringIntakes' => 'o sitelen sin e pali mute',
      'scheduleFrequencyEveryNDays' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tok'))(
            count,
            other: 'suno ${count} la ona wan',
          ),
      'daysAgoCount' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tok'))(
            count,
            one: '${count} day ago',
            other: 'tan suno ${count}',
          ),
      'inDaysCount' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tok'))(
            count,
            one: 'in ${count} day',
            other: 'lon suno kama ${count}',
          ),
      'scheduleFrequencyOnDayEveryNMonths' => (
              {required num count, required Object day}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tok'))(
            count,
            other: 'tenpo suno nanpa ${day}, tenpo mun ${count} la ona wan',
          ),
      'schedulesCreated' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tok'))(
            count,
            other: '${count} li lon',
          ),
      'onHrtForDays' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tok'))(
            count,
            other: 'sina kepeken e misikeke HRT lon tenpo suno ${count}',
          ),
      'onHrtForWeeks' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tok'))(
            count,
            other: 'sina kepeken e misikeke HRT lon tenpo esun ${count}',
          ),
      'onHrtForMonths' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tok'))(
            count,
            other: 'sina kepeken e misikeke HRT lon tenpo mun ${count}',
          ),
      'onHrtForYears' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tok'))(
            count,
            other: 'sina kepeken e misikeke HRT lon tenpo sike ${count}',
          ),
      'intakesLoggedCount' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tok'))(
            count,
            other: 'moku ${count} li lon lipu',
          ),
      'remaining' => ({required num count, required Object unit}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tok'))(
            count,
            other: '${unit} ${count} li awen',
          ),
      'syringeRemaining' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tok'))(
            count,
            other: 'ilo palisa ${count} li awen',
          ),
      'wipeRemaining' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tok'))(
            count,
            other: 'len ${count} pi weka jaki li awen',
          ),
      'needleRemaining' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tok'))(
            count,
            other: 'palisa ${count} li awen',
          ),
      'glovesRemaining' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tok'))(
            count,
            other: 'len luka ${count} li awen',
          ),
      'bandageRemaining' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tok'))(
            count,
            other: 'len ${count} pi pakala selo li awen',
          ),
      'administrationRouteUnitPill' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tok'))(
            count,
            other: 'misikeke lili',
          ),
      'administrationRouteUnitPatch' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tok'))(
            count,
            other: 'lipu selo',
          ),
      'administrationRouteUnitPump' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tok'))(
            count,
            other: 'pana pi ilo ko',
          ),
      'administrationRouteUnitSachet' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tok'))(
            count,
            other: 'poki lipu lili',
          ),
      'administrationRouteUnitGram' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tok'))(
            count,
            other: 'mute Gram',
          ),
      'administrationRouteUnitImplant' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tok'))(
            count,
            other: 'ijo lon insa sijelo',
          ),
      'administrationRouteUnitSuppository' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tok'))(
            count,
            other: 'misikeke pi lupa monsi',
          ),
      'administrationRouteUnitSpray' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tok'))(
            count,
            other: 'pana pi telo kon',
          ),
      _ => null,
    };
  }
}
