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
class TranslationsEt extends Translations
    with BaseTranslations<AppLocale, Translations> {
  /// You can call this constructor and build your own translation instance of this locale.
  /// Constructing via the enum [AppLocale.build] is preferred.
  TranslationsEt(
      {Map<String, Node>? overrides,
      PluralResolver? cardinalResolver,
      PluralResolver? ordinalResolver,
      TranslationMetadata<AppLocale, Translations>? meta})
      : assert(overrides == null,
            'Set "translation_overrides: true" in order to enable this feature.'),
        $meta = meta ??
            TranslationMetadata(
              locale: AppLocale.et,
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

  /// Metadata for the translations of <et>.
  @override
  final TranslationMetadata<AppLocale, Translations> $meta;

  /// Access flat map
  @override
  dynamic operator [](String key) =>
      $meta.getTranslation(key) ?? super.$meta.getTranslation(key);

  late final TranslationsEt _root = this; // ignore: unused_field

  @override
  TranslationsEt $copyWith(
          {TranslationMetadata<AppLocale, Translations>? meta}) =>
      TranslationsEt(meta: meta ?? this.$meta);

  // Translations
  @override
  String get goToSettings => 'Ava seadistused';
  @override
  String get settingsTitle => 'Seadistused';
  @override
  String get notifications => 'Teavitused';
  @override
  String get appTitle => 'Mona';
  @override
  String get nav_home => 'Mona';
  @override
  String get nav_supplies => 'Varud';
  @override
  String get yesterday => 'eile';
  @override
  String get tomorrow => 'homme';
  @override
  String get lastTaken => 'Viimati võetud';
  @override
  String get neverTakenYet => 'Pole kunagi võetud';
  @override
  String get scheduleFrequencyDaily => 'Iga päev';
  @override
  String get scheduleFrequencyDailyDescription => 'Iga päev kindlal ajal';
  @override
  String get scheduleFrequencyInterval => 'Välp';
  @override
  String get scheduleFrequencyIntervalDescription => 'Iga paari päeva järel';
  @override
  String get language => 'Keel';
  @override
  String get languageFollowDevice => 'Järgi seadme keelt';
  @override
  String get enableNotifications => 'Võta teavitused kasutusele';
  @override
  String get enableNotificationsDescription => 'Saada meeldetuletusi';
  @override
  String get asNeeded => 'Vastavalt vajadusele';
  @override
  String get taken => 'Võetud';
  @override
  String appVersion({required Object version}) => 'Mona versioon ${version}';
  @override
  String exportFailed({required Object error}) =>
      'Eksportimine ei õnnestunud: ${error}';
  @override
  String get importDataTitle => 'Impordi andmed';
  @override
  String get importDataSubtitle => 'Taasta andmed JSON-vormingus varukoopiast';
  @override
  String get allDone => 'Kõik on tehtud!';
  @override
  String get newUpdateAvailable => 'Saadaval on uuendus!';
  @override
  String get upcoming => 'Õige pea';
  @override
  String get schedulesAndNotifications => 'Graafikud ja teavitused';
  @override
  String get general => 'Üldine';
  @override
  String get schedules => 'Ajastamine';
  @override
  String get noSchedules => 'Pole ajastatud';
  @override
  String get nav_intakes => 'Manustamised';
  @override
  String get nav_levels => 'Tasemed';
  @override
  String get takeAnIntake => 'Lisa manustamine';
  @override
  String get addAnItem => 'Lisa ese';
  @override
  String get empty_home => 'Alustuseks lisa seadistustes graafik';
  @override
  String get noIntakesDue => 'Täna pole ühtegi manustamist';
  @override
  String get scheduleFrequencyWeekly => 'Iga nädal';
  @override
  String get scheduleFrequencyWeeklyDescription => 'Kindlatel nädalapäevadel';
  @override
  String get scheduleFrequencyMonthly => 'Iga kuu';
  @override
  String get scheduleFrequencyMonthlyDescription => 'Samal päeval igas kuus';
  @override
  String get scheduleFrequencyAsNeeded => 'Vastavalt vajadusele';
  @override
  String get scheduleFrequencyAsNeededDescription => 'Kindel graafik puudub';
  @override
  String get anchorToLastIntake => 'Arvuta ümber viimase manustamise põhjal';
  @override
  String get anchorToLastIntakeDescription =>
      'Ajastab järgmise manustamise täisvälba võrra pärast viimast manustamist';
  @override
  String get notificationsDisabledTitle => 'Teavitused on välja lülitatud';
  @override
  String get clickToOpenSettings => 'Seadistuste avamiseks klõpsa';
  @override
  String get exactRemindersDisabled =>
      'Täpsed meeldetuletuste ajad on välja lülitatud';
  @override
  String get remindersDelayed =>
      'Meeldetuletused võivad veidi hilineda. Seadistuste avamiseks puuduta.';
  @override
  String get medicalSettings => 'Meditsiinilised seadistused';
  @override
  String get theme => 'Teema';
  @override
  String get themeCustomizeColors => 'Kohanda rakenduse värve';
  @override
  String get customThemeEnabled => 'Kohandatud teema';
  @override
  String get themeGenerate => 'Loo';
  @override
  String get themeVariant => 'Variant';
  @override
  String get themeContrast => 'Kontrastsus';
  @override
  String get themeContrastStandard => 'Tavaline';
  @override
  String get themeContrastMedium => 'Keskmine';
  @override
  String get themeContrastHigh => 'Kõrge';
  @override
  String get autoUpdate => 'Automaatne uuendamine';
  @override
  String get autoUpdateDescription =>
      'Kontrolli rakenduse käivitamisel automaatselt uuendusi';
  @override
  String get checkForUpdates => 'Kontrolli uuendusi';
  @override
  String get checkForUpdatesDescription =>
      'Kontrolli uusimat versiooni käsitsi\nSee loob internetiühenduse\n(Andmeid ei saadeta)';
  @override
  String get getInvolved => 'Löö kaasa';
  @override
  String get reportBug => 'Teata veast';
  @override
  String get reportBugDescription => 'Ava GitHubis veateade';
  @override
  String get translateApp => 'Tõlgi rakendust';
  @override
  String get translateAppDescription => 'Aita Monat Weblate\'is tõlkida';
  @override
  String get missingTranslation => 'Kas mõni tõlge on puudu?';
  @override
  String get donate => 'Anneta';
  @override
  String get donateDescription => 'Toeta Monat Ko-fi kaudu';
  @override
  String get backupSaved => 'Varukoopia on salvestatud';
  @override
  String get importDataOverwriteWarning =>
      'See kirjutab kõik sinu praegused andmed varukoopiaga üle. Seda tegevust ei saa tagasi võtta. Kas soovid jätkata?';
  @override
  String get importConfirm => 'Impordi';
  @override
  String get importSuccessfulTitle => 'Importimine õnnestus';
  @override
  String get importRestartRequired =>
      'Taastatud andmete rakendamiseks käivita rakendus uuesti.';
  @override
  String get closeApp => 'Sulge rakendus';
  @override
  String importFailed({required Object error}) =>
      'Importimine ei õnnestunud: ${error}';
  @override
  String get updates => 'Uuendused';
  @override
  String get dataManagement => 'Andmehaldus';
  @override
  String get exportDataTitle => 'Ekspordi andmed';
  @override
  String get exportDataSubtitle => 'Salvesta oma andmed JSON-faili';
  @override
  String get units => 'Ühikud';
  @override
  String get updateNoCompatibleApk =>
      'Sinu seadmele sobivat uuendust ei leitud.';
  @override
  String get updateAppUpToDate => 'Sinu rakendus on ajakohane!';
  @override
  String get updateCheckNetworkError =>
      'Uuendusi ei õnnestunud praegu kontrollida.';
  @override
  String get updateDialogTitle => 'Uuendus on saadaval';
  @override
  String updateDialogBody({required Object latest, required Object current}) =>
      'Versioon ${latest} on saadaval! (Praegune: ${current})\n\nSinu seadmega ühilduv uuendus on paigaldamiseks valmis.';
  @override
  String get updateDownloadAndInstall => 'Laadi alla ja paigalda';
  @override
  String get updateInstallPermissionRequired =>
      'Uuenduste paigaldamiseks on vaja luba.';
  @override
  String get updateDownloadingTitle => 'Uuenduse allalaadimine...';
  @override
  String updateFailedOpenInstaller({required Object message}) =>
      'Paigaldaja avamine ei õnnestunud: ${message}';
  @override
  String get updateDownloadFailed =>
      'Allalaadimine ei õnnestunud. Palun kontrolli ühendust.';
  @override
  String get secretSettings => 'Salajased seadistused';
  @override
  String get slimeMode => 'Lima režiim';
  @override
  String notificationMedicationReminderTitle({required Object scheduleName}) =>
      'Aeg võtta ${scheduleName}';
  @override
  String notificationMedicationReminderBodyDate({required Object date}) =>
      'Ajastatud kuupäevaks ${date}';
  @override
  String notificationMedicationReminderBodyTime({required Object time}) =>
      'Ajastatud kellaajaks ${time}';
  @override
  String notificationMedicationReminderBodyWeekday({required Object weekday}) =>
      'Ajastatud päevaks ${weekday}';
  @override
  String get addSchedule => 'Lisa graafik';
  @override
  String get addScheduleToGetStarted => 'Alustamiseks lisa graafik.';
  @override
  String get newSchedule => 'Uus graafik';
  @override
  String get every => 'Iga';
  @override
  String get days => 'päeva';
  @override
  String get dayOfMonth => 'Kuupäev';
  @override
  String get months => 'kuud';
  @override
  String get startDate => 'Alguskuupäev';
  @override
  String get pickATime => 'Vali kellaaeg';
  @override
  String get addIntakeTime => 'Lisa kellaaeg';
  @override
  String get editScheduleInfo => 'Muuda graafiku teavet';
  @override
  String get scheduling => 'Ajastamine';
  @override
  String get editSchedule => 'Muuda graafikut';
  @override
  String deleteSchedule({required Object name}) => 'Kas kustutada ${name}?';
  @override
  String get addNotification => 'Lisa teavitus';
  @override
  String get empty_intakes => 'Tehtud manustamised ilmuvad siia';
  @override
  String get LevelsCalibration => 'Kalibreerimine';
  @override
  String get LevelsCalibrationDescription =>
      'Kalibreeri simulaatorit vereanalüüside põhjal';
  @override
  String get HrtCounter => 'Aeg HAR-il';
  @override
  String get HrtCounterDescription =>
      'Näita, kui kaua oled HAR-il olnud ja mitu manustamist kokku on';
  @override
  String get hrtStartDate => 'HAR-i alguskuupäev';
  @override
  String get hrtStartDateDefault => 'Sinu esimese manustamise kuupäev';
  @override
  String get hrtWidgetPlaceholder =>
      'Esimese manustamise kirjapanekuks ava Mona';
  @override
  String get hrtWidgetPreviewSample => 'HAR-il 8 kuud';
  @override
  String get hrtWidgetPreviewIntakeSample => '16 manustamist kirjas';
  @override
  String get startOfDay => 'Päeva algus';
  @override
  String startOfDayDescription({required Object time}) =>
      'Aeg enne kella ${time} läheb eelmise päeva arvele';
  @override
  String get chooseSchedule => 'Vali graafik';
  @override
  String get addSchedulesFirst => 'Lisa kõigepealt graafikud.';
  @override
  String get editIntake => 'Muuda manustamist';
  @override
  String get date => 'Kuupäev';
  @override
  String get amount => 'Kogus';
  @override
  String get takenAmount => 'Võetud kogus';
  @override
  String get wastedAmount => 'Raisku läinud kogus';
  @override
  String get addWastedAmount => 'Lisa raisku läinud kogus';
  @override
  String get none => 'Puudub';
  @override
  String get clear => 'Tühjenda';
  @override
  String get supplyItem => 'Varu';
  @override
  String get chooseItem => 'Vali ese';
  @override
  String get noItemsToAdd => 'Esemeid pole saadaval';
  @override
  String get injectionSide => 'Süstimise pool';
  @override
  String get deleteIntake => 'Kas kustutada see manustamine?';
  @override
  String takeMedication({required Object scheduleName}) =>
      'Võta ${scheduleName}';
  @override
  String get takeIntake => 'Pane manustamine kirja';
  @override
  String get intakeRecorded => 'Manustamine on kirjas';
  @override
  String get deadSpace => 'Surnud ruum';
  @override
  String get addDeadSpace => 'Lisa surnud ruum';
  @override
  String get suggested => 'Soovitatud';
  @override
  String get deadSpaceStandard => 'Tavaline';
  @override
  String get deadSpaceLowDeadSpaceSyringe => 'Väikese surnud ruumiga süstal';
  @override
  String get deadSpaceLowDeadSpaceNeedle => 'Väikese surnud ruumiga nõel';
  @override
  String get deadSpaceFixedNeedle => 'Fikseeritud nõelaga süstal';
  @override
  String get deadSpaceCustom => 'Kohandatud';
  @override
  String get enterDeadSpace => 'Sisesta surnud ruum';
  @override
  String get notes => 'Märkmed';
  @override
  String get injectionType => 'Süsti tüüp';
  @override
  String get intramuscular => 'Lihasesisene';
  @override
  String get subcutaneous => 'Nahaalune';
  @override
  String get empty_levels =>
      'Alustamiseks lisa vereanalüüs või pane kirja östradiooli süst';
  @override
  String get bloodTestsTitle => 'Vereanalüüsid';
  @override
  String get estradiolLevelsTitle => 'Östradiooli tasemed';
  @override
  String get week => 'N';
  @override
  String get twoWeeks => '2 N';
  @override
  String get threeMonths => '3 K';
  @override
  String get sixMonths => '6 K';
  @override
  String get month => 'K';
  @override
  String get year => 'A';
  @override
  String get empty_blood_tests =>
      'Tehtud vereanalüüsid ilmuvad siia. Alusta nupust Lisa!';
  @override
  String get addBloodTest => 'Lisa vereanalüüs';
  @override
  String get editBloodTest => 'Muuda vereanalüüsi';
  @override
  String get newBloodTest => 'Uus vereanalüüs';
  @override
  String get deleteBloodTest => 'Kas kustutada see vereanalüüs?';
  @override
  String get estradiolLevelLabel => 'Östradiooli tase';
  @override
  String get testosteroneLevelLabel => 'Testosterooni tase';
  @override
  String get bloodTestDateLabel => 'Analüüsi kuupäev';
  @override
  String chartNowConcentration({required Object value}) => 'Praegu ${value}';
  @override
  String get empty_supplies => 'Varusid pole. Alustamiseks lisa ese.';
  @override
  String get newItem => 'Uus ese';
  @override
  String get adminRoute => 'Manustamisviis';
  @override
  String get totalAmount => 'Kogus kokku';
  @override
  String get concentration => 'Kontsentratsioon';
  @override
  String dosePerUnitLabel({required Object unit}) =>
      'Annus ühiku ${unit} kohta';
  @override
  String get editItem => 'Muuda eset';
  @override
  String get usedAmount => 'Kasutatud kogus';
  @override
  String deleteItem({required Object name}) => 'Kas kustutada ${name}?';
  @override
  String get allItemsFilter => 'Kõik';
  @override
  String get medicationItemsFilter => 'Ravimid';
  @override
  String get genericItems => 'Tarvikud';
  @override
  String get medicationItemType => 'Ravim';
  @override
  String get genericItemType => 'Tarvik';
  @override
  String get supplyType => 'Tüüp';
  @override
  String get syringe => 'Süstlad';
  @override
  String get wipe => 'Puhastuslapid';
  @override
  String get needle => 'Nõelad';
  @override
  String get gloves => 'Kindad';
  @override
  String get bandage => 'Plaastrid';
  @override
  String get syringeType => 'Süstla tüüp';
  @override
  String get needleType => 'Nõela tüüp';
  @override
  String get notSpecified => 'Määramata';
  @override
  String get syringeTypeStandard => 'Tavaline';
  @override
  String get syringeTypeLowDeadSpace => 'Väike surnud ruum';
  @override
  String get syringeTypeFixedNeedle => 'Fikseeritud nõel';
  @override
  String get needleTypeStandard => 'Tavaline';
  @override
  String get needleTypeLowDeadSpace => 'Väike surnud ruum';
  @override
  String get add => 'Lisa';
  @override
  String get save => 'Salvesta';
  @override
  String get cancel => 'Tühista';
  @override
  String get ok => 'Sobib';
  @override
  String get next => 'Edasi';
  @override
  String get delete => 'Kustuta';
  @override
  String get deleteElement => 'Kas kustutada see ese?';
  @override
  String get irreversibleAction => 'Seda tegevust ei saa tagasi võtta.';
  @override
  String get name => 'Nimi';
  @override
  String get molecule => 'Molekul';
  @override
  String get ester => 'Ester';
  @override
  String get estradiol => 'Östradiool';
  @override
  String get progesterone => 'Progesteroon';
  @override
  String get testosterone => 'Testosteroon';
  @override
  String get nandrolone => 'Nandroloon';
  @override
  String get dihydrotestosterone => 'Dihüdrotestosteroon';
  @override
  String get spironolactone => 'Spironolaktoon';
  @override
  String get cyproteroneAcetate => 'Tsüproteroonatsetaat';
  @override
  String get leuprorelinAcetate => 'Leuproreliinatsetaat';
  @override
  String get bicalutamide => 'Bikalutamiid';
  @override
  String get decapeptyl => 'Decapeptyl';
  @override
  String get raloxifene => 'Raloksifeen';
  @override
  String get tamoxifen => 'Tamoksifeen';
  @override
  String get finasteride => 'Finasteriid';
  @override
  String get dutasteride => 'Dutasteriid';
  @override
  String get minoxidil => 'Minoksidiil';
  @override
  String get pioglitazone => 'Pioglitasoon';
  @override
  String get enanthate => 'Enantaat';
  @override
  String get valerate => 'Valeraat';
  @override
  String get cypionate => 'Tsüpionaat';
  @override
  String get undecylate => 'Undetsülaat';
  @override
  String get benzoate => 'Bensoaat';
  @override
  String get cypionateSuspension => 'Tsüpionaadi suspensioon';
  @override
  String get medicationEstradiolEnanthate => 'Östradioolenantaat';
  @override
  String get medicationEstradiolValerate => 'Östradioolvaleraat';
  @override
  String get medicationEstradiolCypionate => 'Östradiooltsüpionaat';
  @override
  String get medicationEstradiolUndecylate => 'Östradioolundetsülaat';
  @override
  String get medicationEstradiolBenzoate => 'Östradioolbensoaat';
  @override
  String get medicationEstradiolCypionateSuspension =>
      'Östradiooltsüpionaadi suspensioon';
  @override
  String get medicationTestosteroneEnanthate => 'Testosteroonenantaat';
  @override
  String get medicationTestosteroneValerate => 'Testosteroonvaleraat';
  @override
  String get medicationTestosteroneCypionate => 'Testosteroontsüpionaat';
  @override
  String get medicationTestosteroneUndecylate => 'Testosteroonundetsülaat';
  @override
  String get medicationTestosteroneBenzoate => 'Testosteroonbensoaat';
  @override
  String get medicationTestosteroneCypionateSuspension =>
      'Testosteroontsüpionaadi suspensioon';
  @override
  String get injection => 'Süst';
  @override
  String get oral => 'Suukaudne';
  @override
  String get sublingual => 'Keelealune';
  @override
  String get patch => 'Plaaster';
  @override
  String get gel => 'Geel';
  @override
  String get implant => 'Implantaat';
  @override
  String get suppository => 'Suposiit';
  @override
  String get transdermalSpray => 'Nahale pihustatav sprei';
  @override
  String get transdermalDrops => 'Nahale kantavad tilgad';
  @override
  String get deliveryForm => 'Vorm';
  @override
  String get deliveryFormPump => 'Pump';
  @override
  String get deliveryFormSachet => 'Kotike';
  @override
  String get deliveryFormGram => 'Tuub';
  @override
  String get valueComparisonEqual => 'Võrdne';
  @override
  String get valueComparisonBelow => 'Võrdne või väiksem';
  @override
  String get valueComparisonAbove => 'Võrdne või suurem';
  @override
  String get injectionSideLeft => 'Vasak';
  @override
  String get injectionSideRight => 'Parem';
  @override
  String get placementLeft => 'Vasak pool';
  @override
  String get placementRight => 'Parem pool';
  @override
  String get placementLeftThigh => 'Vasak reis';
  @override
  String get placementRightThigh => 'Parem reis';
  @override
  String get placementLeftArm => 'Vasak käsivars';
  @override
  String get placementRightArm => 'Parem käsivars';
  @override
  String get placementLeftButtock => 'Vasak tuhar';
  @override
  String get placementRightButtock => 'Parem tuhar';
  @override
  String get placementLeftAbdomen => 'Kõhu vasak pool';
  @override
  String get placementRightAbdomen => 'Kõhu parem pool';
  @override
  String get applicationSites => 'Manustamiskohad';
  @override
  String get applicationSitesDescription => 'Halda kohti, mille vahel vahetad';
  @override
  String get applicationSitesInstructions =>
      'Halda kohti, mille vahel vahetad. Kohti soovitatakse sinu manustamiste ajaloo põhjal. Järjestuse muutmiseks hoia all.';
  @override
  String get addApplicationSite => 'Lisa koht';
  @override
  String get customSiteLabel => 'Kohandatud koha nimi';
  @override
  String get noApplicationSitesYet => 'Kohti veel pole';
  @override
  String get addSiteToGetStarted => 'Alustamiseks lisa allpool koht.';
  @override
  String get placementSuggestionPerScheduleTitle => 'Soovita graafiku kaupa';
  @override
  String get placementSuggestionPerScheduleDescription =>
      'Soovita järgmist kohta ainult selle graafiku ajaloo põhjal.';
  @override
  String get requiredField => 'Kohustuslik väli';
  @override
  String get mustBePositiveNumber => 'Peab olema positiivne arv';
  @override
  String get mustBeBetween1And28 => 'Peab olema vahemikus 1 kuni 28';
  @override
  String mustBeAtMost({required Object max}) => 'Võib olla kõige rohkem ${max}';
  @override
  String get invalidTotalAmount => 'Vigane kogus kokku';
  @override
  String get cannotExceedTotalCapacity => 'Ei tohi ületada kogumahtu';
  @override
  String get calculatorTickValue => 'Ühe kriipsu väärtus';
  @override
  String get calculatorTicks => 'kriipsu';
  @override
  String get calculatorMolarMass => 'Molaarmass';
  @override
  String get calculatorEnterEstradiol => 'Sinu östradiooli tase';
  @override
  String get calculatorEnterTestosterone => 'Sinu testosterooni tase';
  @override
  String get levelCalculator => 'Tasemete kalkulaator';
  @override
  String get doseConcentration => 'Kontsentratsioon';
  @override
  String get decimalSeparator => 'Kümnendkohtade eraldaja';
  @override
  String get decimalPoint => 'Punkt (0.5)';
  @override
  String get decimalComma => 'Koma (0,5)';
  @override
  String get levelsWidgetTitle => 'Östradiooli tasemed';
  @override
  String get levelsWidgetDescription =>
      'Näitab sinu hinnangulist östradiooli taset praeguse hetke ümber';
  @override
  String get levelsWidgetPreviewSample => 'Praegu 182 pg/mL';
  @override
  String get chartFutureIntake => '(tulevane manustamine)';
  @override
  String get bloodTestSimulated => 'Simuleeritud';
  @override
  String get bloodTestMissingIntakes =>
      'Ei kasutata kalibreerimiseks: varasemad manustamised puuduvad';
  @override
  String get bloodTestNotExact =>
      'Ei kasutata kalibreerimiseks: tase ei ole täpne';
  @override
  String get simulateFutureIntake => 'Simuleeri tulevast manustamist';
  @override
  String get simulateRecurringIntakes => 'Simuleeri korduvalt';
  @override
  String daysAgoCount({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('et'))(
        count,
        one: '${count} päev tagasi',
        other: '${count} päeva tagasi',
      );
  @override
  String inDaysCount({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('et'))(
        count,
        one: '${count} päeva pärast',
        other: '${count} päeva pärast',
      );
  @override
  String scheduleFrequencyEveryNDays({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('et'))(
        count,
        one: 'Iga päev',
        other: 'Iga ${count} päeva järel',
      );
  @override
  String schedulesCreated({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('et'))(
        count,
        one: '${count} on loodud',
        other: '${count} on loodud',
      );
  @override
  String scheduleFrequencyOnDayEveryNMonths(
          {required num count, required Object day}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('et'))(
        count,
        one: '${day}. päeval, iga kuu',
        other: '${day}. päeval, iga ${count} kuu järel',
      );
  @override
  String onHrtForDays({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('et'))(
        count,
        one: 'HAR-il 1 päev',
        other: 'HAR-il ${count} päeva',
      );
  @override
  String onHrtForWeeks({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('et'))(
        count,
        one: 'HAR-il 1 nädal',
        other: 'HAR-il ${count} nädalat',
      );
  @override
  String onHrtForMonths({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('et'))(
        count,
        one: 'HAR-il 1 kuu',
        other: 'HAR-il ${count} kuud',
      );
  @override
  String onHrtForYears({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('et'))(
        count,
        one: 'HAR-il 1 aasta',
        other: 'HAR-il ${count} aastat',
      );
  @override
  String intakesLoggedCount({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('et'))(
        count,
        one: '1 manustamine kirjas',
        other: '${count} manustamist kirjas',
      );
  @override
  String remaining({required num count, required Object unit}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('et'))(
        count,
        one: '${count} ${unit} alles',
        other: '${count} ${unit} alles',
      );
  @override
  String syringeRemaining({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('et'))(
        count,
        one: '1 süstal alles',
        other: '${count} süstalt alles',
      );
  @override
  String wipeRemaining({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('et'))(
        count,
        one: '1 puhastuslapp alles',
        other: '${count} puhastuslappi alles',
      );
  @override
  String needleRemaining({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('et'))(
        count,
        one: '1 nõel alles',
        other: '${count} nõela alles',
      );
  @override
  String glovesRemaining({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('et'))(
        count,
        one: '1 kinnas alles',
        other: '${count} kinnast alles',
      );
  @override
  String bandageRemaining({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('et'))(
        count,
        one: '1 plaaster alles',
        other: '${count} plaastrit alles',
      );
  @override
  String administrationRouteUnitPill({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('et'))(
        count,
        one: 'tablett',
        other: 'tabletti',
      );
  @override
  String administrationRouteUnitPatch({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('et'))(
        count,
        one: 'plaaster',
        other: 'plaastrit',
      );
  @override
  String administrationRouteUnitPump({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('et'))(
        count,
        one: 'pumbavajutus',
        other: 'pumbavajutust',
      );
  @override
  String administrationRouteUnitSachet({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('et'))(
        count,
        one: 'kotike',
        other: 'kotikest',
      );
  @override
  String administrationRouteUnitGram({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('et'))(
        count,
        one: 'gramm',
        other: 'grammi',
      );
  @override
  String administrationRouteUnitImplant({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('et'))(
        count,
        one: 'implantaat',
        other: 'implantaati',
      );
  @override
  String administrationRouteUnitSuppository({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('et'))(
        count,
        one: 'suposiit',
        other: 'suposiiti',
      );
  @override
  String administrationRouteUnitSpray({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('et'))(
        count,
        one: 'pihustus',
        other: 'pihustust',
      );
}

/// The flat map containing all translations for locale <et>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsEt {
  dynamic _flatMapFunction(String path) {
    return switch (path) {
      'goToSettings' => 'Ava seadistused',
      'settingsTitle' => 'Seadistused',
      'notifications' => 'Teavitused',
      'appTitle' => 'Mona',
      'nav_home' => 'Mona',
      'nav_supplies' => 'Varud',
      'yesterday' => 'eile',
      'tomorrow' => 'homme',
      'lastTaken' => 'Viimati võetud',
      'neverTakenYet' => 'Pole kunagi võetud',
      'scheduleFrequencyDaily' => 'Iga päev',
      'scheduleFrequencyDailyDescription' => 'Iga päev kindlal ajal',
      'scheduleFrequencyInterval' => 'Välp',
      'scheduleFrequencyIntervalDescription' => 'Iga paari päeva järel',
      'language' => 'Keel',
      'languageFollowDevice' => 'Järgi seadme keelt',
      'enableNotifications' => 'Võta teavitused kasutusele',
      'enableNotificationsDescription' => 'Saada meeldetuletusi',
      'asNeeded' => 'Vastavalt vajadusele',
      'taken' => 'Võetud',
      'appVersion' => ({required Object version}) => 'Mona versioon ${version}',
      'exportFailed' => ({required Object error}) =>
          'Eksportimine ei õnnestunud: ${error}',
      'importDataTitle' => 'Impordi andmed',
      'importDataSubtitle' => 'Taasta andmed JSON-vormingus varukoopiast',
      'allDone' => 'Kõik on tehtud!',
      'newUpdateAvailable' => 'Saadaval on uuendus!',
      'upcoming' => 'Õige pea',
      'schedulesAndNotifications' => 'Graafikud ja teavitused',
      'general' => 'Üldine',
      'schedules' => 'Ajastamine',
      'noSchedules' => 'Pole ajastatud',
      'nav_intakes' => 'Manustamised',
      'nav_levels' => 'Tasemed',
      'takeAnIntake' => 'Lisa manustamine',
      'addAnItem' => 'Lisa ese',
      'empty_home' => 'Alustuseks lisa seadistustes graafik',
      'noIntakesDue' => 'Täna pole ühtegi manustamist',
      'scheduleFrequencyWeekly' => 'Iga nädal',
      'scheduleFrequencyWeeklyDescription' => 'Kindlatel nädalapäevadel',
      'scheduleFrequencyMonthly' => 'Iga kuu',
      'scheduleFrequencyMonthlyDescription' => 'Samal päeval igas kuus',
      'scheduleFrequencyAsNeeded' => 'Vastavalt vajadusele',
      'scheduleFrequencyAsNeededDescription' => 'Kindel graafik puudub',
      'anchorToLastIntake' => 'Arvuta ümber viimase manustamise põhjal',
      'anchorToLastIntakeDescription' =>
        'Ajastab järgmise manustamise täisvälba võrra pärast viimast manustamist',
      'notificationsDisabledTitle' => 'Teavitused on välja lülitatud',
      'clickToOpenSettings' => 'Seadistuste avamiseks klõpsa',
      'exactRemindersDisabled' =>
        'Täpsed meeldetuletuste ajad on välja lülitatud',
      'remindersDelayed' =>
        'Meeldetuletused võivad veidi hilineda. Seadistuste avamiseks puuduta.',
      'medicalSettings' => 'Meditsiinilised seadistused',
      'theme' => 'Teema',
      'themeCustomizeColors' => 'Kohanda rakenduse värve',
      'customThemeEnabled' => 'Kohandatud teema',
      'themeGenerate' => 'Loo',
      'themeVariant' => 'Variant',
      'themeContrast' => 'Kontrastsus',
      'themeContrastStandard' => 'Tavaline',
      'themeContrastMedium' => 'Keskmine',
      'themeContrastHigh' => 'Kõrge',
      'autoUpdate' => 'Automaatne uuendamine',
      'autoUpdateDescription' =>
        'Kontrolli rakenduse käivitamisel automaatselt uuendusi',
      'checkForUpdates' => 'Kontrolli uuendusi',
      'checkForUpdatesDescription' =>
        'Kontrolli uusimat versiooni käsitsi\nSee loob internetiühenduse\n(Andmeid ei saadeta)',
      'getInvolved' => 'Löö kaasa',
      'reportBug' => 'Teata veast',
      'reportBugDescription' => 'Ava GitHubis veateade',
      'translateApp' => 'Tõlgi rakendust',
      'translateAppDescription' => 'Aita Monat Weblate\'is tõlkida',
      'missingTranslation' => 'Kas mõni tõlge on puudu?',
      'donate' => 'Anneta',
      'donateDescription' => 'Toeta Monat Ko-fi kaudu',
      'backupSaved' => 'Varukoopia on salvestatud',
      'importDataOverwriteWarning' =>
        'See kirjutab kõik sinu praegused andmed varukoopiaga üle. Seda tegevust ei saa tagasi võtta. Kas soovid jätkata?',
      'importConfirm' => 'Impordi',
      'importSuccessfulTitle' => 'Importimine õnnestus',
      'importRestartRequired' =>
        'Taastatud andmete rakendamiseks käivita rakendus uuesti.',
      'closeApp' => 'Sulge rakendus',
      'importFailed' => ({required Object error}) =>
          'Importimine ei õnnestunud: ${error}',
      'updates' => 'Uuendused',
      'dataManagement' => 'Andmehaldus',
      'exportDataTitle' => 'Ekspordi andmed',
      'exportDataSubtitle' => 'Salvesta oma andmed JSON-faili',
      'units' => 'Ühikud',
      'updateNoCompatibleApk' => 'Sinu seadmele sobivat uuendust ei leitud.',
      'updateAppUpToDate' => 'Sinu rakendus on ajakohane!',
      'updateCheckNetworkError' => 'Uuendusi ei õnnestunud praegu kontrollida.',
      'updateDialogTitle' => 'Uuendus on saadaval',
      'updateDialogBody' => (
              {required Object latest, required Object current}) =>
          'Versioon ${latest} on saadaval! (Praegune: ${current})\n\nSinu seadmega ühilduv uuendus on paigaldamiseks valmis.',
      'updateDownloadAndInstall' => 'Laadi alla ja paigalda',
      'updateInstallPermissionRequired' =>
        'Uuenduste paigaldamiseks on vaja luba.',
      'updateDownloadingTitle' => 'Uuenduse allalaadimine...',
      'updateFailedOpenInstaller' => ({required Object message}) =>
          'Paigaldaja avamine ei õnnestunud: ${message}',
      'updateDownloadFailed' =>
        'Allalaadimine ei õnnestunud. Palun kontrolli ühendust.',
      'secretSettings' => 'Salajased seadistused',
      'slimeMode' => 'Lima režiim',
      'notificationMedicationReminderTitle' =>
        ({required Object scheduleName}) => 'Aeg võtta ${scheduleName}',
      'notificationMedicationReminderBodyDate' => ({required Object date}) =>
          'Ajastatud kuupäevaks ${date}',
      'notificationMedicationReminderBodyTime' => ({required Object time}) =>
          'Ajastatud kellaajaks ${time}',
      'notificationMedicationReminderBodyWeekday' =>
        ({required Object weekday}) => 'Ajastatud päevaks ${weekday}',
      'addSchedule' => 'Lisa graafik',
      'addScheduleToGetStarted' => 'Alustamiseks lisa graafik.',
      'newSchedule' => 'Uus graafik',
      'every' => 'Iga',
      'days' => 'päeva',
      'dayOfMonth' => 'Kuupäev',
      'months' => 'kuud',
      'startDate' => 'Alguskuupäev',
      'pickATime' => 'Vali kellaaeg',
      'addIntakeTime' => 'Lisa kellaaeg',
      'editScheduleInfo' => 'Muuda graafiku teavet',
      'scheduling' => 'Ajastamine',
      'editSchedule' => 'Muuda graafikut',
      'deleteSchedule' => ({required Object name}) => 'Kas kustutada ${name}?',
      'addNotification' => 'Lisa teavitus',
      'empty_intakes' => 'Tehtud manustamised ilmuvad siia',
      'LevelsCalibration' => 'Kalibreerimine',
      'LevelsCalibrationDescription' =>
        'Kalibreeri simulaatorit vereanalüüside põhjal',
      'HrtCounter' => 'Aeg HAR-il',
      'HrtCounterDescription' =>
        'Näita, kui kaua oled HAR-il olnud ja mitu manustamist kokku on',
      'hrtStartDate' => 'HAR-i alguskuupäev',
      'hrtStartDateDefault' => 'Sinu esimese manustamise kuupäev',
      'hrtWidgetPlaceholder' => 'Esimese manustamise kirjapanekuks ava Mona',
      'hrtWidgetPreviewSample' => 'HAR-il 8 kuud',
      'hrtWidgetPreviewIntakeSample' => '16 manustamist kirjas',
      'startOfDay' => 'Päeva algus',
      'startOfDayDescription' => ({required Object time}) =>
          'Aeg enne kella ${time} läheb eelmise päeva arvele',
      'chooseSchedule' => 'Vali graafik',
      'addSchedulesFirst' => 'Lisa kõigepealt graafikud.',
      'editIntake' => 'Muuda manustamist',
      'date' => 'Kuupäev',
      'amount' => 'Kogus',
      'takenAmount' => 'Võetud kogus',
      'wastedAmount' => 'Raisku läinud kogus',
      'addWastedAmount' => 'Lisa raisku läinud kogus',
      'none' => 'Puudub',
      'clear' => 'Tühjenda',
      'supplyItem' => 'Varu',
      'chooseItem' => 'Vali ese',
      'noItemsToAdd' => 'Esemeid pole saadaval',
      'injectionSide' => 'Süstimise pool',
      'deleteIntake' => 'Kas kustutada see manustamine?',
      'takeMedication' => ({required Object scheduleName}) =>
          'Võta ${scheduleName}',
      'takeIntake' => 'Pane manustamine kirja',
      'intakeRecorded' => 'Manustamine on kirjas',
      'deadSpace' => 'Surnud ruum',
      'addDeadSpace' => 'Lisa surnud ruum',
      'suggested' => 'Soovitatud',
      'deadSpaceStandard' => 'Tavaline',
      'deadSpaceLowDeadSpaceSyringe' => 'Väikese surnud ruumiga süstal',
      'deadSpaceLowDeadSpaceNeedle' => 'Väikese surnud ruumiga nõel',
      'deadSpaceFixedNeedle' => 'Fikseeritud nõelaga süstal',
      'deadSpaceCustom' => 'Kohandatud',
      'enterDeadSpace' => 'Sisesta surnud ruum',
      'notes' => 'Märkmed',
      'injectionType' => 'Süsti tüüp',
      'intramuscular' => 'Lihasesisene',
      'subcutaneous' => 'Nahaalune',
      'empty_levels' =>
        'Alustamiseks lisa vereanalüüs või pane kirja östradiooli süst',
      'bloodTestsTitle' => 'Vereanalüüsid',
      'estradiolLevelsTitle' => 'Östradiooli tasemed',
      'week' => 'N',
      'twoWeeks' => '2 N',
      'threeMonths' => '3 K',
      'sixMonths' => '6 K',
      'month' => 'K',
      'year' => 'A',
      'empty_blood_tests' =>
        'Tehtud vereanalüüsid ilmuvad siia. Alusta nupust Lisa!',
      'addBloodTest' => 'Lisa vereanalüüs',
      'editBloodTest' => 'Muuda vereanalüüsi',
      'newBloodTest' => 'Uus vereanalüüs',
      'deleteBloodTest' => 'Kas kustutada see vereanalüüs?',
      'estradiolLevelLabel' => 'Östradiooli tase',
      'testosteroneLevelLabel' => 'Testosterooni tase',
      'bloodTestDateLabel' => 'Analüüsi kuupäev',
      'chartNowConcentration' => ({required Object value}) => 'Praegu ${value}',
      'empty_supplies' => 'Varusid pole. Alustamiseks lisa ese.',
      'newItem' => 'Uus ese',
      'adminRoute' => 'Manustamisviis',
      'totalAmount' => 'Kogus kokku',
      'concentration' => 'Kontsentratsioon',
      'dosePerUnitLabel' => ({required Object unit}) =>
          'Annus ühiku ${unit} kohta',
      'editItem' => 'Muuda eset',
      'usedAmount' => 'Kasutatud kogus',
      'deleteItem' => ({required Object name}) => 'Kas kustutada ${name}?',
      'allItemsFilter' => 'Kõik',
      'medicationItemsFilter' => 'Ravimid',
      'genericItems' => 'Tarvikud',
      'medicationItemType' => 'Ravim',
      'genericItemType' => 'Tarvik',
      'supplyType' => 'Tüüp',
      'syringe' => 'Süstlad',
      'wipe' => 'Puhastuslapid',
      'needle' => 'Nõelad',
      'gloves' => 'Kindad',
      'bandage' => 'Plaastrid',
      'syringeType' => 'Süstla tüüp',
      'needleType' => 'Nõela tüüp',
      'notSpecified' => 'Määramata',
      'syringeTypeStandard' => 'Tavaline',
      'syringeTypeLowDeadSpace' => 'Väike surnud ruum',
      'syringeTypeFixedNeedle' => 'Fikseeritud nõel',
      'needleTypeStandard' => 'Tavaline',
      'needleTypeLowDeadSpace' => 'Väike surnud ruum',
      'add' => 'Lisa',
      'save' => 'Salvesta',
      'cancel' => 'Tühista',
      'ok' => 'Sobib',
      'next' => 'Edasi',
      'delete' => 'Kustuta',
      'deleteElement' => 'Kas kustutada see ese?',
      'irreversibleAction' => 'Seda tegevust ei saa tagasi võtta.',
      'name' => 'Nimi',
      'molecule' => 'Molekul',
      'ester' => 'Ester',
      'estradiol' => 'Östradiool',
      'progesterone' => 'Progesteroon',
      'testosterone' => 'Testosteroon',
      'nandrolone' => 'Nandroloon',
      'dihydrotestosterone' => 'Dihüdrotestosteroon',
      'spironolactone' => 'Spironolaktoon',
      'cyproteroneAcetate' => 'Tsüproteroonatsetaat',
      'leuprorelinAcetate' => 'Leuproreliinatsetaat',
      'bicalutamide' => 'Bikalutamiid',
      'decapeptyl' => 'Decapeptyl',
      'raloxifene' => 'Raloksifeen',
      'tamoxifen' => 'Tamoksifeen',
      'finasteride' => 'Finasteriid',
      'dutasteride' => 'Dutasteriid',
      'minoxidil' => 'Minoksidiil',
      'pioglitazone' => 'Pioglitasoon',
      'enanthate' => 'Enantaat',
      'valerate' => 'Valeraat',
      'cypionate' => 'Tsüpionaat',
      'undecylate' => 'Undetsülaat',
      'benzoate' => 'Bensoaat',
      'cypionateSuspension' => 'Tsüpionaadi suspensioon',
      'medicationEstradiolEnanthate' => 'Östradioolenantaat',
      'medicationEstradiolValerate' => 'Östradioolvaleraat',
      'medicationEstradiolCypionate' => 'Östradiooltsüpionaat',
      'medicationEstradiolUndecylate' => 'Östradioolundetsülaat',
      'medicationEstradiolBenzoate' => 'Östradioolbensoaat',
      'medicationEstradiolCypionateSuspension' =>
        'Östradiooltsüpionaadi suspensioon',
      'medicationTestosteroneEnanthate' => 'Testosteroonenantaat',
      'medicationTestosteroneValerate' => 'Testosteroonvaleraat',
      'medicationTestosteroneCypionate' => 'Testosteroontsüpionaat',
      'medicationTestosteroneUndecylate' => 'Testosteroonundetsülaat',
      'medicationTestosteroneBenzoate' => 'Testosteroonbensoaat',
      'medicationTestosteroneCypionateSuspension' =>
        'Testosteroontsüpionaadi suspensioon',
      'injection' => 'Süst',
      'oral' => 'Suukaudne',
      'sublingual' => 'Keelealune',
      'patch' => 'Plaaster',
      'gel' => 'Geel',
      'implant' => 'Implantaat',
      'suppository' => 'Suposiit',
      'transdermalSpray' => 'Nahale pihustatav sprei',
      'transdermalDrops' => 'Nahale kantavad tilgad',
      'deliveryForm' => 'Vorm',
      'deliveryFormPump' => 'Pump',
      'deliveryFormSachet' => 'Kotike',
      'deliveryFormGram' => 'Tuub',
      'valueComparisonEqual' => 'Võrdne',
      'valueComparisonBelow' => 'Võrdne või väiksem',
      'valueComparisonAbove' => 'Võrdne või suurem',
      'injectionSideLeft' => 'Vasak',
      'injectionSideRight' => 'Parem',
      'placementLeft' => 'Vasak pool',
      'placementRight' => 'Parem pool',
      'placementLeftThigh' => 'Vasak reis',
      'placementRightThigh' => 'Parem reis',
      'placementLeftArm' => 'Vasak käsivars',
      'placementRightArm' => 'Parem käsivars',
      'placementLeftButtock' => 'Vasak tuhar',
      'placementRightButtock' => 'Parem tuhar',
      'placementLeftAbdomen' => 'Kõhu vasak pool',
      'placementRightAbdomen' => 'Kõhu parem pool',
      'applicationSites' => 'Manustamiskohad',
      'applicationSitesDescription' => 'Halda kohti, mille vahel vahetad',
      'applicationSitesInstructions' =>
        'Halda kohti, mille vahel vahetad. Kohti soovitatakse sinu manustamiste ajaloo põhjal. Järjestuse muutmiseks hoia all.',
      'addApplicationSite' => 'Lisa koht',
      'customSiteLabel' => 'Kohandatud koha nimi',
      'noApplicationSitesYet' => 'Kohti veel pole',
      'addSiteToGetStarted' => 'Alustamiseks lisa allpool koht.',
      'placementSuggestionPerScheduleTitle' => 'Soovita graafiku kaupa',
      'placementSuggestionPerScheduleDescription' =>
        'Soovita järgmist kohta ainult selle graafiku ajaloo põhjal.',
      'requiredField' => 'Kohustuslik väli',
      'mustBePositiveNumber' => 'Peab olema positiivne arv',
      'mustBeBetween1And28' => 'Peab olema vahemikus 1 kuni 28',
      'mustBeAtMost' => ({required Object max}) =>
          'Võib olla kõige rohkem ${max}',
      'invalidTotalAmount' => 'Vigane kogus kokku',
      'cannotExceedTotalCapacity' => 'Ei tohi ületada kogumahtu',
      'calculatorTickValue' => 'Ühe kriipsu väärtus',
      'calculatorTicks' => 'kriipsu',
      'calculatorMolarMass' => 'Molaarmass',
      'calculatorEnterEstradiol' => 'Sinu östradiooli tase',
      'calculatorEnterTestosterone' => 'Sinu testosterooni tase',
      'levelCalculator' => 'Tasemete kalkulaator',
      'doseConcentration' => 'Kontsentratsioon',
      'decimalSeparator' => 'Kümnendkohtade eraldaja',
      'decimalPoint' => 'Punkt (0.5)',
      'decimalComma' => 'Koma (0,5)',
      'levelsWidgetTitle' => 'Östradiooli tasemed',
      'levelsWidgetDescription' =>
        'Näitab sinu hinnangulist östradiooli taset praeguse hetke ümber',
      'levelsWidgetPreviewSample' => 'Praegu 182 pg/mL',
      'chartFutureIntake' => '(tulevane manustamine)',
      'bloodTestSimulated' => 'Simuleeritud',
      'bloodTestMissingIntakes' =>
        'Ei kasutata kalibreerimiseks: varasemad manustamised puuduvad',
      'bloodTestNotExact' => 'Ei kasutata kalibreerimiseks: tase ei ole täpne',
      'simulateFutureIntake' => 'Simuleeri tulevast manustamist',
      'simulateRecurringIntakes' => 'Simuleeri korduvalt',
      'daysAgoCount' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('et'))(
            count,
            one: '${count} päev tagasi',
            other: '${count} päeva tagasi',
          ),
      'inDaysCount' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('et'))(
            count,
            one: '${count} päeva pärast',
            other: '${count} päeva pärast',
          ),
      'scheduleFrequencyEveryNDays' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('et'))(
            count,
            one: 'Iga päev',
            other: 'Iga ${count} päeva järel',
          ),
      'schedulesCreated' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('et'))(
            count,
            one: '${count} on loodud',
            other: '${count} on loodud',
          ),
      'scheduleFrequencyOnDayEveryNMonths' => (
              {required num count, required Object day}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('et'))(
            count,
            one: '${day}. päeval, iga kuu',
            other: '${day}. päeval, iga ${count} kuu järel',
          ),
      'onHrtForDays' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('et'))(
            count,
            one: 'HAR-il 1 päev',
            other: 'HAR-il ${count} päeva',
          ),
      'onHrtForWeeks' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('et'))(
            count,
            one: 'HAR-il 1 nädal',
            other: 'HAR-il ${count} nädalat',
          ),
      'onHrtForMonths' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('et'))(
            count,
            one: 'HAR-il 1 kuu',
            other: 'HAR-il ${count} kuud',
          ),
      'onHrtForYears' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('et'))(
            count,
            one: 'HAR-il 1 aasta',
            other: 'HAR-il ${count} aastat',
          ),
      'intakesLoggedCount' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('et'))(
            count,
            one: '1 manustamine kirjas',
            other: '${count} manustamist kirjas',
          ),
      'remaining' => ({required num count, required Object unit}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('et'))(
            count,
            one: '${count} ${unit} alles',
            other: '${count} ${unit} alles',
          ),
      'syringeRemaining' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('et'))(
            count,
            one: '1 süstal alles',
            other: '${count} süstalt alles',
          ),
      'wipeRemaining' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('et'))(
            count,
            one: '1 puhastuslapp alles',
            other: '${count} puhastuslappi alles',
          ),
      'needleRemaining' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('et'))(
            count,
            one: '1 nõel alles',
            other: '${count} nõela alles',
          ),
      'glovesRemaining' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('et'))(
            count,
            one: '1 kinnas alles',
            other: '${count} kinnast alles',
          ),
      'bandageRemaining' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('et'))(
            count,
            one: '1 plaaster alles',
            other: '${count} plaastrit alles',
          ),
      'administrationRouteUnitPill' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('et'))(
            count,
            one: 'tablett',
            other: 'tabletti',
          ),
      'administrationRouteUnitPatch' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('et'))(
            count,
            one: 'plaaster',
            other: 'plaastrit',
          ),
      'administrationRouteUnitPump' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('et'))(
            count,
            one: 'pumbavajutus',
            other: 'pumbavajutust',
          ),
      'administrationRouteUnitSachet' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('et'))(
            count,
            one: 'kotike',
            other: 'kotikest',
          ),
      'administrationRouteUnitGram' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('et'))(
            count,
            one: 'gramm',
            other: 'grammi',
          ),
      'administrationRouteUnitImplant' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('et'))(
            count,
            one: 'implantaat',
            other: 'implantaati',
          ),
      'administrationRouteUnitSuppository' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('et'))(
            count,
            one: 'suposiit',
            other: 'suposiiti',
          ),
      'administrationRouteUnitSpray' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('et'))(
            count,
            one: 'pihustus',
            other: 'pihustust',
          ),
      _ => null,
    };
  }
}
