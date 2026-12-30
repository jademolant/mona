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
class TranslationsKmr extends Translations
    with BaseTranslations<AppLocale, Translations> {
  /// You can call this constructor and build your own translation instance of this locale.
  /// Constructing via the enum [AppLocale.build] is preferred.
  TranslationsKmr(
      {Map<String, Node>? overrides,
      PluralResolver? cardinalResolver,
      PluralResolver? ordinalResolver,
      TranslationMetadata<AppLocale, Translations>? meta})
      : assert(overrides == null,
            'Set "translation_overrides: true" in order to enable this feature.'),
        $meta = meta ??
            TranslationMetadata(
              locale: AppLocale.kmr,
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

  /// Metadata for the translations of <kmr>.
  @override
  final TranslationMetadata<AppLocale, Translations> $meta;

  /// Access flat map
  @override
  dynamic operator [](String key) =>
      $meta.getTranslation(key) ?? super.$meta.getTranslation(key);

  late final TranslationsKmr _root = this; // ignore: unused_field

  @override
  TranslationsKmr $copyWith(
          {TranslationMetadata<AppLocale, Translations>? meta}) =>
      TranslationsKmr(meta: meta ?? this.$meta);

  // Translations
  @override
  String get nav_intakes => 'Doz';
  @override
  String get nav_levels => 'Ast';
  @override
  String get nav_supplies => 'Pêdivî';
  @override
  String get takeAnIntake => 'Dozekê tomar bike';
  @override
  String get addAnItem => 'Tiştekî lê zêde bike';
  @override
  String get empty_home =>
      'Bi lêzêdekirina bernameyekê di Mîhengan de dest pê bike';
  @override
  String get allDone => 'Hemû qediya!';
  @override
  String get noIntakesDue => 'Îro tu doz tune';
  @override
  String get upcoming => 'Tên';
  @override
  String get asNeeded => 'Dema pêwîst be';
  @override
  String get taken => 'Hat wergirtin';
  @override
  String get yesterday => 'duh';
  @override
  String get tomorrow => 'sibê';
  @override
  String get lastTaken => 'Wergirtina dawî';
  @override
  String get neverTakenYet => 'Hêj nehatiye wergirtin';
  @override
  String get scheduleFrequencyDaily => 'Rojane';
  @override
  String get scheduleFrequencyDailyDescription =>
      'Her roj, di demên diyarkirî de';
  @override
  String get scheduleFrequencyInterval => 'Navber';
  @override
  String get scheduleFrequencyIntervalDescription => 'Her çend rojan carekê';
  @override
  String get scheduleFrequencyWeekly => 'Heftane';
  @override
  String get scheduleFrequencyWeeklyDescription => 'Hin rojên hefteyê';
  @override
  String get scheduleFrequencyMonthly => 'Mehane';
  @override
  String get scheduleFrequencyMonthlyDescription => 'Her meh di heman rojê de';
  @override
  String get scheduleFrequencyAsNeeded => 'Dema pêwîst be';
  @override
  String get scheduleFrequencyAsNeededDescription => 'Bernameya sabît tune';
  @override
  String get newUpdateAvailable => 'Rojanekirineke nû heye!';
  @override
  String get goToSettings => 'Here Mîhengan';
  @override
  String get settingsTitle => 'Mîheng';
  @override
  String get notifications => 'Agahdarî';
  @override
  String get schedulesAndNotifications => 'Bername û agahdarî';
  @override
  String get general => 'Giştî';
  @override
  String get schedules => 'Bername';
  @override
  String get noSchedules => 'Tu bername tune';
  @override
  String get language => 'Ziman';
  @override
  String get languageFollowDevice => 'Zimanê amûrê bişopîne';
  @override
  String get enableNotifications => 'Agahdariyan çalak bike';
  @override
  String get enableNotificationsDescription => 'Bîranînan bişîne';
  @override
  String get anchorToLastIntake => 'Li gorî doza dawî ji nû ve bihesibîne';
  @override
  String get anchorToLastIntakeDescription =>
      'Doza din navbereke temam piştî wergirtina te ya dawî bi cih dike';
  @override
  String get notificationsDisabledTitle => 'Agahdarî neçalak in';
  @override
  String get clickToOpenSettings => 'Ji bo vekirina mîhengan bitikîne';
  @override
  String get exactRemindersDisabled => 'Demên rast ên bîranînan neçalak in';
  @override
  String get remindersDelayed =>
      'Dibe ku bîranîn hinekî dereng bikevin. Ji bo vekirina mîhengan bitikîne.';
  @override
  String get medicalSettings => 'Mîhengên bijîşkî';
  @override
  String get theme => 'Rûkar';
  @override
  String get themeCustomizeColors => 'Rengên sepanê li gorî xwe biguherîne';
  @override
  String get customThemeEnabled => 'Rûkara taybet';
  @override
  String get themeGenerate => 'Çêbike';
  @override
  String get themeVariant => 'Guhertoya rengan';
  @override
  String get themeContrast => 'Kontrast';
  @override
  String get themeContrastStandard => 'Standard';
  @override
  String get themeContrastMedium => 'Navîn';
  @override
  String get themeContrastHigh => 'Bilind';
  @override
  String get autoUpdate => 'Rojanekirina xweber';
  @override
  String get autoUpdateDescription =>
      'Dema sepan vedibe bi xweber li rojanekirinên nû bigere';
  @override
  String get checkForUpdates => 'Li rojanekirinan bigere';
  @override
  String get checkForUpdatesDescription =>
      'Bi destan li guhertoya dawî bigere\nEv ê te bi Înternetê ve girê bide\n(Tu dane nayê şandin)';
  @override
  String appVersion({required Object version}) => 'Mona guhertoya ${version}';
  @override
  String get getInvolved => 'Beşdar bibe';
  @override
  String get reportBug => 'Çewtiyekê ragihîne';
  @override
  String get reportBugDescription => 'Li ser GitHubê pirsgirêkekê veke';
  @override
  String get translateApp => 'Sepanê wergerîne';
  @override
  String get translateAppDescription =>
      'Ji bo wergerandina Mona li ser Weblate alîkarî bike';
  @override
  String get missingTranslation => 'Wergerek kêm e?';
  @override
  String get donate => 'Bexş bike';
  @override
  String get donateDescription => 'Li ser Ko-fi piştgiriya Mona bike';
  @override
  String get backupSaved => 'Paşgir hat tomarkirin';
  @override
  String exportFailed({required Object error}) =>
      'Derxistin bi ser neket: ${error}';
  @override
  String get importDataTitle => 'Daneyan têxe';
  @override
  String get importDataSubtitle => 'Daneyan ji paşgireke JSON vegerîne';
  @override
  String get importDataOverwriteWarning =>
      'Ev ê hemû daneyên te yên niha bi paşgirê biguherîne. Ev kar nayê vegerandin. Tu dixwazî bidomînî?';
  @override
  String get importConfirm => 'Têxe';
  @override
  String get importSuccessfulTitle => 'Têxistin bi ser ket';
  @override
  String get importRestartRequired =>
      'Ji kerema xwe sepanê ji nû ve dest pê bike da ku daneyên vegerandî bên sepandin.';
  @override
  String get closeApp => 'Sepanê bigire';
  @override
  String importFailed({required Object error}) =>
      'Têxistin bi ser neket: ${error}';
  @override
  String get updates => 'Rojanekirin';
  @override
  String get dataManagement => 'Rêveberiya daneyan';
  @override
  String get exportDataTitle => 'Daneyan derxe';
  @override
  String get exportDataSubtitle => 'Daneyên xwe di pelekî JSON de tomar bike';
  @override
  String get units => 'Yekîne';
  @override
  String get updateNoCompatibleApk =>
      'Ji bo amûra te rojanekirineke lihevhatî nehat dîtin.';
  @override
  String get updateAppUpToDate => 'Sepana te rojane ye!';
  @override
  String get updateCheckNetworkError => 'Niha nikare li rojanekirinan bigere.';
  @override
  String get updateDialogTitle => 'Rojanekirin heye';
  @override
  String updateDialogBody({required Object latest, required Object current}) =>
      'Guhertoya ${latest} heye! (Niha: ${current})\n\nRojanekirineke bi amûra te re lihevhatî ji bo sazkirinê amade ye.';
  @override
  String get updateDownloadAndInstall => 'Daxe û saz bike';
  @override
  String get updateInstallPermissionRequired =>
      'Ji bo sazkirina rojanekirinan destûr pêwîst e.';
  @override
  String get updateDownloadingTitle => 'Rojanekirin tê daxistin...';
  @override
  String updateFailedOpenInstaller({required Object message}) =>
      'Vekirina sazkerê bi ser neket: ${message}';
  @override
  String get updateDownloadFailed =>
      'Daxistin bi ser neket. Ji kerema xwe girêdana xwe kontrol bike.';
  @override
  String get secretSettings => 'Mîhengên veşartî';
  @override
  String get slimeMode => 'Moda slime';
  @override
  String notificationMedicationReminderTitle({required Object scheduleName}) =>
      'Dema wergirtina ${scheduleName} ye';
  @override
  String notificationMedicationReminderBodyDate({required Object date}) =>
      'Ji bo ${date} hatiye plankirin';
  @override
  String notificationMedicationReminderBodyTime({required Object time}) =>
      'Ji bo saet ${time} hatiye plankirin';
  @override
  String notificationMedicationReminderBodyWeekday({required Object weekday}) =>
      'Ji bo ${weekday} hatiye plankirin';
  @override
  String get addSchedule => 'Bernameyekê lê zêde bike';
  @override
  String get addScheduleToGetStarted =>
      'Ji bo destpêkirinê bernameyekê lê zêde bike.';
  @override
  String get newSchedule => 'Bernameya nû';
  @override
  String get every => 'Her';
  @override
  String get days => 'roj';
  @override
  String get dayOfMonth => 'Roja mehê';
  @override
  String get months => 'meh';
  @override
  String get startDate => 'Dîroka destpêkê';
  @override
  String get pickATime => 'Demekê hilbijêre';
  @override
  String get addIntakeTime => 'Demekê lê zêde bike';
  @override
  String get editScheduleInfo => 'Agahiyên bernameyê biguherîne';
  @override
  String get scheduling => 'Plankirin';
  @override
  String get editSchedule => 'Bernameyê biguherîne';
  @override
  String deleteSchedule({required Object name}) => '${name} were jêbirin?';
  @override
  String get addNotification => 'Agahdariyekê lê zêde bike';
  @override
  String get empty_intakes => 'Dozên wergirtî dê li vir xuya bibin';
  @override
  String get LevelsCalibration => 'Kalîbrasyon';
  @override
  String get LevelsCalibrationDescription =>
      'Simulatorê li gorî testên xwînê kalîbre bike';
  @override
  String get HrtCounter => 'Dema li ser HRT';
  @override
  String get HrtCounterDescription =>
      'Nîşan bide ka tu çiqas li ser HRT yî û hemû dozên te';
  @override
  String get hrtStartDate => 'Dîroka destpêka HRT';
  @override
  String get hrtStartDateDefault => 'Dîroka doza te ya yekem';
  @override
  String get hrtWidgetPlaceholder =>
      'Ji bo tomarkirina doza xwe ya yekem Mona veke';
  @override
  String get hrtWidgetPreviewSample => '8 meh in li ser HRT yî';
  @override
  String get hrtWidgetPreviewIntakeSample => '16 doz hatin tomarkirin';
  @override
  String get startOfDay => 'Destpêka rojê';
  @override
  String startOfDayDescription({required Object time}) =>
      'Dema berî ${time} ji roja berê tê hesibandin';
  @override
  String get chooseSchedule => 'Bernameyekê hilbijêre';
  @override
  String get addSchedulesFirst => 'Pêşî bernameyan lê zêde bike.';
  @override
  String get editIntake => 'Dozê biguherîne';
  @override
  String get date => 'Dîrok';
  @override
  String get amount => 'Mîqdar';
  @override
  String get takenAmount => 'Mîqdara wergirtî';
  @override
  String get wastedAmount => 'Mîqdara windabûyî';
  @override
  String get addWastedAmount => 'Mîqdara windabûyî lê zêde bike';
  @override
  String get none => 'Tune';
  @override
  String get clear => 'Paqij bike';
  @override
  String get supplyItem => 'Pêdivî';
  @override
  String get chooseItem => 'Tiştekî hilbijêre';
  @override
  String get noItemsToAdd => 'Tu tişt tune';
  @override
  String get injectionSide => 'Aliyê derziyê';
  @override
  String get deleteIntake => 'Ev doz were jêbirin?';
  @override
  String takeMedication({required Object scheduleName}) =>
      '${scheduleName} werbigire';
  @override
  String get takeIntake => 'Dozê tomar bike';
  @override
  String get intakeRecorded => 'Doz hat tomarkirin';
  @override
  String get deadSpace => 'Valahiya mirî';
  @override
  String get addDeadSpace => 'Valahiya mirî lê zêde bike';
  @override
  String get suggested => 'Pêşniyarkirî';
  @override
  String get deadSpaceStandard => 'Standard';
  @override
  String get deadSpaceLowDeadSpaceSyringe =>
      'Şirînqeya bi valahiya mirî ya kêm';
  @override
  String get deadSpaceLowDeadSpaceNeedle => 'Derziya bi valahiya mirî ya kêm';
  @override
  String get deadSpaceFixedNeedle => 'Şirînqeya bi derziya sabît';
  @override
  String get deadSpaceCustom => 'Taybet';
  @override
  String get enterDeadSpace => 'Valahiya mirî binivîse';
  @override
  String get notes => 'Têbinî';
  @override
  String get injectionType => 'Cureyê derziyê';
  @override
  String get intramuscular => 'Nav-masûlkeyî';
  @override
  String get subcutaneous => 'Bin-çermî';
  @override
  String get empty_levels =>
      'Ji bo destpêkirinê testeke xwînê lê zêde bike an derziyeke estradiolê tomar bike';
  @override
  String get bloodTestsTitle => 'Testên xwînê';
  @override
  String get estradiolLevelsTitle => 'Astên estradiolê';
  @override
  String get week => 'H';
  @override
  String get twoWeeks => '2 H';
  @override
  String get threeMonths => '3 M';
  @override
  String get sixMonths => '6 M';
  @override
  String get month => 'M';
  @override
  String get year => 'S';
  @override
  String get empty_blood_tests =>
      'Testên xwînê yên kirî dê li vir xuya bibin. Bi bişkoka Lê zêde bike dest pê bike!';
  @override
  String get addBloodTest => 'Testeke xwînê lê zêde bike';
  @override
  String get editBloodTest => 'Testa xwînê biguherîne';
  @override
  String get newBloodTest => 'Testa xwînê ya nû';
  @override
  String get deleteBloodTest => 'Ev testa xwînê were jêbirin?';
  @override
  String get estradiolLevelLabel => 'Asta estradiolê';
  @override
  String get testosteroneLevelLabel => 'Asta testosteronê';
  @override
  String get bloodTestDateLabel => 'Dîroka testê';
  @override
  String chartNowConcentration({required Object value}) => 'Niha ${value}';
  @override
  String get empty_supplies =>
      'Tu pêdivî tune. Ji bo destpêkirinê tiştekî lê zêde bike.';
  @override
  String get newItem => 'Tişta nû';
  @override
  String get adminRoute => 'Rêya bikaranînê';
  @override
  String get totalAmount => 'Mîqdara giştî';
  @override
  String get concentration => 'Tîrbûn';
  @override
  String dosePerUnitLabel({required Object unit}) => 'Doz ji bo her ${unit}';
  @override
  String get editItem => 'Tiştê biguherîne';
  @override
  String get usedAmount => 'Mîqdara bikarhatî';
  @override
  String deleteItem({required Object name}) => '${name} were jêbirin?';
  @override
  String get allItemsFilter => 'Hemû';
  @override
  String get medicationItemsFilter => 'Derman';
  @override
  String get genericItems => 'Kelûpelên xerckirinê';
  @override
  String get medicationItemType => 'Derman';
  @override
  String get genericItemType => 'Kelûpelê xerckirinê';
  @override
  String get supplyType => 'Cure';
  @override
  String get syringe => 'Şirînqe';
  @override
  String get wipe => 'Destmalên paqijkirinê';
  @override
  String get needle => 'Derzî';
  @override
  String get gloves => 'Lepik';
  @override
  String get bandage => 'Plaster';
  @override
  String get syringeType => 'Cureyê şirînqeyê';
  @override
  String get needleType => 'Cureyê derziyê';
  @override
  String get notSpecified => 'Nehatiye diyarkirin';
  @override
  String get syringeTypeStandard => 'Standard';
  @override
  String get syringeTypeLowDeadSpace => 'Valahiya mirî ya kêm';
  @override
  String get syringeTypeFixedNeedle => 'Derziya sabît';
  @override
  String get needleTypeStandard => 'Standard';
  @override
  String get needleTypeLowDeadSpace => 'Valahiya mirî ya kêm';
  @override
  String get add => 'Lê zêde bike';
  @override
  String get save => 'Tomar bike';
  @override
  String get cancel => 'Betal bike';
  @override
  String get ok => 'Baş e';
  @override
  String get next => 'Pêş';
  @override
  String get delete => 'Jê bibe';
  @override
  String get deleteElement => 'Ev tişt were jêbirin?';
  @override
  String get irreversibleAction => 'Ev kar nayê vegerandin.';
  @override
  String get name => 'Nav';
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
  String get dihydrotestosterone => 'Dîhîdrotestosteron';
  @override
  String get spironolactone => 'Spîronolakton';
  @override
  String get cyproteroneAcetate => 'Sîproteron asetat';
  @override
  String get leuprorelinAcetate => 'Leuprorelîn asetat';
  @override
  String get bicalutamide => 'Bîkalutamîd';
  @override
  String get decapeptyl => 'Decapeptyl';
  @override
  String get raloxifene => 'Raloksîfen';
  @override
  String get tamoxifen => 'Tamoksîfen';
  @override
  String get finasteride => 'Fînasterîd';
  @override
  String get dutasteride => 'Dutasterîd';
  @override
  String get minoxidil => 'Mînoksîdîl';
  @override
  String get pioglitazone => 'Pîoglîtazon';
  @override
  String get enanthate => 'Enantat';
  @override
  String get valerate => 'Valerat';
  @override
  String get cypionate => 'Sîpîonat';
  @override
  String get undecylate => 'Undesîlat';
  @override
  String get benzoate => 'Benzoat';
  @override
  String get cypionateSuspension => 'Suspansiyona sîpîonatê';
  @override
  String get medicationEstradiolEnanthate => 'Estradiol enantat';
  @override
  String get medicationEstradiolValerate => 'Estradiol valerat';
  @override
  String get medicationEstradiolCypionate => 'Estradiol sîpîonat';
  @override
  String get medicationEstradiolUndecylate => 'Estradiol undesîlat';
  @override
  String get medicationEstradiolBenzoate => 'Estradiol benzoat';
  @override
  String get medicationEstradiolCypionateSuspension =>
      'Suspansiyona estradiol sîpîonatê';
  @override
  String get medicationTestosteroneEnanthate => 'Testosteron enantat';
  @override
  String get medicationTestosteroneValerate => 'Testosteron valerat';
  @override
  String get medicationTestosteroneCypionate => 'Testosteron sîpîonat';
  @override
  String get medicationTestosteroneUndecylate => 'Testosteron undesîlat';
  @override
  String get medicationTestosteroneBenzoate => 'Testosteron benzoat';
  @override
  String get medicationTestosteroneCypionateSuspension =>
      'Suspansiyona testosteron sîpîonatê';
  @override
  String get injection => 'Derzî';
  @override
  String get oral => 'Bi rêya devî';
  @override
  String get sublingual => 'Bin-zimanî';
  @override
  String get patch => 'Pînik';
  @override
  String get gel => 'Jel';
  @override
  String get implant => 'Împlant';
  @override
  String get suppository => 'Fitîl';
  @override
  String get transdermalSpray => 'Sprêya ser çerm';
  @override
  String get transdermalDrops => 'Dilopên ser çerm';
  @override
  String get deliveryForm => 'Şêwe';
  @override
  String get deliveryFormPump => 'Pomp';
  @override
  String get deliveryFormSachet => 'Poşetok';
  @override
  String get deliveryFormGram => 'Tûp';
  @override
  String get valueComparisonEqual => 'Wekhev e bi';
  @override
  String get valueComparisonBelow => 'Wekhev an kêmtir';
  @override
  String get valueComparisonAbove => 'Wekhev an zêdetir';
  @override
  String get injectionSideLeft => 'Çep';
  @override
  String get injectionSideRight => 'Rast';
  @override
  String get placementLeft => 'Aliyê çepê';
  @override
  String get placementRight => 'Aliyê rastê';
  @override
  String get placementLeftThigh => 'Rana çepê';
  @override
  String get placementRightThigh => 'Rana rastê';
  @override
  String get placementLeftArm => 'Milê çepê';
  @override
  String get placementRightArm => 'Milê rastê';
  @override
  String get placementLeftButtock => 'Qûna çepê';
  @override
  String get placementRightButtock => 'Qûna rastê';
  @override
  String get placementLeftAbdomen => 'Aliyê çepê yê zik';
  @override
  String get placementRightAbdomen => 'Aliyê rastê yê zik';
  @override
  String get applicationSites => 'Cihên bikaranînê';
  @override
  String get applicationSitesDescription =>
      'Cihên ku tu di navbera wan de dizivirînî birêve bibe';
  @override
  String get applicationSitesInstructions =>
      'Cihên ku tu di navbera wan de dizivirînî birêve bibe. Cih li gorî dîroka dozên te tên pêşniyarkirin. Ji bo ji nû ve rêzkirinê dirêj bitikîne.';
  @override
  String get addApplicationSite => 'Cih lê zêde bike';
  @override
  String get customSiteLabel => 'Navê cihê taybet';
  @override
  String get noApplicationSitesYet => 'Hêj tu cih tune';
  @override
  String get addSiteToGetStarted =>
      'Ji bo destpêkirinê li jêr cihekî lê zêde bike.';
  @override
  String get placementSuggestionPerScheduleTitle =>
      'Li gorî bernameyê pêşniyar bike';
  @override
  String get placementSuggestionPerScheduleDescription =>
      'Pêşniyara cihê din tenê li ser dîroka vê bernameyê ava bike.';
  @override
  String get requiredField => 'Qada pêwîst';
  @override
  String get mustBePositiveNumber => 'Divê hejmareke pozîtîf be';
  @override
  String get mustBeBetween1And28 => 'Divê di navbera 1 û 28 de be';
  @override
  String mustBeAtMost({required Object max}) => 'Divê herî zêde ${max} be';
  @override
  String get invalidTotalAmount => 'Mîqdara giştî nederbasdar e';
  @override
  String get cannotExceedTotalCapacity =>
      'Nabe ku ji kapasîteya giştî derbas bibe';
  @override
  String get calculatorTickValue => 'Nirxa 1 xêzê';
  @override
  String get calculatorTicks => 'xêz';
  @override
  String get calculatorMolarMass => 'Girseya molar';
  @override
  String get calculatorEnterEstradiol => 'Asta estradiola te';
  @override
  String get calculatorEnterTestosterone => 'Asta testosterona te';
  @override
  String get levelCalculator => 'Hesibkera astan';
  @override
  String get doseConcentration => 'Tîrbûn';
  @override
  String get decimalSeparator => 'Veqetandeka dehekî';
  @override
  String get decimalPoint => 'Xal (0.5)';
  @override
  String get decimalComma => 'Bêhnok (0,5)';
  @override
  String get levelsWidgetTitle => 'Astên estradiolê';
  @override
  String get levelsWidgetDescription =>
      'Asta estradiola te ya texmînkirî li dora niha nîşan dide';
  @override
  String get levelsWidgetPreviewSample => 'Niha 182 pg/mL';
  @override
  String get chartFutureIntake => '(wergirtina pêşerojê)';
  @override
  String get bloodTestSimulated => 'Simulekirî';
  @override
  String get bloodTestMissingIntakes =>
      'Ji bo kalîbrasyonê nayê bikaranîn: wergirtinên berê kêm in';
  @override
  String get bloodTestNotExact =>
      'Ji bo kalîbrasyonê nayê bikaranîn: ast ne rast e';
  @override
  String get simulateFutureIntake => 'Wergirtina pêşerojê simule bike';
  @override
  String get simulateRecurringIntakes => 'Bi dubarekirî simule bike';
  @override
  String daysAgoCount({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('kmr'))(
        count,
        one: '${count} roj berê',
        other: '${count} roj berê',
      );
  @override
  String inDaysCount({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('kmr'))(
        count,
        one: 'piştî ${count} rojê',
        other: 'piştî ${count} rojan',
      );
  @override
  String scheduleFrequencyEveryNDays({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('kmr'))(
        count,
        one: 'Her roj',
        other: 'Her ${count} rojan carekê',
      );
  @override
  String scheduleFrequencyOnDayEveryNMonths(
          {required num count, required Object day}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('kmr'))(
        count,
        one: 'Roja ${day}, her meh',
        other: 'Roja ${day}, her ${count} mehan carekê',
      );
  @override
  String schedulesCreated({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('kmr'))(
        count,
        one: '${count} hat çêkirin',
        other: '${count} hatin çêkirin',
      );
  @override
  String onHrtForDays({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('kmr'))(
        count,
        one: '1 roj e li ser HRT yî',
        other: '${count} roj in li ser HRT yî',
      );
  @override
  String onHrtForWeeks({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('kmr'))(
        count,
        one: '1 hefte ye li ser HRT yî',
        other: '${count} hefte ne li ser HRT yî',
      );
  @override
  String onHrtForMonths({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('kmr'))(
        count,
        one: '1 meh e li ser HRT yî',
        other: '${count} meh in li ser HRT yî',
      );
  @override
  String onHrtForYears({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('kmr'))(
        count,
        one: '1 sal e li ser HRT yî',
        other: '${count} sal in li ser HRT yî',
      );
  @override
  String intakesLoggedCount({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('kmr'))(
        count,
        one: '1 doz hat tomarkirin',
        other: '${count} doz hatin tomarkirin',
      );
  @override
  String remaining({required num count, required Object unit}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('kmr'))(
        count,
        one: '${count} ${unit} maye',
        other: '${count} ${unit} mane',
      );
  @override
  String syringeRemaining({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('kmr'))(
        count,
        one: '1 şirînqe maye',
        other: '${count} şirînqe mane',
      );
  @override
  String wipeRemaining({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('kmr'))(
        count,
        one: '1 destmala paqijkirinê maye',
        other: '${count} destmalên paqijkirinê mane',
      );
  @override
  String needleRemaining({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('kmr'))(
        count,
        one: '1 derzî maye',
        other: '${count} derzî mane',
      );
  @override
  String glovesRemaining({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('kmr'))(
        count,
        one: '1 lepik maye',
        other: '${count} lepik mane',
      );
  @override
  String bandageRemaining({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('kmr'))(
        count,
        one: '1 plaster maye',
        other: '${count} plaster mane',
      );
  @override
  String administrationRouteUnitPill({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('kmr'))(
        count,
        one: 'heb',
        other: 'heb',
      );
  @override
  String administrationRouteUnitPatch({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('kmr'))(
        count,
        one: 'pînik',
        other: 'pînik',
      );
  @override
  String administrationRouteUnitPump({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('kmr'))(
        count,
        one: 'pomp',
        other: 'pomp',
      );
  @override
  String administrationRouteUnitSachet({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('kmr'))(
        count,
        one: 'poşetok',
        other: 'poşetok',
      );
  @override
  String administrationRouteUnitGram({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('kmr'))(
        count,
        one: 'gram',
        other: 'gram',
      );
  @override
  String administrationRouteUnitImplant({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('kmr'))(
        count,
        one: 'împlant',
        other: 'împlant',
      );
  @override
  String administrationRouteUnitSuppository({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('kmr'))(
        count,
        one: 'fitîl',
        other: 'fitîl',
      );
  @override
  String administrationRouteUnitSpray({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('kmr'))(
        count,
        one: 'pif',
        other: 'pif',
      );
}

/// The flat map containing all translations for locale <kmr>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsKmr {
  dynamic _flatMapFunction(String path) {
    return switch (path) {
      'nav_intakes' => 'Doz',
      'nav_levels' => 'Ast',
      'nav_supplies' => 'Pêdivî',
      'takeAnIntake' => 'Dozekê tomar bike',
      'addAnItem' => 'Tiştekî lê zêde bike',
      'empty_home' => 'Bi lêzêdekirina bernameyekê di Mîhengan de dest pê bike',
      'allDone' => 'Hemû qediya!',
      'noIntakesDue' => 'Îro tu doz tune',
      'upcoming' => 'Tên',
      'asNeeded' => 'Dema pêwîst be',
      'taken' => 'Hat wergirtin',
      'yesterday' => 'duh',
      'tomorrow' => 'sibê',
      'lastTaken' => 'Wergirtina dawî',
      'neverTakenYet' => 'Hêj nehatiye wergirtin',
      'scheduleFrequencyDaily' => 'Rojane',
      'scheduleFrequencyDailyDescription' => 'Her roj, di demên diyarkirî de',
      'scheduleFrequencyInterval' => 'Navber',
      'scheduleFrequencyIntervalDescription' => 'Her çend rojan carekê',
      'scheduleFrequencyWeekly' => 'Heftane',
      'scheduleFrequencyWeeklyDescription' => 'Hin rojên hefteyê',
      'scheduleFrequencyMonthly' => 'Mehane',
      'scheduleFrequencyMonthlyDescription' => 'Her meh di heman rojê de',
      'scheduleFrequencyAsNeeded' => 'Dema pêwîst be',
      'scheduleFrequencyAsNeededDescription' => 'Bernameya sabît tune',
      'newUpdateAvailable' => 'Rojanekirineke nû heye!',
      'goToSettings' => 'Here Mîhengan',
      'settingsTitle' => 'Mîheng',
      'notifications' => 'Agahdarî',
      'schedulesAndNotifications' => 'Bername û agahdarî',
      'general' => 'Giştî',
      'schedules' => 'Bername',
      'noSchedules' => 'Tu bername tune',
      'language' => 'Ziman',
      'languageFollowDevice' => 'Zimanê amûrê bişopîne',
      'enableNotifications' => 'Agahdariyan çalak bike',
      'enableNotificationsDescription' => 'Bîranînan bişîne',
      'anchorToLastIntake' => 'Li gorî doza dawî ji nû ve bihesibîne',
      'anchorToLastIntakeDescription' =>
        'Doza din navbereke temam piştî wergirtina te ya dawî bi cih dike',
      'notificationsDisabledTitle' => 'Agahdarî neçalak in',
      'clickToOpenSettings' => 'Ji bo vekirina mîhengan bitikîne',
      'exactRemindersDisabled' => 'Demên rast ên bîranînan neçalak in',
      'remindersDelayed' =>
        'Dibe ku bîranîn hinekî dereng bikevin. Ji bo vekirina mîhengan bitikîne.',
      'medicalSettings' => 'Mîhengên bijîşkî',
      'theme' => 'Rûkar',
      'themeCustomizeColors' => 'Rengên sepanê li gorî xwe biguherîne',
      'customThemeEnabled' => 'Rûkara taybet',
      'themeGenerate' => 'Çêbike',
      'themeVariant' => 'Guhertoya rengan',
      'themeContrast' => 'Kontrast',
      'themeContrastStandard' => 'Standard',
      'themeContrastMedium' => 'Navîn',
      'themeContrastHigh' => 'Bilind',
      'autoUpdate' => 'Rojanekirina xweber',
      'autoUpdateDescription' =>
        'Dema sepan vedibe bi xweber li rojanekirinên nû bigere',
      'checkForUpdates' => 'Li rojanekirinan bigere',
      'checkForUpdatesDescription' =>
        'Bi destan li guhertoya dawî bigere\nEv ê te bi Înternetê ve girê bide\n(Tu dane nayê şandin)',
      'appVersion' => ({required Object version}) =>
          'Mona guhertoya ${version}',
      'getInvolved' => 'Beşdar bibe',
      'reportBug' => 'Çewtiyekê ragihîne',
      'reportBugDescription' => 'Li ser GitHubê pirsgirêkekê veke',
      'translateApp' => 'Sepanê wergerîne',
      'translateAppDescription' =>
        'Ji bo wergerandina Mona li ser Weblate alîkarî bike',
      'missingTranslation' => 'Wergerek kêm e?',
      'donate' => 'Bexş bike',
      'donateDescription' => 'Li ser Ko-fi piştgiriya Mona bike',
      'backupSaved' => 'Paşgir hat tomarkirin',
      'exportFailed' => ({required Object error}) =>
          'Derxistin bi ser neket: ${error}',
      'importDataTitle' => 'Daneyan têxe',
      'importDataSubtitle' => 'Daneyan ji paşgireke JSON vegerîne',
      'importDataOverwriteWarning' =>
        'Ev ê hemû daneyên te yên niha bi paşgirê biguherîne. Ev kar nayê vegerandin. Tu dixwazî bidomînî?',
      'importConfirm' => 'Têxe',
      'importSuccessfulTitle' => 'Têxistin bi ser ket',
      'importRestartRequired' =>
        'Ji kerema xwe sepanê ji nû ve dest pê bike da ku daneyên vegerandî bên sepandin.',
      'closeApp' => 'Sepanê bigire',
      'importFailed' => ({required Object error}) =>
          'Têxistin bi ser neket: ${error}',
      'updates' => 'Rojanekirin',
      'dataManagement' => 'Rêveberiya daneyan',
      'exportDataTitle' => 'Daneyan derxe',
      'exportDataSubtitle' => 'Daneyên xwe di pelekî JSON de tomar bike',
      'units' => 'Yekîne',
      'updateNoCompatibleApk' =>
        'Ji bo amûra te rojanekirineke lihevhatî nehat dîtin.',
      'updateAppUpToDate' => 'Sepana te rojane ye!',
      'updateCheckNetworkError' => 'Niha nikare li rojanekirinan bigere.',
      'updateDialogTitle' => 'Rojanekirin heye',
      'updateDialogBody' => (
              {required Object latest, required Object current}) =>
          'Guhertoya ${latest} heye! (Niha: ${current})\n\nRojanekirineke bi amûra te re lihevhatî ji bo sazkirinê amade ye.',
      'updateDownloadAndInstall' => 'Daxe û saz bike',
      'updateInstallPermissionRequired' =>
        'Ji bo sazkirina rojanekirinan destûr pêwîst e.',
      'updateDownloadingTitle' => 'Rojanekirin tê daxistin...',
      'updateFailedOpenInstaller' => ({required Object message}) =>
          'Vekirina sazkerê bi ser neket: ${message}',
      'updateDownloadFailed' =>
        'Daxistin bi ser neket. Ji kerema xwe girêdana xwe kontrol bike.',
      'secretSettings' => 'Mîhengên veşartî',
      'slimeMode' => 'Moda slime',
      'notificationMedicationReminderTitle' => (
              {required Object scheduleName}) =>
          'Dema wergirtina ${scheduleName} ye',
      'notificationMedicationReminderBodyDate' => ({required Object date}) =>
          'Ji bo ${date} hatiye plankirin',
      'notificationMedicationReminderBodyTime' => ({required Object time}) =>
          'Ji bo saet ${time} hatiye plankirin',
      'notificationMedicationReminderBodyWeekday' =>
        ({required Object weekday}) => 'Ji bo ${weekday} hatiye plankirin',
      'addSchedule' => 'Bernameyekê lê zêde bike',
      'addScheduleToGetStarted' =>
        'Ji bo destpêkirinê bernameyekê lê zêde bike.',
      'newSchedule' => 'Bernameya nû',
      'every' => 'Her',
      'days' => 'roj',
      'dayOfMonth' => 'Roja mehê',
      'months' => 'meh',
      'startDate' => 'Dîroka destpêkê',
      'pickATime' => 'Demekê hilbijêre',
      'addIntakeTime' => 'Demekê lê zêde bike',
      'editScheduleInfo' => 'Agahiyên bernameyê biguherîne',
      'scheduling' => 'Plankirin',
      'editSchedule' => 'Bernameyê biguherîne',
      'deleteSchedule' => ({required Object name}) => '${name} were jêbirin?',
      'addNotification' => 'Agahdariyekê lê zêde bike',
      'empty_intakes' => 'Dozên wergirtî dê li vir xuya bibin',
      'LevelsCalibration' => 'Kalîbrasyon',
      'LevelsCalibrationDescription' =>
        'Simulatorê li gorî testên xwînê kalîbre bike',
      'HrtCounter' => 'Dema li ser HRT',
      'HrtCounterDescription' =>
        'Nîşan bide ka tu çiqas li ser HRT yî û hemû dozên te',
      'hrtStartDate' => 'Dîroka destpêka HRT',
      'hrtStartDateDefault' => 'Dîroka doza te ya yekem',
      'hrtWidgetPlaceholder' => 'Ji bo tomarkirina doza xwe ya yekem Mona veke',
      'hrtWidgetPreviewSample' => '8 meh in li ser HRT yî',
      'hrtWidgetPreviewIntakeSample' => '16 doz hatin tomarkirin',
      'startOfDay' => 'Destpêka rojê',
      'startOfDayDescription' => ({required Object time}) =>
          'Dema berî ${time} ji roja berê tê hesibandin',
      'chooseSchedule' => 'Bernameyekê hilbijêre',
      'addSchedulesFirst' => 'Pêşî bernameyan lê zêde bike.',
      'editIntake' => 'Dozê biguherîne',
      'date' => 'Dîrok',
      'amount' => 'Mîqdar',
      'takenAmount' => 'Mîqdara wergirtî',
      'wastedAmount' => 'Mîqdara windabûyî',
      'addWastedAmount' => 'Mîqdara windabûyî lê zêde bike',
      'none' => 'Tune',
      'clear' => 'Paqij bike',
      'supplyItem' => 'Pêdivî',
      'chooseItem' => 'Tiştekî hilbijêre',
      'noItemsToAdd' => 'Tu tişt tune',
      'injectionSide' => 'Aliyê derziyê',
      'deleteIntake' => 'Ev doz were jêbirin?',
      'takeMedication' => ({required Object scheduleName}) =>
          '${scheduleName} werbigire',
      'takeIntake' => 'Dozê tomar bike',
      'intakeRecorded' => 'Doz hat tomarkirin',
      'deadSpace' => 'Valahiya mirî',
      'addDeadSpace' => 'Valahiya mirî lê zêde bike',
      'suggested' => 'Pêşniyarkirî',
      'deadSpaceStandard' => 'Standard',
      'deadSpaceLowDeadSpaceSyringe' => 'Şirînqeya bi valahiya mirî ya kêm',
      'deadSpaceLowDeadSpaceNeedle' => 'Derziya bi valahiya mirî ya kêm',
      'deadSpaceFixedNeedle' => 'Şirînqeya bi derziya sabît',
      'deadSpaceCustom' => 'Taybet',
      'enterDeadSpace' => 'Valahiya mirî binivîse',
      'notes' => 'Têbinî',
      'injectionType' => 'Cureyê derziyê',
      'intramuscular' => 'Nav-masûlkeyî',
      'subcutaneous' => 'Bin-çermî',
      'empty_levels' =>
        'Ji bo destpêkirinê testeke xwînê lê zêde bike an derziyeke estradiolê tomar bike',
      'bloodTestsTitle' => 'Testên xwînê',
      'estradiolLevelsTitle' => 'Astên estradiolê',
      'week' => 'H',
      'twoWeeks' => '2 H',
      'threeMonths' => '3 M',
      'sixMonths' => '6 M',
      'month' => 'M',
      'year' => 'S',
      'empty_blood_tests' =>
        'Testên xwînê yên kirî dê li vir xuya bibin. Bi bişkoka Lê zêde bike dest pê bike!',
      'addBloodTest' => 'Testeke xwînê lê zêde bike',
      'editBloodTest' => 'Testa xwînê biguherîne',
      'newBloodTest' => 'Testa xwînê ya nû',
      'deleteBloodTest' => 'Ev testa xwînê were jêbirin?',
      'estradiolLevelLabel' => 'Asta estradiolê',
      'testosteroneLevelLabel' => 'Asta testosteronê',
      'bloodTestDateLabel' => 'Dîroka testê',
      'chartNowConcentration' => ({required Object value}) => 'Niha ${value}',
      'empty_supplies' =>
        'Tu pêdivî tune. Ji bo destpêkirinê tiştekî lê zêde bike.',
      'newItem' => 'Tişta nû',
      'adminRoute' => 'Rêya bikaranînê',
      'totalAmount' => 'Mîqdara giştî',
      'concentration' => 'Tîrbûn',
      'dosePerUnitLabel' => ({required Object unit}) => 'Doz ji bo her ${unit}',
      'editItem' => 'Tiştê biguherîne',
      'usedAmount' => 'Mîqdara bikarhatî',
      'deleteItem' => ({required Object name}) => '${name} were jêbirin?',
      'allItemsFilter' => 'Hemû',
      'medicationItemsFilter' => 'Derman',
      'genericItems' => 'Kelûpelên xerckirinê',
      'medicationItemType' => 'Derman',
      'genericItemType' => 'Kelûpelê xerckirinê',
      'supplyType' => 'Cure',
      'syringe' => 'Şirînqe',
      'wipe' => 'Destmalên paqijkirinê',
      'needle' => 'Derzî',
      'gloves' => 'Lepik',
      'bandage' => 'Plaster',
      'syringeType' => 'Cureyê şirînqeyê',
      'needleType' => 'Cureyê derziyê',
      'notSpecified' => 'Nehatiye diyarkirin',
      'syringeTypeStandard' => 'Standard',
      'syringeTypeLowDeadSpace' => 'Valahiya mirî ya kêm',
      'syringeTypeFixedNeedle' => 'Derziya sabît',
      'needleTypeStandard' => 'Standard',
      'needleTypeLowDeadSpace' => 'Valahiya mirî ya kêm',
      'add' => 'Lê zêde bike',
      'save' => 'Tomar bike',
      'cancel' => 'Betal bike',
      'ok' => 'Baş e',
      'next' => 'Pêş',
      'delete' => 'Jê bibe',
      'deleteElement' => 'Ev tişt were jêbirin?',
      'irreversibleAction' => 'Ev kar nayê vegerandin.',
      'name' => 'Nav',
      'molecule' => 'Molekul',
      'ester' => 'Ester',
      'estradiol' => 'Estradiol',
      'progesterone' => 'Progesteron',
      'testosterone' => 'Testosteron',
      'nandrolone' => 'Nandrolon',
      'dihydrotestosterone' => 'Dîhîdrotestosteron',
      'spironolactone' => 'Spîronolakton',
      'cyproteroneAcetate' => 'Sîproteron asetat',
      'leuprorelinAcetate' => 'Leuprorelîn asetat',
      'bicalutamide' => 'Bîkalutamîd',
      'decapeptyl' => 'Decapeptyl',
      'raloxifene' => 'Raloksîfen',
      'tamoxifen' => 'Tamoksîfen',
      'finasteride' => 'Fînasterîd',
      'dutasteride' => 'Dutasterîd',
      'minoxidil' => 'Mînoksîdîl',
      'pioglitazone' => 'Pîoglîtazon',
      'enanthate' => 'Enantat',
      'valerate' => 'Valerat',
      'cypionate' => 'Sîpîonat',
      'undecylate' => 'Undesîlat',
      'benzoate' => 'Benzoat',
      'cypionateSuspension' => 'Suspansiyona sîpîonatê',
      'medicationEstradiolEnanthate' => 'Estradiol enantat',
      'medicationEstradiolValerate' => 'Estradiol valerat',
      'medicationEstradiolCypionate' => 'Estradiol sîpîonat',
      'medicationEstradiolUndecylate' => 'Estradiol undesîlat',
      'medicationEstradiolBenzoate' => 'Estradiol benzoat',
      'medicationEstradiolCypionateSuspension' =>
        'Suspansiyona estradiol sîpîonatê',
      'medicationTestosteroneEnanthate' => 'Testosteron enantat',
      'medicationTestosteroneValerate' => 'Testosteron valerat',
      'medicationTestosteroneCypionate' => 'Testosteron sîpîonat',
      'medicationTestosteroneUndecylate' => 'Testosteron undesîlat',
      'medicationTestosteroneBenzoate' => 'Testosteron benzoat',
      'medicationTestosteroneCypionateSuspension' =>
        'Suspansiyona testosteron sîpîonatê',
      'injection' => 'Derzî',
      'oral' => 'Bi rêya devî',
      'sublingual' => 'Bin-zimanî',
      'patch' => 'Pînik',
      'gel' => 'Jel',
      'implant' => 'Împlant',
      'suppository' => 'Fitîl',
      'transdermalSpray' => 'Sprêya ser çerm',
      'transdermalDrops' => 'Dilopên ser çerm',
      'deliveryForm' => 'Şêwe',
      'deliveryFormPump' => 'Pomp',
      'deliveryFormSachet' => 'Poşetok',
      'deliveryFormGram' => 'Tûp',
      'valueComparisonEqual' => 'Wekhev e bi',
      'valueComparisonBelow' => 'Wekhev an kêmtir',
      'valueComparisonAbove' => 'Wekhev an zêdetir',
      'injectionSideLeft' => 'Çep',
      'injectionSideRight' => 'Rast',
      'placementLeft' => 'Aliyê çepê',
      'placementRight' => 'Aliyê rastê',
      'placementLeftThigh' => 'Rana çepê',
      'placementRightThigh' => 'Rana rastê',
      'placementLeftArm' => 'Milê çepê',
      'placementRightArm' => 'Milê rastê',
      'placementLeftButtock' => 'Qûna çepê',
      'placementRightButtock' => 'Qûna rastê',
      'placementLeftAbdomen' => 'Aliyê çepê yê zik',
      'placementRightAbdomen' => 'Aliyê rastê yê zik',
      'applicationSites' => 'Cihên bikaranînê',
      'applicationSitesDescription' =>
        'Cihên ku tu di navbera wan de dizivirînî birêve bibe',
      'applicationSitesInstructions' =>
        'Cihên ku tu di navbera wan de dizivirînî birêve bibe. Cih li gorî dîroka dozên te tên pêşniyarkirin. Ji bo ji nû ve rêzkirinê dirêj bitikîne.',
      'addApplicationSite' => 'Cih lê zêde bike',
      'customSiteLabel' => 'Navê cihê taybet',
      'noApplicationSitesYet' => 'Hêj tu cih tune',
      'addSiteToGetStarted' => 'Ji bo destpêkirinê li jêr cihekî lê zêde bike.',
      'placementSuggestionPerScheduleTitle' =>
        'Li gorî bernameyê pêşniyar bike',
      'placementSuggestionPerScheduleDescription' =>
        'Pêşniyara cihê din tenê li ser dîroka vê bernameyê ava bike.',
      'requiredField' => 'Qada pêwîst',
      'mustBePositiveNumber' => 'Divê hejmareke pozîtîf be',
      'mustBeBetween1And28' => 'Divê di navbera 1 û 28 de be',
      'mustBeAtMost' => ({required Object max}) => 'Divê herî zêde ${max} be',
      'invalidTotalAmount' => 'Mîqdara giştî nederbasdar e',
      'cannotExceedTotalCapacity' => 'Nabe ku ji kapasîteya giştî derbas bibe',
      'calculatorTickValue' => 'Nirxa 1 xêzê',
      'calculatorTicks' => 'xêz',
      'calculatorMolarMass' => 'Girseya molar',
      'calculatorEnterEstradiol' => 'Asta estradiola te',
      'calculatorEnterTestosterone' => 'Asta testosterona te',
      'levelCalculator' => 'Hesibkera astan',
      'doseConcentration' => 'Tîrbûn',
      'decimalSeparator' => 'Veqetandeka dehekî',
      'decimalPoint' => 'Xal (0.5)',
      'decimalComma' => 'Bêhnok (0,5)',
      'levelsWidgetTitle' => 'Astên estradiolê',
      'levelsWidgetDescription' =>
        'Asta estradiola te ya texmînkirî li dora niha nîşan dide',
      'levelsWidgetPreviewSample' => 'Niha 182 pg/mL',
      'chartFutureIntake' => '(wergirtina pêşerojê)',
      'bloodTestSimulated' => 'Simulekirî',
      'bloodTestMissingIntakes' =>
        'Ji bo kalîbrasyonê nayê bikaranîn: wergirtinên berê kêm in',
      'bloodTestNotExact' => 'Ji bo kalîbrasyonê nayê bikaranîn: ast ne rast e',
      'simulateFutureIntake' => 'Wergirtina pêşerojê simule bike',
      'simulateRecurringIntakes' => 'Bi dubarekirî simule bike',
      'daysAgoCount' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('kmr'))(
            count,
            one: '${count} roj berê',
            other: '${count} roj berê',
          ),
      'inDaysCount' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('kmr'))(
            count,
            one: 'piştî ${count} rojê',
            other: 'piştî ${count} rojan',
          ),
      'scheduleFrequencyEveryNDays' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('kmr'))(
            count,
            one: 'Her roj',
            other: 'Her ${count} rojan carekê',
          ),
      'scheduleFrequencyOnDayEveryNMonths' => (
              {required num count, required Object day}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('kmr'))(
            count,
            one: 'Roja ${day}, her meh',
            other: 'Roja ${day}, her ${count} mehan carekê',
          ),
      'schedulesCreated' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('kmr'))(
            count,
            one: '${count} hat çêkirin',
            other: '${count} hatin çêkirin',
          ),
      'onHrtForDays' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('kmr'))(
            count,
            one: '1 roj e li ser HRT yî',
            other: '${count} roj in li ser HRT yî',
          ),
      'onHrtForWeeks' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('kmr'))(
            count,
            one: '1 hefte ye li ser HRT yî',
            other: '${count} hefte ne li ser HRT yî',
          ),
      'onHrtForMonths' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('kmr'))(
            count,
            one: '1 meh e li ser HRT yî',
            other: '${count} meh in li ser HRT yî',
          ),
      'onHrtForYears' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('kmr'))(
            count,
            one: '1 sal e li ser HRT yî',
            other: '${count} sal in li ser HRT yî',
          ),
      'intakesLoggedCount' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('kmr'))(
            count,
            one: '1 doz hat tomarkirin',
            other: '${count} doz hatin tomarkirin',
          ),
      'remaining' => ({required num count, required Object unit}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('kmr'))(
            count,
            one: '${count} ${unit} maye',
            other: '${count} ${unit} mane',
          ),
      'syringeRemaining' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('kmr'))(
            count,
            one: '1 şirînqe maye',
            other: '${count} şirînqe mane',
          ),
      'wipeRemaining' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('kmr'))(
            count,
            one: '1 destmala paqijkirinê maye',
            other: '${count} destmalên paqijkirinê mane',
          ),
      'needleRemaining' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('kmr'))(
            count,
            one: '1 derzî maye',
            other: '${count} derzî mane',
          ),
      'glovesRemaining' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('kmr'))(
            count,
            one: '1 lepik maye',
            other: '${count} lepik mane',
          ),
      'bandageRemaining' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('kmr'))(
            count,
            one: '1 plaster maye',
            other: '${count} plaster mane',
          ),
      'administrationRouteUnitPill' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('kmr'))(
            count,
            one: 'heb',
            other: 'heb',
          ),
      'administrationRouteUnitPatch' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('kmr'))(
            count,
            one: 'pînik',
            other: 'pînik',
          ),
      'administrationRouteUnitPump' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('kmr'))(
            count,
            one: 'pomp',
            other: 'pomp',
          ),
      'administrationRouteUnitSachet' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('kmr'))(
            count,
            one: 'poşetok',
            other: 'poşetok',
          ),
      'administrationRouteUnitGram' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('kmr'))(
            count,
            one: 'gram',
            other: 'gram',
          ),
      'administrationRouteUnitImplant' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('kmr'))(
            count,
            one: 'împlant',
            other: 'împlant',
          ),
      'administrationRouteUnitSuppository' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('kmr'))(
            count,
            one: 'fitîl',
            other: 'fitîl',
          ),
      'administrationRouteUnitSpray' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('kmr'))(
            count,
            one: 'pif',
            other: 'pif',
          ),
      _ => null,
    };
  }
}
