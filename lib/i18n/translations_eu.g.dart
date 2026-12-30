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
class TranslationsEu extends Translations
    with BaseTranslations<AppLocale, Translations> {
  /// You can call this constructor and build your own translation instance of this locale.
  /// Constructing via the enum [AppLocale.build] is preferred.
  TranslationsEu(
      {Map<String, Node>? overrides,
      PluralResolver? cardinalResolver,
      PluralResolver? ordinalResolver,
      TranslationMetadata<AppLocale, Translations>? meta})
      : assert(overrides == null,
            'Set "translation_overrides: true" in order to enable this feature.'),
        $meta = meta ??
            TranslationMetadata(
              locale: AppLocale.eu,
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

  /// Metadata for the translations of <eu>.
  @override
  final TranslationMetadata<AppLocale, Translations> $meta;

  /// Access flat map
  @override
  dynamic operator [](String key) =>
      $meta.getTranslation(key) ?? super.$meta.getTranslation(key);

  late final TranslationsEu _root = this; // ignore: unused_field

  @override
  TranslationsEu $copyWith(
          {TranslationMetadata<AppLocale, Translations>? meta}) =>
      TranslationsEu(meta: meta ?? this.$meta);

  // Translations
  @override
  String get nav_intakes => 'Hartualdiak';
  @override
  String get nav_levels => 'Mailak';
  @override
  String get nav_supplies => 'Hornidurak';
  @override
  String get takeAnIntake => 'Hartualdi bat erregistratu';
  @override
  String get addAnItem => 'Gehitu elementu bat';
  @override
  String get empty_home => 'Hasteko, gehitu egutegi bat Ezarpenetan';
  @override
  String get allDone => 'Dena eginda!';
  @override
  String get noIntakesDue => 'Gaur ez dago hartualdirik';
  @override
  String get upcoming => 'Laster';
  @override
  String get asNeeded => 'Behar denean';
  @override
  String get taken => 'Hartuta';
  @override
  String get yesterday => 'atzo';
  @override
  String get tomorrow => 'bihar';
  @override
  String get lastTaken => 'Azken hartualdia';
  @override
  String get neverTakenYet => 'Oraindik hartu gabe';
  @override
  String get scheduleFrequencyDaily => 'Egunero';
  @override
  String get scheduleFrequencyDailyDescription => 'Egunero, ordu jakinetan';
  @override
  String get scheduleFrequencyInterval => 'Tartea';
  @override
  String get scheduleFrequencyIntervalDescription =>
      'Egun gutxi batzuetan behin';
  @override
  String get scheduleFrequencyWeekly => 'Astero';
  @override
  String get scheduleFrequencyWeeklyDescription =>
      'Asteko egun jakin batzuetan';
  @override
  String get scheduleFrequencyMonthly => 'Hilero';
  @override
  String get scheduleFrequencyMonthlyDescription => 'Hilero egun berean';
  @override
  String get scheduleFrequencyAsNeeded => 'Behar denean';
  @override
  String get scheduleFrequencyAsNeededDescription => 'Egutegi finkorik gabe';
  @override
  String get newUpdateAvailable => 'Eguneratze berri bat dago eskuragarri!';
  @override
  String get goToSettings => 'Joan Ezarpenetara';
  @override
  String get settingsTitle => 'Ezarpenak';
  @override
  String get notifications => 'Jakinarazpenak';
  @override
  String get schedulesAndNotifications => 'Egutegiak eta jakinarazpenak';
  @override
  String get general => 'Orokorra';
  @override
  String get schedules => 'Egutegiak';
  @override
  String get noSchedules => 'Egutegirik ez';
  @override
  String get language => 'Hizkuntza';
  @override
  String get languageFollowDevice => 'Jarraitu gailuaren hizkuntza';
  @override
  String get enableNotifications => 'Gaitu jakinarazpenak';
  @override
  String get enableNotificationsDescription => 'Bidali gogorarazpenak';
  @override
  String get anchorToLastIntake => 'Birkalkulatu azken hartualdiaren arabera';
  @override
  String get anchorToLastIntakeDescription =>
      'Hurrengo hartualdia azkena hartu zenuenetik tarte oso batera antolatzen du';
  @override
  String get notificationsDisabledTitle => 'Jakinarazpenak desgaituta daude';
  @override
  String get clickToOpenSettings => 'Egin klik ezarpenak irekitzeko';
  @override
  String get exactRemindersDisabled =>
      'Gogorarazpen-ordu zehatzak desgaituta daude';
  @override
  String get remindersDelayed =>
      'Gogorarazpenak pixka bat atzeratu daitezke. Sakatu ezarpenak irekitzeko.';
  @override
  String get medicalSettings => 'Ezarpen medikoak';
  @override
  String get theme => 'Gaia';
  @override
  String get themeCustomizeColors => 'Pertsonalizatu aplikazioaren koloreak';
  @override
  String get customThemeEnabled => 'Gai pertsonalizatua';
  @override
  String get themeGenerate => 'Sortu';
  @override
  String get themeVariant => 'Aldaera';
  @override
  String get themeContrast => 'Kontrastea';
  @override
  String get themeContrastStandard => 'Estandarra';
  @override
  String get themeContrastMedium => 'Ertaina';
  @override
  String get themeContrastHigh => 'Altua';
  @override
  String get autoUpdate => 'Eguneratze automatikoa';
  @override
  String get autoUpdateDescription =>
      'Bilatu eguneratze berriak automatikoki aplikazioa irekitzean';
  @override
  String get checkForUpdates => 'Bilatu eguneratzeak';
  @override
  String get checkForUpdatesDescription =>
      'Bilatu azken bertsioa eskuz\nHonek Internetera konektatuko zaitu\n(Ez da daturik bidaliko)';
  @override
  String appVersion({required Object version}) => 'Mona ${version} bertsioa';
  @override
  String get getInvolved => 'Parte hartu';
  @override
  String get reportBug => 'Eman akats baten berri';
  @override
  String get reportBugDescription => 'Ireki issue bat GitHuben';
  @override
  String get translateApp => 'Itzuli aplikazioa';
  @override
  String get translateAppDescription => 'Lagundu Mona itzultzen Weblaten';
  @override
  String get missingTranslation => 'Itzulpenen bat falta da?';
  @override
  String get donate => 'Egin dohaintza';
  @override
  String get donateDescription => 'Lagundu Mona Ko-fin';
  @override
  String get backupSaved => 'Babeskopia gordeta';
  @override
  String exportFailed({required Object error}) =>
      'Ezin izan da esportatu: ${error}';
  @override
  String get importDataTitle => 'Inportatu datuak';
  @override
  String get importDataSubtitle => 'Leheneratu datuak JSON babeskopia batetik';
  @override
  String get importDataOverwriteWarning =>
      'Honek zure uneko datu guztiak babeskopiarekin gainidatziko ditu. Ekintza hau ezin da desegin. Jarraitu nahi duzu?';
  @override
  String get importConfirm => 'Inportatu';
  @override
  String get importSuccessfulTitle => 'Inportazioa ondo joan da';
  @override
  String get importRestartRequired =>
      'Berrabiarazi aplikazioa leheneratutako datuak aplikatzeko.';
  @override
  String get closeApp => 'Itxi aplikazioa';
  @override
  String importFailed({required Object error}) =>
      'Ezin izan da inportatu: ${error}';
  @override
  String get updates => 'Eguneratzeak';
  @override
  String get dataManagement => 'Datuen kudeaketa';
  @override
  String get exportDataTitle => 'Esportatu datuak';
  @override
  String get exportDataSubtitle => 'Gorde zure datuak JSON fitxategi batean';
  @override
  String get units => 'Unitateak';
  @override
  String get updateNoCompatibleApk =>
      'Ez da aurkitu zure gailuarekin bateragarria den eguneratzerik.';
  @override
  String get updateAppUpToDate => 'Zure aplikazioa eguneratuta dago!';
  @override
  String get updateCheckNetworkError =>
      'Ezin izan da eguneratzerik bilatu une honetan.';
  @override
  String get updateDialogTitle => 'Eguneratzea eskuragarri';
  @override
  String updateDialogBody({required Object latest, required Object current}) =>
      '${latest} bertsioa eskuragarri dago! (Unekoa: ${current})\n\nZure gailuarekin bateragarria den eguneratze bat instalatzeko prest dago.';
  @override
  String get updateDownloadAndInstall => 'Deskargatu eta instalatu';
  @override
  String get updateInstallPermissionRequired =>
      'Baimena behar da eguneratzeak instalatzeko.';
  @override
  String get updateDownloadingTitle => 'Eguneratzea deskargatzen...';
  @override
  String updateFailedOpenInstaller({required Object message}) =>
      'Ezin izan da instalatzailea ireki: ${message}';
  @override
  String get updateDownloadFailed =>
      'Deskargak huts egin du. Egiaztatu zure konexioa.';
  @override
  String get secretSettings => 'Ezarpen sekretuak';
  @override
  String get slimeMode => 'Slime modua';
  @override
  String notificationMedicationReminderTitle({required Object scheduleName}) =>
      '${scheduleName} hartzeko ordua da';
  @override
  String notificationMedicationReminderBodyDate({required Object date}) =>
      '${date} egunerako antolatuta';
  @override
  String notificationMedicationReminderBodyTime({required Object time}) =>
      '${time}etarako antolatuta';
  @override
  String notificationMedicationReminderBodyWeekday({required Object weekday}) =>
      '${weekday} egunerako antolatuta';
  @override
  String get addSchedule => 'Gehitu egutegi bat';
  @override
  String get addScheduleToGetStarted => 'Gehitu egutegi bat hasteko.';
  @override
  String get newSchedule => 'Egutegi berria';
  @override
  String get every => 'Maiztasuna:';
  @override
  String get days => 'egun';
  @override
  String get dayOfMonth => 'Hileko eguna';
  @override
  String get months => 'hilabete';
  @override
  String get startDate => 'Hasiera-data';
  @override
  String get pickATime => 'Aukeratu ordu bat';
  @override
  String get addIntakeTime => 'Gehitu ordu bat';
  @override
  String get editScheduleInfo => 'Editatu egutegiaren informazioa';
  @override
  String get scheduling => 'Antolaketa';
  @override
  String get editSchedule => 'Editatu egutegia';
  @override
  String deleteSchedule({required Object name}) => '${name} ezabatu?';
  @override
  String get addNotification => 'Gehitu jakinarazpen bat';
  @override
  String get empty_intakes => 'Hartutako hartualdiak hemen agertuko dira';
  @override
  String get LevelsCalibration => 'Kalibrazioa';
  @override
  String get LevelsCalibrationDescription =>
      'Kalibratu simulagailua odol-analisien arabera';
  @override
  String get HrtCounter => 'THSn emandako denbora';
  @override
  String get HrtCounterDescription =>
      'Erakutsi zenbat denbora daramazun THSn eta zure hartualdi guztiak';
  @override
  String get hrtStartDate => 'THSren hasiera-data';
  @override
  String get hrtStartDateDefault => 'Zure lehen hartualdiaren data';
  @override
  String get hrtWidgetPlaceholder =>
      'Ireki Mona zure lehen hartualdia erregistratzeko';
  @override
  String get hrtWidgetPreviewSample => '8 hilabete THSn';
  @override
  String get hrtWidgetPreviewIntakeSample => '16 hartualdi erregistratuta';
  @override
  String get startOfDay => 'Egunaren hasiera';
  @override
  String startOfDayDescription({required Object time}) =>
      '${time} baino lehenagoko denbora aurreko egunari dagokio';
  @override
  String get chooseSchedule => 'Aukeratu egutegi bat';
  @override
  String get addSchedulesFirst => 'Gehitu egutegiak lehenik.';
  @override
  String get editIntake => 'Editatu hartualdia';
  @override
  String get date => 'Data';
  @override
  String get amount => 'Kopurua';
  @override
  String get takenAmount => 'Hartutako kopurua';
  @override
  String get wastedAmount => 'Galdutako kopurua';
  @override
  String get addWastedAmount => 'Gehitu galdutako kopurua';
  @override
  String get none => 'Bat ere ez';
  @override
  String get clear => 'Garbitu';
  @override
  String get supplyItem => 'Hornidura-elementua';
  @override
  String get chooseItem => 'Aukeratu elementu bat';
  @override
  String get noItemsToAdd => 'Ez dago elementurik';
  @override
  String get injectionSide => 'Injekzioaren aldea';
  @override
  String get deleteIntake => 'Hartualdi hau ezabatu?';
  @override
  String takeMedication({required Object scheduleName}) =>
      'Hartu ${scheduleName}';
  @override
  String get takeIntake => 'Erregistratu hartualdia';
  @override
  String get intakeRecorded => 'Hartualdia erregistratuta';
  @override
  String get deadSpace => 'Espazio hila';
  @override
  String get addDeadSpace => 'Gehitu espazio hila';
  @override
  String get suggested => 'Iradokia';
  @override
  String get deadSpaceStandard => 'Estandarra';
  @override
  String get deadSpaceLowDeadSpaceSyringe => 'Espazio hil txikiko xiringa';
  @override
  String get deadSpaceLowDeadSpaceNeedle => 'Espazio hil txikiko orratza';
  @override
  String get deadSpaceFixedNeedle => 'Orratz finkoko xiringa';
  @override
  String get deadSpaceCustom => 'Pertsonalizatua';
  @override
  String get enterDeadSpace => 'Sartu espazio hil bat';
  @override
  String get notes => 'Oharrak';
  @override
  String get injectionType => 'Injekzio mota';
  @override
  String get intramuscular => 'Muskulu barnekoa';
  @override
  String get subcutaneous => 'Larruazalpekoa';
  @override
  String get empty_levels =>
      'Hasteko, gehitu odol-analisi bat edo erregistratu estradiol-injekzio bat';
  @override
  String get bloodTestsTitle => 'Odol-analisiak';
  @override
  String get estradiolLevelsTitle => 'Estradiol-mailak';
  @override
  String get week => 'A';
  @override
  String get twoWeeks => '2 A';
  @override
  String get threeMonths => '3 H';
  @override
  String get sixMonths => '6 H';
  @override
  String get month => 'H';
  @override
  String get year => 'U';
  @override
  String get empty_blood_tests =>
      'Egindako odol-analisiak hemen agertuko dira. Hasi Gehitu botoiarekin!';
  @override
  String get addBloodTest => 'Gehitu odol-analisi bat';
  @override
  String get editBloodTest => 'Editatu odol-analisia';
  @override
  String get newBloodTest => 'Odol-analisi berria';
  @override
  String get deleteBloodTest => 'Odol-analisi hau ezabatu?';
  @override
  String get estradiolLevelLabel => 'Estradiol-maila';
  @override
  String get testosteroneLevelLabel => 'Testosterona-maila';
  @override
  String get bloodTestDateLabel => 'Analisiaren data';
  @override
  String chartNowConcentration({required Object value}) => 'Orain ${value}';
  @override
  String get empty_supplies => 'Hornidurarik ez. Gehitu elementu bat hasteko.';
  @override
  String get newItem => 'Elementu berria';
  @override
  String get adminRoute => 'Administrazio-bidea';
  @override
  String get totalAmount => 'Kopuru osoa';
  @override
  String get concentration => 'Kontzentrazioa';
  @override
  String dosePerUnitLabel({required Object unit}) => 'Dosia ${unit} bakoitzeko';
  @override
  String get editItem => 'Editatu elementua';
  @override
  String get usedAmount => 'Erabilitako kopurua';
  @override
  String deleteItem({required Object name}) => '${name} ezabatu?';
  @override
  String get allItemsFilter => 'Guztiak';
  @override
  String get medicationItemsFilter => 'Botikak';
  @override
  String get genericItems => 'Kontsumigarriak';
  @override
  String get medicationItemType => 'Botika';
  @override
  String get genericItemType => 'Kontsumigarria';
  @override
  String get supplyType => 'Mota';
  @override
  String get syringe => 'Xiringak';
  @override
  String get wipe => 'Zapitxoak';
  @override
  String get needle => 'Orratzak';
  @override
  String get gloves => 'Eskularruak';
  @override
  String get bandage => 'Tiritak';
  @override
  String get syringeType => 'Xiringa mota';
  @override
  String get needleType => 'Orratz mota';
  @override
  String get notSpecified => 'Zehaztu gabe';
  @override
  String get syringeTypeStandard => 'Estandarra';
  @override
  String get syringeTypeLowDeadSpace => 'Espazio hil txikia';
  @override
  String get syringeTypeFixedNeedle => 'Orratz finkoa';
  @override
  String get needleTypeStandard => 'Estandarra';
  @override
  String get needleTypeLowDeadSpace => 'Espazio hil txikia';
  @override
  String get add => 'Gehitu';
  @override
  String get save => 'Gorde';
  @override
  String get cancel => 'Utzi';
  @override
  String get ok => 'Ados';
  @override
  String get next => 'Hurrengoa';
  @override
  String get delete => 'Ezabatu';
  @override
  String get deleteElement => 'Elementu hau ezabatu?';
  @override
  String get irreversibleAction => 'Ekintza hau ezin da desegin.';
  @override
  String get name => 'Izena';
  @override
  String get molecule => 'Molekula';
  @override
  String get ester => 'Esterra';
  @override
  String get estradiol => 'Estradiola';
  @override
  String get progesterone => 'Progesterona';
  @override
  String get testosterone => 'Testosterona';
  @override
  String get nandrolone => 'Nandrolona';
  @override
  String get dihydrotestosterone => 'Dihidrotestosterona';
  @override
  String get spironolactone => 'Espironolaktona';
  @override
  String get cyproteroneAcetate => 'Ziproterona azetatoa';
  @override
  String get leuprorelinAcetate => 'Leuprorelina azetatoa';
  @override
  String get bicalutamide => 'Bikalutamida';
  @override
  String get decapeptyl => 'Decapeptyl';
  @override
  String get raloxifene => 'Raloxifenoa';
  @override
  String get tamoxifen => 'Tamoxifenoa';
  @override
  String get finasteride => 'Finasterida';
  @override
  String get dutasteride => 'Dutasterida';
  @override
  String get minoxidil => 'Minoxidila';
  @override
  String get pioglitazone => 'Pioglitazona';
  @override
  String get enanthate => 'Enantatoa';
  @override
  String get valerate => 'Baleratoa';
  @override
  String get cypionate => 'Zipionatoa';
  @override
  String get undecylate => 'Undezilatoa';
  @override
  String get benzoate => 'Bentzoatoa';
  @override
  String get cypionateSuspension => 'Zipionato-suspentsioa';
  @override
  String get medicationEstradiolEnanthate => 'Estradiol enantatoa';
  @override
  String get medicationEstradiolValerate => 'Estradiol baleratoa';
  @override
  String get medicationEstradiolCypionate => 'Estradiol zipionatoa';
  @override
  String get medicationEstradiolUndecylate => 'Estradiol undezilatoa';
  @override
  String get medicationEstradiolBenzoate => 'Estradiol bentzoatoa';
  @override
  String get medicationEstradiolCypionateSuspension =>
      'Estradiol zipionatoaren suspentsioa';
  @override
  String get medicationTestosteroneEnanthate => 'Testosterona enantatoa';
  @override
  String get medicationTestosteroneValerate => 'Testosterona baleratoa';
  @override
  String get medicationTestosteroneCypionate => 'Testosterona zipionatoa';
  @override
  String get medicationTestosteroneUndecylate => 'Testosterona undezilatoa';
  @override
  String get medicationTestosteroneBenzoate => 'Testosterona bentzoatoa';
  @override
  String get medicationTestosteroneCypionateSuspension =>
      'Testosterona zipionatoaren suspentsioa';
  @override
  String get injection => 'Injekzioa';
  @override
  String get oral => 'Ahotik';
  @override
  String get sublingual => 'Mihipekoa';
  @override
  String get patch => 'Partxea';
  @override
  String get gel => 'Gela';
  @override
  String get implant => 'Inplantea';
  @override
  String get suppository => 'Supositorioa';
  @override
  String get transdermalSpray => 'Larruazaleko espraia';
  @override
  String get transdermalDrops => 'Larruazaleko tantak';
  @override
  String get deliveryForm => 'Forma';
  @override
  String get deliveryFormPump => 'Dosifikagailua';
  @override
  String get deliveryFormSachet => 'Zorrotxoa';
  @override
  String get deliveryFormGram => 'Hodia';
  @override
  String get valueComparisonEqual => 'Berdin';
  @override
  String get valueComparisonBelow => 'Berdin edo txikiagoa';
  @override
  String get valueComparisonAbove => 'Berdin edo handiagoa';
  @override
  String get injectionSideLeft => 'Ezkerra';
  @override
  String get injectionSideRight => 'Eskuina';
  @override
  String get placementLeft => 'Ezkerreko aldea';
  @override
  String get placementRight => 'Eskuineko aldea';
  @override
  String get placementLeftThigh => 'Ezkerreko izterra';
  @override
  String get placementRightThigh => 'Eskuineko izterra';
  @override
  String get placementLeftArm => 'Ezkerreko besoa';
  @override
  String get placementRightArm => 'Eskuineko besoa';
  @override
  String get placementLeftButtock => 'Ezkerreko ipurmasaila';
  @override
  String get placementRightButtock => 'Eskuineko ipurmasaila';
  @override
  String get placementLeftAbdomen => 'Sabelaldearen ezkerra';
  @override
  String get placementRightAbdomen => 'Sabelaldearen eskuina';
  @override
  String get applicationSites => 'Aplikazio-guneak';
  @override
  String get applicationSitesDescription =>
      'Kudeatu txandakatzen dituzun guneak';
  @override
  String get applicationSitesInstructions =>
      'Kudeatu txandakatzen dituzun guneak. Guneak zure hartualdien historiaren arabera iradokitzen dira. Sakatu luze berrordenatzeko.';
  @override
  String get addApplicationSite => 'Gehitu gunea';
  @override
  String get customSiteLabel => 'Gune pertsonalizatuaren izena';
  @override
  String get noApplicationSitesYet => 'Oraindik ez dago gunerik';
  @override
  String get addSiteToGetStarted => 'Gehitu gune bat behean hasteko.';
  @override
  String get placementSuggestionPerScheduleTitle =>
      'Iradoki egutegi bakoitzeko';
  @override
  String get placementSuggestionPerScheduleDescription =>
      'Oinarritu hurrengo gunearen iradokizuna egutegi honen historian soilik.';
  @override
  String get requiredField => 'Nahitaezko eremua';
  @override
  String get mustBePositiveNumber => 'Zenbaki positiboa izan behar du';
  @override
  String get mustBeBetween1And28 => '1 eta 28 artean egon behar du';
  @override
  String mustBeAtMost({required Object max}) => 'Gehienez ${max} izan behar du';
  @override
  String get invalidTotalAmount => 'Kopuru osoa ez da baliozkoa';
  @override
  String get cannotExceedTotalCapacity => 'Ezin du edukiera osoa gainditu';
  @override
  String get calculatorTickValue => 'Marra baten balioa';
  @override
  String get calculatorTicks => 'marra';
  @override
  String get calculatorMolarMass => 'Masa molarra';
  @override
  String get calculatorEnterEstradiol => 'Zure estradiol-maila';
  @override
  String get calculatorEnterTestosterone => 'Zure testosterona-maila';
  @override
  String get levelCalculator => 'Maila-kalkulagailua';
  @override
  String get doseConcentration => 'Kontzentrazioa';
  @override
  String get decimalSeparator => 'Bereizle hamartarra';
  @override
  String get decimalPoint => 'Puntua (0.5)';
  @override
  String get decimalComma => 'Koma (0,5)';
  @override
  String get levelsWidgetTitle => 'Estradiol-mailak';
  @override
  String get levelsWidgetDescription =>
      'Erakutsi zure estradiol-maila estimatua une honen inguruan';
  @override
  String get levelsWidgetPreviewSample => 'Orain 182 pg/mL';
  @override
  String get chartFutureIntake => '(etorkizuneko hartzea)';
  @override
  String get bloodTestSimulated => 'Simulatua';
  @override
  String get bloodTestMissingIntakes =>
      'Ez da kalibratzeko erabiltzen: aurreko hartzeak falta dira';
  @override
  String get bloodTestNotExact =>
      'Ez da kalibratzeko erabiltzen: maila ez da zehatza';
  @override
  String get simulateFutureIntake => 'Simulatu etorkizuneko hartzea';
  @override
  String get simulateRecurringIntakes => 'Simulatu modu errepikarian';
  @override
  String daysAgoCount({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('eu'))(
        count,
        one: 'Duela egun ${count}',
        other: 'Duela ${count} egun',
      );
  @override
  String inDaysCount({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('eu'))(
        count,
        one: 'egun ${count} barru',
        other: '${count} egun barru',
      );
  @override
  String scheduleFrequencyEveryNDays({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('eu'))(
        count,
        one: 'Egunero',
        other: '${count} egunean behin',
      );
  @override
  String scheduleFrequencyOnDayEveryNMonths(
          {required num count, required Object day}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('eu'))(
        count,
        one: '${day}. eguna, hilero',
        other: '${day}. eguna, ${count} hilean behin',
      );
  @override
  String schedulesCreated({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('eu'))(
        count,
        one: '${count} sortuta',
        other: '${count} sortuta',
      );
  @override
  String onHrtForDays({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('eu'))(
        count,
        one: 'Egun 1 THSn',
        other: '${count} egun THSn',
      );
  @override
  String onHrtForWeeks({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('eu'))(
        count,
        one: 'Aste 1 THSn',
        other: '${count} aste THSn',
      );
  @override
  String onHrtForMonths({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('eu'))(
        count,
        one: 'Hilabete 1 THSn',
        other: '${count} hilabete THSn',
      );
  @override
  String onHrtForYears({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('eu'))(
        count,
        one: 'Urte 1 THSn',
        other: '${count} urte THSn',
      );
  @override
  String intakesLoggedCount({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('eu'))(
        count,
        one: 'Hartualdi 1 erregistratuta',
        other: '${count} hartualdi erregistratuta',
      );
  @override
  String remaining({required num count, required Object unit}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('eu'))(
        count,
        one: '${count} ${unit} geratzen da',
        other: '${count} ${unit} geratzen dira',
      );
  @override
  String syringeRemaining({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('eu'))(
        count,
        one: 'Xiringa 1 geratzen da',
        other: '${count} xiringa geratzen dira',
      );
  @override
  String wipeRemaining({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('eu'))(
        count,
        one: 'Zapitxo 1 geratzen da',
        other: '${count} zapitxo geratzen dira',
      );
  @override
  String needleRemaining({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('eu'))(
        count,
        one: 'Orratz 1 geratzen da',
        other: '${count} orratz geratzen dira',
      );
  @override
  String glovesRemaining({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('eu'))(
        count,
        one: 'Eskularru 1 geratzen da',
        other: '${count} eskularru geratzen dira',
      );
  @override
  String bandageRemaining({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('eu'))(
        count,
        one: 'Tirita 1 geratzen da',
        other: '${count} tirita geratzen dira',
      );
  @override
  String administrationRouteUnitPill({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('eu'))(
        count,
        one: 'pilula',
        other: 'pilula',
      );
  @override
  String administrationRouteUnitPatch({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('eu'))(
        count,
        one: 'partxe',
        other: 'partxe',
      );
  @override
  String administrationRouteUnitPump({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('eu'))(
        count,
        one: 'sakaldi',
        other: 'sakaldi',
      );
  @override
  String administrationRouteUnitSachet({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('eu'))(
        count,
        one: 'zorrotxo',
        other: 'zorrotxo',
      );
  @override
  String administrationRouteUnitGram({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('eu'))(
        count,
        one: 'gramo',
        other: 'gramo',
      );
  @override
  String administrationRouteUnitImplant({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('eu'))(
        count,
        one: 'inplante',
        other: 'inplante',
      );
  @override
  String administrationRouteUnitSuppository({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('eu'))(
        count,
        one: 'supositorio',
        other: 'supositorio',
      );
  @override
  String administrationRouteUnitSpray({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('eu'))(
        count,
        one: 'esprai',
        other: 'esprai',
      );
}

/// The flat map containing all translations for locale <eu>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsEu {
  dynamic _flatMapFunction(String path) {
    return switch (path) {
      'nav_intakes' => 'Hartualdiak',
      'nav_levels' => 'Mailak',
      'nav_supplies' => 'Hornidurak',
      'takeAnIntake' => 'Hartualdi bat erregistratu',
      'addAnItem' => 'Gehitu elementu bat',
      'empty_home' => 'Hasteko, gehitu egutegi bat Ezarpenetan',
      'allDone' => 'Dena eginda!',
      'noIntakesDue' => 'Gaur ez dago hartualdirik',
      'upcoming' => 'Laster',
      'asNeeded' => 'Behar denean',
      'taken' => 'Hartuta',
      'yesterday' => 'atzo',
      'tomorrow' => 'bihar',
      'lastTaken' => 'Azken hartualdia',
      'neverTakenYet' => 'Oraindik hartu gabe',
      'scheduleFrequencyDaily' => 'Egunero',
      'scheduleFrequencyDailyDescription' => 'Egunero, ordu jakinetan',
      'scheduleFrequencyInterval' => 'Tartea',
      'scheduleFrequencyIntervalDescription' => 'Egun gutxi batzuetan behin',
      'scheduleFrequencyWeekly' => 'Astero',
      'scheduleFrequencyWeeklyDescription' => 'Asteko egun jakin batzuetan',
      'scheduleFrequencyMonthly' => 'Hilero',
      'scheduleFrequencyMonthlyDescription' => 'Hilero egun berean',
      'scheduleFrequencyAsNeeded' => 'Behar denean',
      'scheduleFrequencyAsNeededDescription' => 'Egutegi finkorik gabe',
      'newUpdateAvailable' => 'Eguneratze berri bat dago eskuragarri!',
      'goToSettings' => 'Joan Ezarpenetara',
      'settingsTitle' => 'Ezarpenak',
      'notifications' => 'Jakinarazpenak',
      'schedulesAndNotifications' => 'Egutegiak eta jakinarazpenak',
      'general' => 'Orokorra',
      'schedules' => 'Egutegiak',
      'noSchedules' => 'Egutegirik ez',
      'language' => 'Hizkuntza',
      'languageFollowDevice' => 'Jarraitu gailuaren hizkuntza',
      'enableNotifications' => 'Gaitu jakinarazpenak',
      'enableNotificationsDescription' => 'Bidali gogorarazpenak',
      'anchorToLastIntake' => 'Birkalkulatu azken hartualdiaren arabera',
      'anchorToLastIntakeDescription' =>
        'Hurrengo hartualdia azkena hartu zenuenetik tarte oso batera antolatzen du',
      'notificationsDisabledTitle' => 'Jakinarazpenak desgaituta daude',
      'clickToOpenSettings' => 'Egin klik ezarpenak irekitzeko',
      'exactRemindersDisabled' => 'Gogorarazpen-ordu zehatzak desgaituta daude',
      'remindersDelayed' =>
        'Gogorarazpenak pixka bat atzeratu daitezke. Sakatu ezarpenak irekitzeko.',
      'medicalSettings' => 'Ezarpen medikoak',
      'theme' => 'Gaia',
      'themeCustomizeColors' => 'Pertsonalizatu aplikazioaren koloreak',
      'customThemeEnabled' => 'Gai pertsonalizatua',
      'themeGenerate' => 'Sortu',
      'themeVariant' => 'Aldaera',
      'themeContrast' => 'Kontrastea',
      'themeContrastStandard' => 'Estandarra',
      'themeContrastMedium' => 'Ertaina',
      'themeContrastHigh' => 'Altua',
      'autoUpdate' => 'Eguneratze automatikoa',
      'autoUpdateDescription' =>
        'Bilatu eguneratze berriak automatikoki aplikazioa irekitzean',
      'checkForUpdates' => 'Bilatu eguneratzeak',
      'checkForUpdatesDescription' =>
        'Bilatu azken bertsioa eskuz\nHonek Internetera konektatuko zaitu\n(Ez da daturik bidaliko)',
      'appVersion' => ({required Object version}) => 'Mona ${version} bertsioa',
      'getInvolved' => 'Parte hartu',
      'reportBug' => 'Eman akats baten berri',
      'reportBugDescription' => 'Ireki issue bat GitHuben',
      'translateApp' => 'Itzuli aplikazioa',
      'translateAppDescription' => 'Lagundu Mona itzultzen Weblaten',
      'missingTranslation' => 'Itzulpenen bat falta da?',
      'donate' => 'Egin dohaintza',
      'donateDescription' => 'Lagundu Mona Ko-fin',
      'backupSaved' => 'Babeskopia gordeta',
      'exportFailed' => ({required Object error}) =>
          'Ezin izan da esportatu: ${error}',
      'importDataTitle' => 'Inportatu datuak',
      'importDataSubtitle' => 'Leheneratu datuak JSON babeskopia batetik',
      'importDataOverwriteWarning' =>
        'Honek zure uneko datu guztiak babeskopiarekin gainidatziko ditu. Ekintza hau ezin da desegin. Jarraitu nahi duzu?',
      'importConfirm' => 'Inportatu',
      'importSuccessfulTitle' => 'Inportazioa ondo joan da',
      'importRestartRequired' =>
        'Berrabiarazi aplikazioa leheneratutako datuak aplikatzeko.',
      'closeApp' => 'Itxi aplikazioa',
      'importFailed' => ({required Object error}) =>
          'Ezin izan da inportatu: ${error}',
      'updates' => 'Eguneratzeak',
      'dataManagement' => 'Datuen kudeaketa',
      'exportDataTitle' => 'Esportatu datuak',
      'exportDataSubtitle' => 'Gorde zure datuak JSON fitxategi batean',
      'units' => 'Unitateak',
      'updateNoCompatibleApk' =>
        'Ez da aurkitu zure gailuarekin bateragarria den eguneratzerik.',
      'updateAppUpToDate' => 'Zure aplikazioa eguneratuta dago!',
      'updateCheckNetworkError' =>
        'Ezin izan da eguneratzerik bilatu une honetan.',
      'updateDialogTitle' => 'Eguneratzea eskuragarri',
      'updateDialogBody' => (
              {required Object latest, required Object current}) =>
          '${latest} bertsioa eskuragarri dago! (Unekoa: ${current})\n\nZure gailuarekin bateragarria den eguneratze bat instalatzeko prest dago.',
      'updateDownloadAndInstall' => 'Deskargatu eta instalatu',
      'updateInstallPermissionRequired' =>
        'Baimena behar da eguneratzeak instalatzeko.',
      'updateDownloadingTitle' => 'Eguneratzea deskargatzen...',
      'updateFailedOpenInstaller' => ({required Object message}) =>
          'Ezin izan da instalatzailea ireki: ${message}',
      'updateDownloadFailed' =>
        'Deskargak huts egin du. Egiaztatu zure konexioa.',
      'secretSettings' => 'Ezarpen sekretuak',
      'slimeMode' => 'Slime modua',
      'notificationMedicationReminderTitle' =>
        ({required Object scheduleName}) => '${scheduleName} hartzeko ordua da',
      'notificationMedicationReminderBodyDate' => ({required Object date}) =>
          '${date} egunerako antolatuta',
      'notificationMedicationReminderBodyTime' => ({required Object time}) =>
          '${time}etarako antolatuta',
      'notificationMedicationReminderBodyWeekday' =>
        ({required Object weekday}) => '${weekday} egunerako antolatuta',
      'addSchedule' => 'Gehitu egutegi bat',
      'addScheduleToGetStarted' => 'Gehitu egutegi bat hasteko.',
      'newSchedule' => 'Egutegi berria',
      'every' => 'Maiztasuna:',
      'days' => 'egun',
      'dayOfMonth' => 'Hileko eguna',
      'months' => 'hilabete',
      'startDate' => 'Hasiera-data',
      'pickATime' => 'Aukeratu ordu bat',
      'addIntakeTime' => 'Gehitu ordu bat',
      'editScheduleInfo' => 'Editatu egutegiaren informazioa',
      'scheduling' => 'Antolaketa',
      'editSchedule' => 'Editatu egutegia',
      'deleteSchedule' => ({required Object name}) => '${name} ezabatu?',
      'addNotification' => 'Gehitu jakinarazpen bat',
      'empty_intakes' => 'Hartutako hartualdiak hemen agertuko dira',
      'LevelsCalibration' => 'Kalibrazioa',
      'LevelsCalibrationDescription' =>
        'Kalibratu simulagailua odol-analisien arabera',
      'HrtCounter' => 'THSn emandako denbora',
      'HrtCounterDescription' =>
        'Erakutsi zenbat denbora daramazun THSn eta zure hartualdi guztiak',
      'hrtStartDate' => 'THSren hasiera-data',
      'hrtStartDateDefault' => 'Zure lehen hartualdiaren data',
      'hrtWidgetPlaceholder' =>
        'Ireki Mona zure lehen hartualdia erregistratzeko',
      'hrtWidgetPreviewSample' => '8 hilabete THSn',
      'hrtWidgetPreviewIntakeSample' => '16 hartualdi erregistratuta',
      'startOfDay' => 'Egunaren hasiera',
      'startOfDayDescription' => ({required Object time}) =>
          '${time} baino lehenagoko denbora aurreko egunari dagokio',
      'chooseSchedule' => 'Aukeratu egutegi bat',
      'addSchedulesFirst' => 'Gehitu egutegiak lehenik.',
      'editIntake' => 'Editatu hartualdia',
      'date' => 'Data',
      'amount' => 'Kopurua',
      'takenAmount' => 'Hartutako kopurua',
      'wastedAmount' => 'Galdutako kopurua',
      'addWastedAmount' => 'Gehitu galdutako kopurua',
      'none' => 'Bat ere ez',
      'clear' => 'Garbitu',
      'supplyItem' => 'Hornidura-elementua',
      'chooseItem' => 'Aukeratu elementu bat',
      'noItemsToAdd' => 'Ez dago elementurik',
      'injectionSide' => 'Injekzioaren aldea',
      'deleteIntake' => 'Hartualdi hau ezabatu?',
      'takeMedication' => ({required Object scheduleName}) =>
          'Hartu ${scheduleName}',
      'takeIntake' => 'Erregistratu hartualdia',
      'intakeRecorded' => 'Hartualdia erregistratuta',
      'deadSpace' => 'Espazio hila',
      'addDeadSpace' => 'Gehitu espazio hila',
      'suggested' => 'Iradokia',
      'deadSpaceStandard' => 'Estandarra',
      'deadSpaceLowDeadSpaceSyringe' => 'Espazio hil txikiko xiringa',
      'deadSpaceLowDeadSpaceNeedle' => 'Espazio hil txikiko orratza',
      'deadSpaceFixedNeedle' => 'Orratz finkoko xiringa',
      'deadSpaceCustom' => 'Pertsonalizatua',
      'enterDeadSpace' => 'Sartu espazio hil bat',
      'notes' => 'Oharrak',
      'injectionType' => 'Injekzio mota',
      'intramuscular' => 'Muskulu barnekoa',
      'subcutaneous' => 'Larruazalpekoa',
      'empty_levels' =>
        'Hasteko, gehitu odol-analisi bat edo erregistratu estradiol-injekzio bat',
      'bloodTestsTitle' => 'Odol-analisiak',
      'estradiolLevelsTitle' => 'Estradiol-mailak',
      'week' => 'A',
      'twoWeeks' => '2 A',
      'threeMonths' => '3 H',
      'sixMonths' => '6 H',
      'month' => 'H',
      'year' => 'U',
      'empty_blood_tests' =>
        'Egindako odol-analisiak hemen agertuko dira. Hasi Gehitu botoiarekin!',
      'addBloodTest' => 'Gehitu odol-analisi bat',
      'editBloodTest' => 'Editatu odol-analisia',
      'newBloodTest' => 'Odol-analisi berria',
      'deleteBloodTest' => 'Odol-analisi hau ezabatu?',
      'estradiolLevelLabel' => 'Estradiol-maila',
      'testosteroneLevelLabel' => 'Testosterona-maila',
      'bloodTestDateLabel' => 'Analisiaren data',
      'chartNowConcentration' => ({required Object value}) => 'Orain ${value}',
      'empty_supplies' => 'Hornidurarik ez. Gehitu elementu bat hasteko.',
      'newItem' => 'Elementu berria',
      'adminRoute' => 'Administrazio-bidea',
      'totalAmount' => 'Kopuru osoa',
      'concentration' => 'Kontzentrazioa',
      'dosePerUnitLabel' => ({required Object unit}) =>
          'Dosia ${unit} bakoitzeko',
      'editItem' => 'Editatu elementua',
      'usedAmount' => 'Erabilitako kopurua',
      'deleteItem' => ({required Object name}) => '${name} ezabatu?',
      'allItemsFilter' => 'Guztiak',
      'medicationItemsFilter' => 'Botikak',
      'genericItems' => 'Kontsumigarriak',
      'medicationItemType' => 'Botika',
      'genericItemType' => 'Kontsumigarria',
      'supplyType' => 'Mota',
      'syringe' => 'Xiringak',
      'wipe' => 'Zapitxoak',
      'needle' => 'Orratzak',
      'gloves' => 'Eskularruak',
      'bandage' => 'Tiritak',
      'syringeType' => 'Xiringa mota',
      'needleType' => 'Orratz mota',
      'notSpecified' => 'Zehaztu gabe',
      'syringeTypeStandard' => 'Estandarra',
      'syringeTypeLowDeadSpace' => 'Espazio hil txikia',
      'syringeTypeFixedNeedle' => 'Orratz finkoa',
      'needleTypeStandard' => 'Estandarra',
      'needleTypeLowDeadSpace' => 'Espazio hil txikia',
      'add' => 'Gehitu',
      'save' => 'Gorde',
      'cancel' => 'Utzi',
      'ok' => 'Ados',
      'next' => 'Hurrengoa',
      'delete' => 'Ezabatu',
      'deleteElement' => 'Elementu hau ezabatu?',
      'irreversibleAction' => 'Ekintza hau ezin da desegin.',
      'name' => 'Izena',
      'molecule' => 'Molekula',
      'ester' => 'Esterra',
      'estradiol' => 'Estradiola',
      'progesterone' => 'Progesterona',
      'testosterone' => 'Testosterona',
      'nandrolone' => 'Nandrolona',
      'dihydrotestosterone' => 'Dihidrotestosterona',
      'spironolactone' => 'Espironolaktona',
      'cyproteroneAcetate' => 'Ziproterona azetatoa',
      'leuprorelinAcetate' => 'Leuprorelina azetatoa',
      'bicalutamide' => 'Bikalutamida',
      'decapeptyl' => 'Decapeptyl',
      'raloxifene' => 'Raloxifenoa',
      'tamoxifen' => 'Tamoxifenoa',
      'finasteride' => 'Finasterida',
      'dutasteride' => 'Dutasterida',
      'minoxidil' => 'Minoxidila',
      'pioglitazone' => 'Pioglitazona',
      'enanthate' => 'Enantatoa',
      'valerate' => 'Baleratoa',
      'cypionate' => 'Zipionatoa',
      'undecylate' => 'Undezilatoa',
      'benzoate' => 'Bentzoatoa',
      'cypionateSuspension' => 'Zipionato-suspentsioa',
      'medicationEstradiolEnanthate' => 'Estradiol enantatoa',
      'medicationEstradiolValerate' => 'Estradiol baleratoa',
      'medicationEstradiolCypionate' => 'Estradiol zipionatoa',
      'medicationEstradiolUndecylate' => 'Estradiol undezilatoa',
      'medicationEstradiolBenzoate' => 'Estradiol bentzoatoa',
      'medicationEstradiolCypionateSuspension' =>
        'Estradiol zipionatoaren suspentsioa',
      'medicationTestosteroneEnanthate' => 'Testosterona enantatoa',
      'medicationTestosteroneValerate' => 'Testosterona baleratoa',
      'medicationTestosteroneCypionate' => 'Testosterona zipionatoa',
      'medicationTestosteroneUndecylate' => 'Testosterona undezilatoa',
      'medicationTestosteroneBenzoate' => 'Testosterona bentzoatoa',
      'medicationTestosteroneCypionateSuspension' =>
        'Testosterona zipionatoaren suspentsioa',
      'injection' => 'Injekzioa',
      'oral' => 'Ahotik',
      'sublingual' => 'Mihipekoa',
      'patch' => 'Partxea',
      'gel' => 'Gela',
      'implant' => 'Inplantea',
      'suppository' => 'Supositorioa',
      'transdermalSpray' => 'Larruazaleko espraia',
      'transdermalDrops' => 'Larruazaleko tantak',
      'deliveryForm' => 'Forma',
      'deliveryFormPump' => 'Dosifikagailua',
      'deliveryFormSachet' => 'Zorrotxoa',
      'deliveryFormGram' => 'Hodia',
      'valueComparisonEqual' => 'Berdin',
      'valueComparisonBelow' => 'Berdin edo txikiagoa',
      'valueComparisonAbove' => 'Berdin edo handiagoa',
      'injectionSideLeft' => 'Ezkerra',
      'injectionSideRight' => 'Eskuina',
      'placementLeft' => 'Ezkerreko aldea',
      'placementRight' => 'Eskuineko aldea',
      'placementLeftThigh' => 'Ezkerreko izterra',
      'placementRightThigh' => 'Eskuineko izterra',
      'placementLeftArm' => 'Ezkerreko besoa',
      'placementRightArm' => 'Eskuineko besoa',
      'placementLeftButtock' => 'Ezkerreko ipurmasaila',
      'placementRightButtock' => 'Eskuineko ipurmasaila',
      'placementLeftAbdomen' => 'Sabelaldearen ezkerra',
      'placementRightAbdomen' => 'Sabelaldearen eskuina',
      'applicationSites' => 'Aplikazio-guneak',
      'applicationSitesDescription' => 'Kudeatu txandakatzen dituzun guneak',
      'applicationSitesInstructions' =>
        'Kudeatu txandakatzen dituzun guneak. Guneak zure hartualdien historiaren arabera iradokitzen dira. Sakatu luze berrordenatzeko.',
      'addApplicationSite' => 'Gehitu gunea',
      'customSiteLabel' => 'Gune pertsonalizatuaren izena',
      'noApplicationSitesYet' => 'Oraindik ez dago gunerik',
      'addSiteToGetStarted' => 'Gehitu gune bat behean hasteko.',
      'placementSuggestionPerScheduleTitle' => 'Iradoki egutegi bakoitzeko',
      'placementSuggestionPerScheduleDescription' =>
        'Oinarritu hurrengo gunearen iradokizuna egutegi honen historian soilik.',
      'requiredField' => 'Nahitaezko eremua',
      'mustBePositiveNumber' => 'Zenbaki positiboa izan behar du',
      'mustBeBetween1And28' => '1 eta 28 artean egon behar du',
      'mustBeAtMost' => ({required Object max}) =>
          'Gehienez ${max} izan behar du',
      'invalidTotalAmount' => 'Kopuru osoa ez da baliozkoa',
      'cannotExceedTotalCapacity' => 'Ezin du edukiera osoa gainditu',
      'calculatorTickValue' => 'Marra baten balioa',
      'calculatorTicks' => 'marra',
      'calculatorMolarMass' => 'Masa molarra',
      'calculatorEnterEstradiol' => 'Zure estradiol-maila',
      'calculatorEnterTestosterone' => 'Zure testosterona-maila',
      'levelCalculator' => 'Maila-kalkulagailua',
      'doseConcentration' => 'Kontzentrazioa',
      'decimalSeparator' => 'Bereizle hamartarra',
      'decimalPoint' => 'Puntua (0.5)',
      'decimalComma' => 'Koma (0,5)',
      'levelsWidgetTitle' => 'Estradiol-mailak',
      'levelsWidgetDescription' =>
        'Erakutsi zure estradiol-maila estimatua une honen inguruan',
      'levelsWidgetPreviewSample' => 'Orain 182 pg/mL',
      'chartFutureIntake' => '(etorkizuneko hartzea)',
      'bloodTestSimulated' => 'Simulatua',
      'bloodTestMissingIntakes' =>
        'Ez da kalibratzeko erabiltzen: aurreko hartzeak falta dira',
      'bloodTestNotExact' =>
        'Ez da kalibratzeko erabiltzen: maila ez da zehatza',
      'simulateFutureIntake' => 'Simulatu etorkizuneko hartzea',
      'simulateRecurringIntakes' => 'Simulatu modu errepikarian',
      'daysAgoCount' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('eu'))(
            count,
            one: 'Duela egun ${count}',
            other: 'Duela ${count} egun',
          ),
      'inDaysCount' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('eu'))(
            count,
            one: 'egun ${count} barru',
            other: '${count} egun barru',
          ),
      'scheduleFrequencyEveryNDays' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('eu'))(
            count,
            one: 'Egunero',
            other: '${count} egunean behin',
          ),
      'scheduleFrequencyOnDayEveryNMonths' => (
              {required num count, required Object day}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('eu'))(
            count,
            one: '${day}. eguna, hilero',
            other: '${day}. eguna, ${count} hilean behin',
          ),
      'schedulesCreated' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('eu'))(
            count,
            one: '${count} sortuta',
            other: '${count} sortuta',
          ),
      'onHrtForDays' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('eu'))(
            count,
            one: 'Egun 1 THSn',
            other: '${count} egun THSn',
          ),
      'onHrtForWeeks' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('eu'))(
            count,
            one: 'Aste 1 THSn',
            other: '${count} aste THSn',
          ),
      'onHrtForMonths' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('eu'))(
            count,
            one: 'Hilabete 1 THSn',
            other: '${count} hilabete THSn',
          ),
      'onHrtForYears' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('eu'))(
            count,
            one: 'Urte 1 THSn',
            other: '${count} urte THSn',
          ),
      'intakesLoggedCount' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('eu'))(
            count,
            one: 'Hartualdi 1 erregistratuta',
            other: '${count} hartualdi erregistratuta',
          ),
      'remaining' => ({required num count, required Object unit}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('eu'))(
            count,
            one: '${count} ${unit} geratzen da',
            other: '${count} ${unit} geratzen dira',
          ),
      'syringeRemaining' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('eu'))(
            count,
            one: 'Xiringa 1 geratzen da',
            other: '${count} xiringa geratzen dira',
          ),
      'wipeRemaining' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('eu'))(
            count,
            one: 'Zapitxo 1 geratzen da',
            other: '${count} zapitxo geratzen dira',
          ),
      'needleRemaining' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('eu'))(
            count,
            one: 'Orratz 1 geratzen da',
            other: '${count} orratz geratzen dira',
          ),
      'glovesRemaining' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('eu'))(
            count,
            one: 'Eskularru 1 geratzen da',
            other: '${count} eskularru geratzen dira',
          ),
      'bandageRemaining' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('eu'))(
            count,
            one: 'Tirita 1 geratzen da',
            other: '${count} tirita geratzen dira',
          ),
      'administrationRouteUnitPill' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('eu'))(
            count,
            one: 'pilula',
            other: 'pilula',
          ),
      'administrationRouteUnitPatch' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('eu'))(
            count,
            one: 'partxe',
            other: 'partxe',
          ),
      'administrationRouteUnitPump' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('eu'))(
            count,
            one: 'sakaldi',
            other: 'sakaldi',
          ),
      'administrationRouteUnitSachet' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('eu'))(
            count,
            one: 'zorrotxo',
            other: 'zorrotxo',
          ),
      'administrationRouteUnitGram' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('eu'))(
            count,
            one: 'gramo',
            other: 'gramo',
          ),
      'administrationRouteUnitImplant' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('eu'))(
            count,
            one: 'inplante',
            other: 'inplante',
          ),
      'administrationRouteUnitSuppository' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('eu'))(
            count,
            one: 'supositorio',
            other: 'supositorio',
          ),
      'administrationRouteUnitSpray' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('eu'))(
            count,
            one: 'esprai',
            other: 'esprai',
          ),
      _ => null,
    };
  }
}
