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
class TranslationsIt extends Translations
    with BaseTranslations<AppLocale, Translations> {
  /// You can call this constructor and build your own translation instance of this locale.
  /// Constructing via the enum [AppLocale.build] is preferred.
  TranslationsIt(
      {Map<String, Node>? overrides,
      PluralResolver? cardinalResolver,
      PluralResolver? ordinalResolver,
      TranslationMetadata<AppLocale, Translations>? meta})
      : assert(overrides == null,
            'Set "translation_overrides: true" in order to enable this feature.'),
        $meta = meta ??
            TranslationMetadata(
              locale: AppLocale.it,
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

  /// Metadata for the translations of <it>.
  @override
  final TranslationMetadata<AppLocale, Translations> $meta;

  /// Access flat map
  @override
  dynamic operator [](String key) =>
      $meta.getTranslation(key) ?? super.$meta.getTranslation(key);

  late final TranslationsIt _root = this; // ignore: unused_field

  @override
  TranslationsIt $copyWith(
          {TranslationMetadata<AppLocale, Translations>? meta}) =>
      TranslationsIt(meta: meta ?? this.$meta);

  // Translations
  @override
  String get appTitle => 'Mona';
  @override
  String get nav_home => 'Mona';
  @override
  String get nav_levels => 'Livelli';
  @override
  String get nav_intakes => 'Dosi';
  @override
  String get nav_supplies => 'Scorte';
  @override
  String get takeAnIntake => 'Registra una dose';
  @override
  String get addAnItem => 'Aggiungi qualcosa';
  @override
  String get empty_home => 'Per iniziare, crea una terapia nelle Impostazioni';
  @override
  String get allDone => 'Tutto fatto!';
  @override
  String get noIntakesDue => 'Nessuna dose da prendere oggi';
  @override
  String get upcoming => 'Prossime';
  @override
  String get asNeeded => 'Al bisogno';
  @override
  String get taken => 'Prese';
  @override
  String get yesterday => 'ieri';
  @override
  String get tomorrow => 'domani';
  @override
  String get lastTaken => 'Ultima dose';
  @override
  String get neverTakenYet => 'Ancora nessuna dose';
  @override
  String get scheduleFrequencyDaily => 'Giornaliera';
  @override
  String get scheduleFrequencyDailyDescription =>
      'Ogni giorno, a orari specifici';
  @override
  String get scheduleFrequencyInterval => 'Intervallo';
  @override
  String get scheduleFrequencyIntervalDescription => 'Ogni qualche giorno';
  @override
  String get scheduleFrequencyWeekly => 'Settimanalmente';
  @override
  String get scheduleFrequencyWeeklyDescription =>
      'Alcuni giorni della settimana';
  @override
  String get scheduleFrequencyMonthly => 'Mensile';
  @override
  String get scheduleFrequencyMonthlyDescription =>
      'Lo stesso giorno ogni mese';
  @override
  String get scheduleFrequencyAsNeeded => 'Al bisogno';
  @override
  String get scheduleFrequencyAsNeededDescription => 'Nessun orario fisso';
  @override
  String get newUpdateAvailable => 'È disponibile un nuovo aggiornamento!';
  @override
  String get goToSettings => 'Vai alle Impostazioni';
  @override
  String get settingsTitle => 'Impostazioni';
  @override
  String get notifications => 'Notifiche';
  @override
  String get schedulesAndNotifications => 'Terapie e notifiche';
  @override
  String get general => 'Generali';
  @override
  String get schedules => 'Terapie';
  @override
  String get noSchedules => 'Nessuna terapia';
  @override
  String get language => 'Lingua';
  @override
  String get languageFollowDevice => 'Segui la lingua del dispositivo';
  @override
  String get enableNotifications => 'Attiva le notifiche';
  @override
  String get enableNotificationsDescription => 'Invia promemoria';
  @override
  String get anchorToLastIntake => 'Ricalcola in base all\'ultima dose';
  @override
  String get anchorToLastIntakeDescription =>
      'Programma la dose successiva a un intervallo completo dall\'ultima che hai preso';
  @override
  String get notificationsDisabledTitle => 'Le notifiche sono disattivate';
  @override
  String get clickToOpenSettings => 'Tocca per aprire le impostazioni';
  @override
  String get exactRemindersDisabled =>
      'Gli orari esatti dei promemoria sono disattivati';
  @override
  String get remindersDelayed =>
      'I promemoria potrebbero arrivare con un leggero ritardo. Tocca per aprire le impostazioni.';
  @override
  String get medicalSettings => 'Impostazioni mediche';
  @override
  String get theme => 'Tema';
  @override
  String get themeCustomizeColors => 'Personalizza i colori dell\'app';
  @override
  String get customThemeEnabled => 'Tema personalizzato';
  @override
  String get themeGenerate => 'Genera';
  @override
  String get themeVariant => 'Variante';
  @override
  String get themeContrast => 'Contrasto';
  @override
  String get themeContrastStandard => 'Standard';
  @override
  String get themeContrastMedium => 'Medio';
  @override
  String get themeContrastHigh => 'Alto';
  @override
  String get autoUpdate => 'Aggiornamento automatico';
  @override
  String get autoUpdateDescription =>
      'Controlla automaticamente i nuovi aggiornamenti all\'avvio dell\'app';
  @override
  String get checkForUpdates => 'Controlla aggiornamenti';
  @override
  String get checkForUpdatesDescription =>
      'Controlla manualmente l\'ultima versione\nQuesto ti collegherà a Internet\n(Non verrà inviato alcun dato)';
  @override
  String appVersion({required Object version}) => 'Mona versione ${version}';
  @override
  String get getInvolved => 'Partecipa';
  @override
  String get reportBug => 'Segnala un bug';
  @override
  String get reportBugDescription => 'Apri una segnalazione su GitHub';
  @override
  String get translateApp => 'Traduci l\'app';
  @override
  String get translateAppDescription => 'Aiuta a tradurre Mona su Weblate';
  @override
  String get missingTranslation => 'Manca una traduzione?';
  @override
  String get donate => 'Dona';
  @override
  String get donateDescription => 'Sostieni Mona su Ko-fi';
  @override
  String get backupSaved => 'Backup salvato';
  @override
  String exportFailed({required Object error}) =>
      'Esportazione non riuscita: ${error}';
  @override
  String get importDataTitle => 'Importa dati';
  @override
  String get importDataSubtitle => 'Ripristina i dati da un backup JSON';
  @override
  String get importDataOverwriteWarning =>
      'Tutti i tuoi dati attuali verranno sovrascritti con il backup. Questa azione non può essere annullata. Vuoi continuare?';
  @override
  String get importConfirm => 'Importa';
  @override
  String get importSuccessfulTitle => 'Importazione riuscita';
  @override
  String get importRestartRequired =>
      'Riavvia l\'app per applicare i dati ripristinati.';
  @override
  String get closeApp => 'Chiudi l\'app';
  @override
  String importFailed({required Object error}) =>
      'Importazione non riuscita: ${error}';
  @override
  String get updates => 'Aggiornamenti';
  @override
  String get dataManagement => 'Gestione dei dati';
  @override
  String get exportDataTitle => 'Esporta dati';
  @override
  String get exportDataSubtitle => 'Salva i tuoi dati in un file JSON';
  @override
  String get units => 'Unità';
  @override
  String get updateNoCompatibleApk =>
      'Nessun aggiornamento compatibile con il tuo dispositivo.';
  @override
  String get updateAppUpToDate => 'La tua app è aggiornata!';
  @override
  String get updateCheckNetworkError =>
      'Al momento non è possibile controllare gli aggiornamenti.';
  @override
  String get updateDialogTitle => 'Aggiornamento disponibile';
  @override
  String updateDialogBody({required Object latest, required Object current}) =>
      'È disponibile la versione ${latest}! (Attuale: ${current})\n\nUn aggiornamento compatibile con il tuo dispositivo è pronto per essere installato.';
  @override
  String get updateDownloadAndInstall => 'Scarica e installa';
  @override
  String get updateInstallPermissionRequired =>
      'Serve un\'autorizzazione per installare gli aggiornamenti.';
  @override
  String get updateDownloadingTitle => 'Download dell\'aggiornamento...';
  @override
  String updateFailedOpenInstaller({required Object message}) =>
      'Impossibile aprire il programma di installazione: ${message}';
  @override
  String get updateDownloadFailed =>
      'Download non riuscito. Controlla la connessione.';
  @override
  String get secretSettings => 'Impostazioni segrete';
  @override
  String get slimeMode => 'Modalità slime';
  @override
  String notificationMedicationReminderTitle({required Object scheduleName}) =>
      'È ora di prendere ${scheduleName}';
  @override
  String notificationMedicationReminderBodyDate({required Object date}) =>
      'In programma per il ${date}';
  @override
  String notificationMedicationReminderBodyTime({required Object time}) =>
      'In programma per le ${time}';
  @override
  String notificationMedicationReminderBodyWeekday({required Object weekday}) =>
      'In programma per ${weekday}';
  @override
  String get addSchedule => 'Aggiungi una terapia';
  @override
  String get addScheduleToGetStarted => 'Aggiungi una terapia per iniziare.';
  @override
  String get newSchedule => 'Nuova terapia';
  @override
  String get every => 'Ogni';
  @override
  String get days => 'giorni';
  @override
  String get dayOfMonth => 'Giorno del mese';
  @override
  String get months => 'mesi';
  @override
  String get startDate => 'Data di inizio';
  @override
  String get pickATime => 'Scegli un orario';
  @override
  String get addIntakeTime => 'Aggiungi un orario';
  @override
  String get editScheduleInfo => 'Modifica le informazioni della terapia';
  @override
  String get scheduling => 'Programmazione';
  @override
  String get editSchedule => 'Modifica terapia';
  @override
  String deleteSchedule({required Object name}) => 'Eliminare ${name}?';
  @override
  String get addNotification => 'Aggiungi una notifica';
  @override
  String get empty_intakes => 'Le dosi prese compariranno qui';
  @override
  String get LevelsCalibration => 'Calibrazione';
  @override
  String get LevelsCalibrationDescription =>
      'Calibra il simulatore in base agli esami del sangue';
  @override
  String get HrtCounter => 'Tempo in TOS';
  @override
  String get HrtCounterDescription =>
      'Mostra da quanto tempo sei in TOS e il totale delle tue dosi';
  @override
  String get hrtStartDate => 'Data di inizio della TOS';
  @override
  String get hrtStartDateDefault => 'Data della tua prima dose';
  @override
  String get hrtWidgetPlaceholder =>
      'Apri Mona per registrare la tua prima dose';
  @override
  String get hrtWidgetPreviewSample => 'In TOS da 8 mesi';
  @override
  String get hrtWidgetPreviewIntakeSample => '16 dosi registrate';
  @override
  String get startOfDay => 'Inizio della giornata';
  @override
  String startOfDayDescription({required Object time}) =>
      'Il tempo prima delle ${time} conta per il giorno precedente';
  @override
  String get chooseSchedule => 'Scegli una terapia';
  @override
  String get addSchedulesFirst => 'Aggiungi prima delle terapie.';
  @override
  String get editIntake => 'Modifica dose';
  @override
  String get date => 'Data';
  @override
  String get amount => 'Quantità';
  @override
  String get takenAmount => 'Quantità presa';
  @override
  String get wastedAmount => 'Quantità sprecata';
  @override
  String get addWastedAmount => 'Aggiungi quantità sprecata';
  @override
  String get none => 'Nessuno';
  @override
  String get clear => 'Cancella';
  @override
  String get supplyItem => 'Scorta';
  @override
  String get chooseItem => 'Scegli un elemento';
  @override
  String get noItemsToAdd => 'Nessun elemento disponibile';
  @override
  String get injectionSide => 'Lato dell\'iniezione';
  @override
  String get deleteIntake => 'Eliminare questa dose?';
  @override
  String takeMedication({required Object scheduleName}) =>
      'Prendi ${scheduleName}';
  @override
  String get takeIntake => 'Registra la dose';
  @override
  String get intakeRecorded => 'Dose registrata';
  @override
  String get deadSpace => 'Spazio morto';
  @override
  String get addDeadSpace => 'Aggiungi spazio morto';
  @override
  String get suggested => 'Suggerito';
  @override
  String get deadSpaceStandard => 'Standard';
  @override
  String get deadSpaceLowDeadSpaceSyringe => 'Siringa a basso spazio morto';
  @override
  String get deadSpaceLowDeadSpaceNeedle => 'Ago a basso spazio morto';
  @override
  String get deadSpaceFixedNeedle => 'Siringa con ago fisso';
  @override
  String get deadSpaceCustom => 'Personalizzato';
  @override
  String get enterDeadSpace => 'Inserisci uno spazio morto';
  @override
  String get notes => 'Note';
  @override
  String get injectionType => 'Tipo di iniezione';
  @override
  String get intramuscular => 'Intramuscolare';
  @override
  String get subcutaneous => 'Sottocutanea';
  @override
  String get empty_levels =>
      'Aggiungi un esame del sangue o registra un\'iniezione di estradiolo per iniziare';
  @override
  String get bloodTestsTitle => 'Esami del sangue';
  @override
  String get estradiolLevelsTitle => 'Livelli di estradiolo';
  @override
  String get week => 'S';
  @override
  String get twoWeeks => '2 S';
  @override
  String get threeMonths => '3 M';
  @override
  String get sixMonths => '6 M';
  @override
  String get month => 'M';
  @override
  String get year => 'A';
  @override
  String get empty_blood_tests =>
      'Gli esami del sangue fatti compariranno qui. Inizia con il pulsante Aggiungi!';
  @override
  String get addBloodTest => 'Aggiungi un esame del sangue';
  @override
  String get editBloodTest => 'Modifica esame del sangue';
  @override
  String get newBloodTest => 'Nuovo esame del sangue';
  @override
  String get deleteBloodTest => 'Eliminare questo esame del sangue?';
  @override
  String get estradiolLevelLabel => 'Livello di estradiolo';
  @override
  String get testosteroneLevelLabel => 'Livello di testosterone';
  @override
  String get bloodTestDateLabel => 'Data dell\'esame';
  @override
  String chartNowConcentration({required Object value}) => 'Ora ${value}';
  @override
  String get empty_supplies =>
      'Nessuna scorta. Aggiungi un elemento per iniziare.';
  @override
  String get newItem => 'Nuovo elemento';
  @override
  String get adminRoute => 'Via di somministrazione';
  @override
  String get totalAmount => 'Quantità totale';
  @override
  String get concentration => 'Concentrazione';
  @override
  String dosePerUnitLabel({required Object unit}) => 'Dose per ${unit}';
  @override
  String get editItem => 'Modifica elemento';
  @override
  String get usedAmount => 'Quantità usata';
  @override
  String deleteItem({required Object name}) => 'Eliminare ${name}?';
  @override
  String get allItemsFilter => 'Tutto';
  @override
  String get medicationItemsFilter => 'Farmaci';
  @override
  String get genericItems => 'Materiale di consumo';
  @override
  String get medicationItemType => 'Farmaco';
  @override
  String get genericItemType => 'Materiale di consumo';
  @override
  String get supplyType => 'Tipo';
  @override
  String get syringe => 'Siringhe';
  @override
  String get wipe => 'Salviette';
  @override
  String get needle => 'Aghi';
  @override
  String get gloves => 'Guanti';
  @override
  String get bandage => 'Cerotti';
  @override
  String get syringeType => 'Tipo di siringa';
  @override
  String get needleType => 'Tipo di ago';
  @override
  String get notSpecified => 'Non specificato';
  @override
  String get syringeTypeStandard => 'Standard';
  @override
  String get syringeTypeLowDeadSpace => 'Basso spazio morto';
  @override
  String get syringeTypeFixedNeedle => 'Ago fisso';
  @override
  String get needleTypeStandard => 'Standard';
  @override
  String get needleTypeLowDeadSpace => 'Basso spazio morto';
  @override
  String get add => 'Aggiungi';
  @override
  String get save => 'Salva';
  @override
  String get cancel => 'Annulla';
  @override
  String get ok => 'OK';
  @override
  String get next => 'Avanti';
  @override
  String get delete => 'Elimina';
  @override
  String get deleteElement => 'Eliminare questo elemento?';
  @override
  String get irreversibleAction => 'Questa azione non può essere annullata.';
  @override
  String get name => 'Nome';
  @override
  String get molecule => 'Molecola';
  @override
  String get ester => 'Estere';
  @override
  String get estradiol => 'Estradiolo';
  @override
  String get progesterone => 'Progesterone';
  @override
  String get testosterone => 'Testosterone';
  @override
  String get nandrolone => 'Nandrolone';
  @override
  String get dihydrotestosterone => 'Diidrotestosterone';
  @override
  String get spironolactone => 'Spironolattone';
  @override
  String get cyproteroneAcetate => 'Ciproterone acetato';
  @override
  String get leuprorelinAcetate => 'Leuprorelina acetato';
  @override
  String get bicalutamide => 'Bicalutamide';
  @override
  String get decapeptyl => 'Decapeptyl';
  @override
  String get raloxifene => 'Raloxifene';
  @override
  String get tamoxifen => 'Tamoxifene';
  @override
  String get finasteride => 'Finasteride';
  @override
  String get dutasteride => 'Dutasteride';
  @override
  String get minoxidil => 'Minoxidil';
  @override
  String get pioglitazone => 'Pioglitazone';
  @override
  String get enanthate => 'Enantato';
  @override
  String get valerate => 'Valerato';
  @override
  String get cypionate => 'Cipionato';
  @override
  String get undecylate => 'Undecilato';
  @override
  String get benzoate => 'Benzoato';
  @override
  String get cypionateSuspension => 'Sospensione di cipionato';
  @override
  String get medicationEstradiolEnanthate => 'Estradiolo enantato';
  @override
  String get medicationEstradiolValerate => 'Estradiolo valerato';
  @override
  String get medicationEstradiolCypionate => 'Estradiolo cipionato';
  @override
  String get medicationEstradiolUndecylate => 'Estradiolo undecilato';
  @override
  String get medicationEstradiolBenzoate => 'Estradiolo benzoato';
  @override
  String get medicationEstradiolCypionateSuspension =>
      'Sospensione di estradiolo cipionato';
  @override
  String get medicationTestosteroneEnanthate => 'Testosterone enantato';
  @override
  String get medicationTestosteroneValerate => 'Testosterone valerato';
  @override
  String get medicationTestosteroneCypionate => 'Testosterone cipionato';
  @override
  String get medicationTestosteroneUndecylate => 'Testosterone undecilato';
  @override
  String get medicationTestosteroneBenzoate => 'Testosterone benzoato';
  @override
  String get medicationTestosteroneCypionateSuspension =>
      'Sospensione di testosterone cipionato';
  @override
  String get injection => 'Iniezione';
  @override
  String get oral => 'Orale';
  @override
  String get sublingual => 'Sublinguale';
  @override
  String get patch => 'Cerotto';
  @override
  String get gel => 'Gel';
  @override
  String get implant => 'Impianto';
  @override
  String get suppository => 'Supposta';
  @override
  String get transdermalSpray => 'Spray transdermico';
  @override
  String get transdermalDrops => 'Gocce transdermiche';
  @override
  String get deliveryForm => 'Forma';
  @override
  String get deliveryFormPump => 'Dosatore';
  @override
  String get deliveryFormSachet => 'Bustina';
  @override
  String get deliveryFormGram => 'Tubetto';
  @override
  String get valueComparisonEqual => 'Uguale a';
  @override
  String get valueComparisonBelow => 'Uguale o inferiore a';
  @override
  String get valueComparisonAbove => 'Uguale o superiore a';
  @override
  String get injectionSideLeft => 'Sinistra';
  @override
  String get injectionSideRight => 'Destra';
  @override
  String get placementLeft => 'Lato sinistro';
  @override
  String get placementRight => 'Lato destro';
  @override
  String get placementLeftThigh => 'Coscia sinistra';
  @override
  String get placementRightThigh => 'Coscia destra';
  @override
  String get placementLeftArm => 'Braccio sinistro';
  @override
  String get placementRightArm => 'Braccio destro';
  @override
  String get placementLeftButtock => 'Gluteo sinistro';
  @override
  String get placementRightButtock => 'Gluteo destro';
  @override
  String get placementLeftAbdomen => 'Addome sinistro';
  @override
  String get placementRightAbdomen => 'Addome destro';
  @override
  String get applicationSites => 'Siti di applicazione';
  @override
  String get applicationSitesDescription => 'Gestisci i siti tra cui alterni';
  @override
  String get applicationSitesInstructions =>
      'Gestisci i siti tra cui alterni. I siti vengono suggeriti in base alla cronologia delle tue dosi. Tieni premuto per riordinare.';
  @override
  String get addApplicationSite => 'Aggiungi sito';
  @override
  String get customSiteLabel => 'Nome del sito personalizzato';
  @override
  String get noApplicationSitesYet => 'Ancora nessun sito';
  @override
  String get addSiteToGetStarted => 'Aggiungi un sito qui sotto per iniziare.';
  @override
  String get placementSuggestionPerScheduleTitle => 'Suggerisci per terapia';
  @override
  String get placementSuggestionPerScheduleDescription =>
      'Basa il suggerimento del sito successivo solo sulla cronologia di questa terapia.';
  @override
  String get requiredField => 'Campo obbligatorio';
  @override
  String get mustBePositiveNumber => 'Deve essere un numero positivo';
  @override
  String get mustBeBetween1And28 => 'Deve essere compreso tra 1 e 28';
  @override
  String mustBeAtMost({required Object max}) => 'Deve essere al massimo ${max}';
  @override
  String get invalidTotalAmount => 'Quantità totale non valida';
  @override
  String get cannotExceedTotalCapacity => 'Non può superare la capacità totale';
  @override
  String get calculatorTickValue => 'Valore di 1 tacca';
  @override
  String get calculatorTicks => 'tacche';
  @override
  String get calculatorMolarMass => 'Massa molare';
  @override
  String get calculatorEnterEstradiol => 'Il tuo livello di estradiolo';
  @override
  String get calculatorEnterTestosterone => 'Il tuo livello di testosterone';
  @override
  String get levelCalculator => 'Calcolatrice dei livelli';
  @override
  String get doseConcentration => 'Concentrazione';
  @override
  String get decimalSeparator => 'Separatore decimale';
  @override
  String get decimalPoint => 'Punto (0.5)';
  @override
  String get decimalComma => 'Virgola (0,5)';
  @override
  String get levelsWidgetTitle => 'Livelli di estradiolo';
  @override
  String get levelsWidgetDescription =>
      'Mostra il tuo livello stimato di estradiolo intorno ad adesso';
  @override
  String get levelsWidgetPreviewSample => 'Ora 182 pg/mL';
  @override
  String get chartFutureIntake => '(assunzione futura)';
  @override
  String get bloodTestSimulated => 'Simulato';
  @override
  String get bloodTestMissingIntakes =>
      'Non usato per calibrare: mancano assunzioni precedenti';
  @override
  String get bloodTestNotExact =>
      'Non usato per calibrare: il livello non è esatto';
  @override
  String get simulateFutureIntake => 'Simula assunzione futura';
  @override
  String get simulateRecurringIntakes => 'Simula in modo ricorrente';
  @override
  String daysAgoCount({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
        count,
        one: '${count} giorno fa',
        many: '${count} giorni fa',
        other: '${count} giorni fa',
      );
  @override
  String inDaysCount({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
        count,
        one: 'in ${count} giorno',
        many: 'in ${count} giorni',
        other: 'in ${count} giorni',
      );
  @override
  String scheduleFrequencyEveryNDays({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
        count,
        one: 'Ogni giorno',
        many: 'Ogni ${count} giorni',
        other: 'Ogni ${count} giorni',
      );
  @override
  String scheduleFrequencyOnDayEveryNMonths(
          {required num count, required Object day}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
        count,
        one: 'Il giorno ${day}, ogni mese',
        many: 'Il giorno ${day}, ogni ${count} mesi',
        other: 'Il giorno ${day}, ogni ${count} mesi',
      );
  @override
  String schedulesCreated({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
        count,
        one: '${count} creata',
        many: '${count} create',
        other: '${count} create',
      );
  @override
  String onHrtForDays({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
        count,
        one: 'In TOS da 1 giorno',
        many: 'In TOS da ${count} giorni',
        other: 'In TOS da ${count} giorni',
      );
  @override
  String onHrtForWeeks({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
        count,
        one: 'In TOS da 1 settimana',
        many: 'In TOS da ${count} settimane',
        other: 'In TOS da ${count} settimane',
      );
  @override
  String onHrtForMonths({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
        count,
        one: 'In TOS da 1 mese',
        many: 'In TOS da ${count} mesi',
        other: 'In TOS da ${count} mesi',
      );
  @override
  String onHrtForYears({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
        count,
        one: 'In TOS da 1 anno',
        many: 'In TOS da ${count} anni',
        other: 'In TOS da ${count} anni',
      );
  @override
  String intakesLoggedCount({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
        count,
        one: '1 dose registrata',
        many: '${count} dosi registrate',
        other: '${count} dosi registrate',
      );
  @override
  String remaining({required num count, required Object unit}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
        count,
        one: '${count} ${unit} rimanente',
        many: '${count} ${unit} rimanenti',
        other: '${count} ${unit} rimanenti',
      );
  @override
  String syringeRemaining({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
        count,
        one: '1 siringa rimanente',
        many: '${count} siringhe rimanenti',
        other: '${count} siringhe rimanenti',
      );
  @override
  String wipeRemaining({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
        count,
        one: '1 salvietta rimanente',
        many: '${count} salviette rimanenti',
        other: '${count} salviette rimanenti',
      );
  @override
  String needleRemaining({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
        count,
        one: '1 ago rimanente',
        many: '${count} aghi rimanenti',
        other: '${count} aghi rimanenti',
      );
  @override
  String glovesRemaining({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
        count,
        one: '1 guanto rimanente',
        many: '${count} guanti rimanenti',
        other: '${count} guanti rimanenti',
      );
  @override
  String bandageRemaining({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
        count,
        one: '1 cerotto rimanente',
        many: '${count} cerotti rimanenti',
        other: '${count} cerotti rimanenti',
      );
  @override
  String administrationRouteUnitPill({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
        count,
        one: 'compressa',
        many: 'compresse',
        other: 'compresse',
      );
  @override
  String administrationRouteUnitPatch({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
        count,
        one: 'cerotto',
        many: 'cerotti',
        other: 'cerotti',
      );
  @override
  String administrationRouteUnitPump({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
        count,
        one: 'erogazione',
        many: 'erogazioni',
        other: 'erogazioni',
      );
  @override
  String administrationRouteUnitSachet({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
        count,
        one: 'bustina',
        many: 'bustine',
        other: 'bustine',
      );
  @override
  String administrationRouteUnitGram({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
        count,
        one: 'grammo',
        many: 'grammi',
        other: 'grammi',
      );
  @override
  String administrationRouteUnitImplant({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
        count,
        one: 'impianto',
        many: 'impianti',
        other: 'impianti',
      );
  @override
  String administrationRouteUnitSuppository({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
        count,
        one: 'supposta',
        many: 'supposte',
        other: 'supposte',
      );
  @override
  String administrationRouteUnitSpray({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
        count,
        one: 'spruzzo',
        many: 'spruzzi',
        other: 'spruzzi',
      );
}

/// The flat map containing all translations for locale <it>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsIt {
  dynamic _flatMapFunction(String path) {
    return switch (path) {
      'appTitle' => 'Mona',
      'nav_home' => 'Mona',
      'nav_levels' => 'Livelli',
      'nav_intakes' => 'Dosi',
      'nav_supplies' => 'Scorte',
      'takeAnIntake' => 'Registra una dose',
      'addAnItem' => 'Aggiungi qualcosa',
      'empty_home' => 'Per iniziare, crea una terapia nelle Impostazioni',
      'allDone' => 'Tutto fatto!',
      'noIntakesDue' => 'Nessuna dose da prendere oggi',
      'upcoming' => 'Prossime',
      'asNeeded' => 'Al bisogno',
      'taken' => 'Prese',
      'yesterday' => 'ieri',
      'tomorrow' => 'domani',
      'lastTaken' => 'Ultima dose',
      'neverTakenYet' => 'Ancora nessuna dose',
      'scheduleFrequencyDaily' => 'Giornaliera',
      'scheduleFrequencyDailyDescription' => 'Ogni giorno, a orari specifici',
      'scheduleFrequencyInterval' => 'Intervallo',
      'scheduleFrequencyIntervalDescription' => 'Ogni qualche giorno',
      'scheduleFrequencyWeekly' => 'Settimanalmente',
      'scheduleFrequencyWeeklyDescription' => 'Alcuni giorni della settimana',
      'scheduleFrequencyMonthly' => 'Mensile',
      'scheduleFrequencyMonthlyDescription' => 'Lo stesso giorno ogni mese',
      'scheduleFrequencyAsNeeded' => 'Al bisogno',
      'scheduleFrequencyAsNeededDescription' => 'Nessun orario fisso',
      'newUpdateAvailable' => 'È disponibile un nuovo aggiornamento!',
      'goToSettings' => 'Vai alle Impostazioni',
      'settingsTitle' => 'Impostazioni',
      'notifications' => 'Notifiche',
      'schedulesAndNotifications' => 'Terapie e notifiche',
      'general' => 'Generali',
      'schedules' => 'Terapie',
      'noSchedules' => 'Nessuna terapia',
      'language' => 'Lingua',
      'languageFollowDevice' => 'Segui la lingua del dispositivo',
      'enableNotifications' => 'Attiva le notifiche',
      'enableNotificationsDescription' => 'Invia promemoria',
      'anchorToLastIntake' => 'Ricalcola in base all\'ultima dose',
      'anchorToLastIntakeDescription' =>
        'Programma la dose successiva a un intervallo completo dall\'ultima che hai preso',
      'notificationsDisabledTitle' => 'Le notifiche sono disattivate',
      'clickToOpenSettings' => 'Tocca per aprire le impostazioni',
      'exactRemindersDisabled' =>
        'Gli orari esatti dei promemoria sono disattivati',
      'remindersDelayed' =>
        'I promemoria potrebbero arrivare con un leggero ritardo. Tocca per aprire le impostazioni.',
      'medicalSettings' => 'Impostazioni mediche',
      'theme' => 'Tema',
      'themeCustomizeColors' => 'Personalizza i colori dell\'app',
      'customThemeEnabled' => 'Tema personalizzato',
      'themeGenerate' => 'Genera',
      'themeVariant' => 'Variante',
      'themeContrast' => 'Contrasto',
      'themeContrastStandard' => 'Standard',
      'themeContrastMedium' => 'Medio',
      'themeContrastHigh' => 'Alto',
      'autoUpdate' => 'Aggiornamento automatico',
      'autoUpdateDescription' =>
        'Controlla automaticamente i nuovi aggiornamenti all\'avvio dell\'app',
      'checkForUpdates' => 'Controlla aggiornamenti',
      'checkForUpdatesDescription' =>
        'Controlla manualmente l\'ultima versione\nQuesto ti collegherà a Internet\n(Non verrà inviato alcun dato)',
      'appVersion' => ({required Object version}) => 'Mona versione ${version}',
      'getInvolved' => 'Partecipa',
      'reportBug' => 'Segnala un bug',
      'reportBugDescription' => 'Apri una segnalazione su GitHub',
      'translateApp' => 'Traduci l\'app',
      'translateAppDescription' => 'Aiuta a tradurre Mona su Weblate',
      'missingTranslation' => 'Manca una traduzione?',
      'donate' => 'Dona',
      'donateDescription' => 'Sostieni Mona su Ko-fi',
      'backupSaved' => 'Backup salvato',
      'exportFailed' => ({required Object error}) =>
          'Esportazione non riuscita: ${error}',
      'importDataTitle' => 'Importa dati',
      'importDataSubtitle' => 'Ripristina i dati da un backup JSON',
      'importDataOverwriteWarning' =>
        'Tutti i tuoi dati attuali verranno sovrascritti con il backup. Questa azione non può essere annullata. Vuoi continuare?',
      'importConfirm' => 'Importa',
      'importSuccessfulTitle' => 'Importazione riuscita',
      'importRestartRequired' =>
        'Riavvia l\'app per applicare i dati ripristinati.',
      'closeApp' => 'Chiudi l\'app',
      'importFailed' => ({required Object error}) =>
          'Importazione non riuscita: ${error}',
      'updates' => 'Aggiornamenti',
      'dataManagement' => 'Gestione dei dati',
      'exportDataTitle' => 'Esporta dati',
      'exportDataSubtitle' => 'Salva i tuoi dati in un file JSON',
      'units' => 'Unità',
      'updateNoCompatibleApk' =>
        'Nessun aggiornamento compatibile con il tuo dispositivo.',
      'updateAppUpToDate' => 'La tua app è aggiornata!',
      'updateCheckNetworkError' =>
        'Al momento non è possibile controllare gli aggiornamenti.',
      'updateDialogTitle' => 'Aggiornamento disponibile',
      'updateDialogBody' => (
              {required Object latest, required Object current}) =>
          'È disponibile la versione ${latest}! (Attuale: ${current})\n\nUn aggiornamento compatibile con il tuo dispositivo è pronto per essere installato.',
      'updateDownloadAndInstall' => 'Scarica e installa',
      'updateInstallPermissionRequired' =>
        'Serve un\'autorizzazione per installare gli aggiornamenti.',
      'updateDownloadingTitle' => 'Download dell\'aggiornamento...',
      'updateFailedOpenInstaller' => ({required Object message}) =>
          'Impossibile aprire il programma di installazione: ${message}',
      'updateDownloadFailed' =>
        'Download non riuscito. Controlla la connessione.',
      'secretSettings' => 'Impostazioni segrete',
      'slimeMode' => 'Modalità slime',
      'notificationMedicationReminderTitle' =>
        ({required Object scheduleName}) => 'È ora di prendere ${scheduleName}',
      'notificationMedicationReminderBodyDate' => ({required Object date}) =>
          'In programma per il ${date}',
      'notificationMedicationReminderBodyTime' => ({required Object time}) =>
          'In programma per le ${time}',
      'notificationMedicationReminderBodyWeekday' =>
        ({required Object weekday}) => 'In programma per ${weekday}',
      'addSchedule' => 'Aggiungi una terapia',
      'addScheduleToGetStarted' => 'Aggiungi una terapia per iniziare.',
      'newSchedule' => 'Nuova terapia',
      'every' => 'Ogni',
      'days' => 'giorni',
      'dayOfMonth' => 'Giorno del mese',
      'months' => 'mesi',
      'startDate' => 'Data di inizio',
      'pickATime' => 'Scegli un orario',
      'addIntakeTime' => 'Aggiungi un orario',
      'editScheduleInfo' => 'Modifica le informazioni della terapia',
      'scheduling' => 'Programmazione',
      'editSchedule' => 'Modifica terapia',
      'deleteSchedule' => ({required Object name}) => 'Eliminare ${name}?',
      'addNotification' => 'Aggiungi una notifica',
      'empty_intakes' => 'Le dosi prese compariranno qui',
      'LevelsCalibration' => 'Calibrazione',
      'LevelsCalibrationDescription' =>
        'Calibra il simulatore in base agli esami del sangue',
      'HrtCounter' => 'Tempo in TOS',
      'HrtCounterDescription' =>
        'Mostra da quanto tempo sei in TOS e il totale delle tue dosi',
      'hrtStartDate' => 'Data di inizio della TOS',
      'hrtStartDateDefault' => 'Data della tua prima dose',
      'hrtWidgetPlaceholder' => 'Apri Mona per registrare la tua prima dose',
      'hrtWidgetPreviewSample' => 'In TOS da 8 mesi',
      'hrtWidgetPreviewIntakeSample' => '16 dosi registrate',
      'startOfDay' => 'Inizio della giornata',
      'startOfDayDescription' => ({required Object time}) =>
          'Il tempo prima delle ${time} conta per il giorno precedente',
      'chooseSchedule' => 'Scegli una terapia',
      'addSchedulesFirst' => 'Aggiungi prima delle terapie.',
      'editIntake' => 'Modifica dose',
      'date' => 'Data',
      'amount' => 'Quantità',
      'takenAmount' => 'Quantità presa',
      'wastedAmount' => 'Quantità sprecata',
      'addWastedAmount' => 'Aggiungi quantità sprecata',
      'none' => 'Nessuno',
      'clear' => 'Cancella',
      'supplyItem' => 'Scorta',
      'chooseItem' => 'Scegli un elemento',
      'noItemsToAdd' => 'Nessun elemento disponibile',
      'injectionSide' => 'Lato dell\'iniezione',
      'deleteIntake' => 'Eliminare questa dose?',
      'takeMedication' => ({required Object scheduleName}) =>
          'Prendi ${scheduleName}',
      'takeIntake' => 'Registra la dose',
      'intakeRecorded' => 'Dose registrata',
      'deadSpace' => 'Spazio morto',
      'addDeadSpace' => 'Aggiungi spazio morto',
      'suggested' => 'Suggerito',
      'deadSpaceStandard' => 'Standard',
      'deadSpaceLowDeadSpaceSyringe' => 'Siringa a basso spazio morto',
      'deadSpaceLowDeadSpaceNeedle' => 'Ago a basso spazio morto',
      'deadSpaceFixedNeedle' => 'Siringa con ago fisso',
      'deadSpaceCustom' => 'Personalizzato',
      'enterDeadSpace' => 'Inserisci uno spazio morto',
      'notes' => 'Note',
      'injectionType' => 'Tipo di iniezione',
      'intramuscular' => 'Intramuscolare',
      'subcutaneous' => 'Sottocutanea',
      'empty_levels' =>
        'Aggiungi un esame del sangue o registra un\'iniezione di estradiolo per iniziare',
      'bloodTestsTitle' => 'Esami del sangue',
      'estradiolLevelsTitle' => 'Livelli di estradiolo',
      'week' => 'S',
      'twoWeeks' => '2 S',
      'threeMonths' => '3 M',
      'sixMonths' => '6 M',
      'month' => 'M',
      'year' => 'A',
      'empty_blood_tests' =>
        'Gli esami del sangue fatti compariranno qui. Inizia con il pulsante Aggiungi!',
      'addBloodTest' => 'Aggiungi un esame del sangue',
      'editBloodTest' => 'Modifica esame del sangue',
      'newBloodTest' => 'Nuovo esame del sangue',
      'deleteBloodTest' => 'Eliminare questo esame del sangue?',
      'estradiolLevelLabel' => 'Livello di estradiolo',
      'testosteroneLevelLabel' => 'Livello di testosterone',
      'bloodTestDateLabel' => 'Data dell\'esame',
      'chartNowConcentration' => ({required Object value}) => 'Ora ${value}',
      'empty_supplies' => 'Nessuna scorta. Aggiungi un elemento per iniziare.',
      'newItem' => 'Nuovo elemento',
      'adminRoute' => 'Via di somministrazione',
      'totalAmount' => 'Quantità totale',
      'concentration' => 'Concentrazione',
      'dosePerUnitLabel' => ({required Object unit}) => 'Dose per ${unit}',
      'editItem' => 'Modifica elemento',
      'usedAmount' => 'Quantità usata',
      'deleteItem' => ({required Object name}) => 'Eliminare ${name}?',
      'allItemsFilter' => 'Tutto',
      'medicationItemsFilter' => 'Farmaci',
      'genericItems' => 'Materiale di consumo',
      'medicationItemType' => 'Farmaco',
      'genericItemType' => 'Materiale di consumo',
      'supplyType' => 'Tipo',
      'syringe' => 'Siringhe',
      'wipe' => 'Salviette',
      'needle' => 'Aghi',
      'gloves' => 'Guanti',
      'bandage' => 'Cerotti',
      'syringeType' => 'Tipo di siringa',
      'needleType' => 'Tipo di ago',
      'notSpecified' => 'Non specificato',
      'syringeTypeStandard' => 'Standard',
      'syringeTypeLowDeadSpace' => 'Basso spazio morto',
      'syringeTypeFixedNeedle' => 'Ago fisso',
      'needleTypeStandard' => 'Standard',
      'needleTypeLowDeadSpace' => 'Basso spazio morto',
      'add' => 'Aggiungi',
      'save' => 'Salva',
      'cancel' => 'Annulla',
      'ok' => 'OK',
      'next' => 'Avanti',
      'delete' => 'Elimina',
      'deleteElement' => 'Eliminare questo elemento?',
      'irreversibleAction' => 'Questa azione non può essere annullata.',
      'name' => 'Nome',
      'molecule' => 'Molecola',
      'ester' => 'Estere',
      'estradiol' => 'Estradiolo',
      'progesterone' => 'Progesterone',
      'testosterone' => 'Testosterone',
      'nandrolone' => 'Nandrolone',
      'dihydrotestosterone' => 'Diidrotestosterone',
      'spironolactone' => 'Spironolattone',
      'cyproteroneAcetate' => 'Ciproterone acetato',
      'leuprorelinAcetate' => 'Leuprorelina acetato',
      'bicalutamide' => 'Bicalutamide',
      'decapeptyl' => 'Decapeptyl',
      'raloxifene' => 'Raloxifene',
      'tamoxifen' => 'Tamoxifene',
      'finasteride' => 'Finasteride',
      'dutasteride' => 'Dutasteride',
      'minoxidil' => 'Minoxidil',
      'pioglitazone' => 'Pioglitazone',
      'enanthate' => 'Enantato',
      'valerate' => 'Valerato',
      'cypionate' => 'Cipionato',
      'undecylate' => 'Undecilato',
      'benzoate' => 'Benzoato',
      'cypionateSuspension' => 'Sospensione di cipionato',
      'medicationEstradiolEnanthate' => 'Estradiolo enantato',
      'medicationEstradiolValerate' => 'Estradiolo valerato',
      'medicationEstradiolCypionate' => 'Estradiolo cipionato',
      'medicationEstradiolUndecylate' => 'Estradiolo undecilato',
      'medicationEstradiolBenzoate' => 'Estradiolo benzoato',
      'medicationEstradiolCypionateSuspension' =>
        'Sospensione di estradiolo cipionato',
      'medicationTestosteroneEnanthate' => 'Testosterone enantato',
      'medicationTestosteroneValerate' => 'Testosterone valerato',
      'medicationTestosteroneCypionate' => 'Testosterone cipionato',
      'medicationTestosteroneUndecylate' => 'Testosterone undecilato',
      'medicationTestosteroneBenzoate' => 'Testosterone benzoato',
      'medicationTestosteroneCypionateSuspension' =>
        'Sospensione di testosterone cipionato',
      'injection' => 'Iniezione',
      'oral' => 'Orale',
      'sublingual' => 'Sublinguale',
      'patch' => 'Cerotto',
      'gel' => 'Gel',
      'implant' => 'Impianto',
      'suppository' => 'Supposta',
      'transdermalSpray' => 'Spray transdermico',
      'transdermalDrops' => 'Gocce transdermiche',
      'deliveryForm' => 'Forma',
      'deliveryFormPump' => 'Dosatore',
      'deliveryFormSachet' => 'Bustina',
      'deliveryFormGram' => 'Tubetto',
      'valueComparisonEqual' => 'Uguale a',
      'valueComparisonBelow' => 'Uguale o inferiore a',
      'valueComparisonAbove' => 'Uguale o superiore a',
      'injectionSideLeft' => 'Sinistra',
      'injectionSideRight' => 'Destra',
      'placementLeft' => 'Lato sinistro',
      'placementRight' => 'Lato destro',
      'placementLeftThigh' => 'Coscia sinistra',
      'placementRightThigh' => 'Coscia destra',
      'placementLeftArm' => 'Braccio sinistro',
      'placementRightArm' => 'Braccio destro',
      'placementLeftButtock' => 'Gluteo sinistro',
      'placementRightButtock' => 'Gluteo destro',
      'placementLeftAbdomen' => 'Addome sinistro',
      'placementRightAbdomen' => 'Addome destro',
      'applicationSites' => 'Siti di applicazione',
      'applicationSitesDescription' => 'Gestisci i siti tra cui alterni',
      'applicationSitesInstructions' =>
        'Gestisci i siti tra cui alterni. I siti vengono suggeriti in base alla cronologia delle tue dosi. Tieni premuto per riordinare.',
      'addApplicationSite' => 'Aggiungi sito',
      'customSiteLabel' => 'Nome del sito personalizzato',
      'noApplicationSitesYet' => 'Ancora nessun sito',
      'addSiteToGetStarted' => 'Aggiungi un sito qui sotto per iniziare.',
      'placementSuggestionPerScheduleTitle' => 'Suggerisci per terapia',
      'placementSuggestionPerScheduleDescription' =>
        'Basa il suggerimento del sito successivo solo sulla cronologia di questa terapia.',
      'requiredField' => 'Campo obbligatorio',
      'mustBePositiveNumber' => 'Deve essere un numero positivo',
      'mustBeBetween1And28' => 'Deve essere compreso tra 1 e 28',
      'mustBeAtMost' => ({required Object max}) =>
          'Deve essere al massimo ${max}',
      'invalidTotalAmount' => 'Quantità totale non valida',
      'cannotExceedTotalCapacity' => 'Non può superare la capacità totale',
      'calculatorTickValue' => 'Valore di 1 tacca',
      'calculatorTicks' => 'tacche',
      'calculatorMolarMass' => 'Massa molare',
      'calculatorEnterEstradiol' => 'Il tuo livello di estradiolo',
      'calculatorEnterTestosterone' => 'Il tuo livello di testosterone',
      'levelCalculator' => 'Calcolatrice dei livelli',
      'doseConcentration' => 'Concentrazione',
      'decimalSeparator' => 'Separatore decimale',
      'decimalPoint' => 'Punto (0.5)',
      'decimalComma' => 'Virgola (0,5)',
      'levelsWidgetTitle' => 'Livelli di estradiolo',
      'levelsWidgetDescription' =>
        'Mostra il tuo livello stimato di estradiolo intorno ad adesso',
      'levelsWidgetPreviewSample' => 'Ora 182 pg/mL',
      'chartFutureIntake' => '(assunzione futura)',
      'bloodTestSimulated' => 'Simulato',
      'bloodTestMissingIntakes' =>
        'Non usato per calibrare: mancano assunzioni precedenti',
      'bloodTestNotExact' => 'Non usato per calibrare: il livello non è esatto',
      'simulateFutureIntake' => 'Simula assunzione futura',
      'simulateRecurringIntakes' => 'Simula in modo ricorrente',
      'daysAgoCount' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
            count,
            one: '${count} giorno fa',
            many: '${count} giorni fa',
            other: '${count} giorni fa',
          ),
      'inDaysCount' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
            count,
            one: 'in ${count} giorno',
            many: 'in ${count} giorni',
            other: 'in ${count} giorni',
          ),
      'scheduleFrequencyEveryNDays' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
            count,
            one: 'Ogni giorno',
            many: 'Ogni ${count} giorni',
            other: 'Ogni ${count} giorni',
          ),
      'scheduleFrequencyOnDayEveryNMonths' => (
              {required num count, required Object day}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
            count,
            one: 'Il giorno ${day}, ogni mese',
            many: 'Il giorno ${day}, ogni ${count} mesi',
            other: 'Il giorno ${day}, ogni ${count} mesi',
          ),
      'schedulesCreated' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
            count,
            one: '${count} creata',
            many: '${count} create',
            other: '${count} create',
          ),
      'onHrtForDays' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
            count,
            one: 'In TOS da 1 giorno',
            many: 'In TOS da ${count} giorni',
            other: 'In TOS da ${count} giorni',
          ),
      'onHrtForWeeks' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
            count,
            one: 'In TOS da 1 settimana',
            many: 'In TOS da ${count} settimane',
            other: 'In TOS da ${count} settimane',
          ),
      'onHrtForMonths' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
            count,
            one: 'In TOS da 1 mese',
            many: 'In TOS da ${count} mesi',
            other: 'In TOS da ${count} mesi',
          ),
      'onHrtForYears' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
            count,
            one: 'In TOS da 1 anno',
            many: 'In TOS da ${count} anni',
            other: 'In TOS da ${count} anni',
          ),
      'intakesLoggedCount' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
            count,
            one: '1 dose registrata',
            many: '${count} dosi registrate',
            other: '${count} dosi registrate',
          ),
      'remaining' => ({required num count, required Object unit}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
            count,
            one: '${count} ${unit} rimanente',
            many: '${count} ${unit} rimanenti',
            other: '${count} ${unit} rimanenti',
          ),
      'syringeRemaining' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
            count,
            one: '1 siringa rimanente',
            many: '${count} siringhe rimanenti',
            other: '${count} siringhe rimanenti',
          ),
      'wipeRemaining' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
            count,
            one: '1 salvietta rimanente',
            many: '${count} salviette rimanenti',
            other: '${count} salviette rimanenti',
          ),
      'needleRemaining' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
            count,
            one: '1 ago rimanente',
            many: '${count} aghi rimanenti',
            other: '${count} aghi rimanenti',
          ),
      'glovesRemaining' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
            count,
            one: '1 guanto rimanente',
            many: '${count} guanti rimanenti',
            other: '${count} guanti rimanenti',
          ),
      'bandageRemaining' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
            count,
            one: '1 cerotto rimanente',
            many: '${count} cerotti rimanenti',
            other: '${count} cerotti rimanenti',
          ),
      'administrationRouteUnitPill' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
            count,
            one: 'compressa',
            many: 'compresse',
            other: 'compresse',
          ),
      'administrationRouteUnitPatch' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
            count,
            one: 'cerotto',
            many: 'cerotti',
            other: 'cerotti',
          ),
      'administrationRouteUnitPump' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
            count,
            one: 'erogazione',
            many: 'erogazioni',
            other: 'erogazioni',
          ),
      'administrationRouteUnitSachet' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
            count,
            one: 'bustina',
            many: 'bustine',
            other: 'bustine',
          ),
      'administrationRouteUnitGram' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
            count,
            one: 'grammo',
            many: 'grammi',
            other: 'grammi',
          ),
      'administrationRouteUnitImplant' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
            count,
            one: 'impianto',
            many: 'impianti',
            other: 'impianti',
          ),
      'administrationRouteUnitSuppository' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
            count,
            one: 'supposta',
            many: 'supposte',
            other: 'supposte',
          ),
      'administrationRouteUnitSpray' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
            count,
            one: 'spruzzo',
            many: 'spruzzi',
            other: 'spruzzi',
          ),
      _ => null,
    };
  }
}
