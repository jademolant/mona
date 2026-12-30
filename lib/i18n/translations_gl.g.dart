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
class TranslationsGl extends Translations
    with BaseTranslations<AppLocale, Translations> {
  /// You can call this constructor and build your own translation instance of this locale.
  /// Constructing via the enum [AppLocale.build] is preferred.
  TranslationsGl(
      {Map<String, Node>? overrides,
      PluralResolver? cardinalResolver,
      PluralResolver? ordinalResolver,
      TranslationMetadata<AppLocale, Translations>? meta})
      : assert(overrides == null,
            'Set "translation_overrides: true" in order to enable this feature.'),
        $meta = meta ??
            TranslationMetadata(
              locale: AppLocale.gl,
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

  /// Metadata for the translations of <gl>.
  @override
  final TranslationMetadata<AppLocale, Translations> $meta;

  /// Access flat map
  @override
  dynamic operator [](String key) =>
      $meta.getTranslation(key) ?? super.$meta.getTranslation(key);

  late final TranslationsGl _root = this; // ignore: unused_field

  @override
  TranslationsGl $copyWith(
          {TranslationMetadata<AppLocale, Translations>? meta}) =>
      TranslationsGl(meta: meta ?? this.$meta);

  // Translations
  @override
  String get appTitle => 'Mona';
  @override
  String get nav_home => 'Mona';
  @override
  String get nav_intakes => 'Tomas';
  @override
  String get nav_levels => 'Niveis';
  @override
  String get nav_supplies => 'Provisións';
  @override
  String get takeAnIntake => 'Rexistrar unha toma';
  @override
  String get addAnItem => 'Engadir un elemento';
  @override
  String get empty_home => 'Comeza engadindo un horario na Configuración';
  @override
  String get allDone => 'Todo feito!';
  @override
  String get noIntakesDue => 'Non hai tomas pendentes hoxe';
  @override
  String get upcoming => 'Seguintes';
  @override
  String get taken => 'Tomado';
  @override
  String get yesterday => 'onte';
  @override
  String get tomorrow => 'mañá';
  @override
  String get lastTaken => 'Última toma';
  @override
  String get neverTakenYet => 'Non tomado nunca';
  @override
  String get scheduleFrequencyDaily => 'Tódolos días';
  @override
  String get scheduleFrequencyInterval => 'Intervalo';
  @override
  String get scheduleFrequencyWeekly => 'Semanalmente';
  @override
  String get newUpdateAvailable => 'Hai unha nova actualización dispoñible!';
  @override
  String get goToSettings => 'Ir a Configuración';
  @override
  String get settingsTitle => 'Configuración';
  @override
  String get notifications => 'Notificacións';
  @override
  String get schedulesAndNotifications => 'Horarios e notificacións';
  @override
  String get general => 'Xeral';
  @override
  String get schedules => 'Horarios';
  @override
  String get noSchedules => 'Sen horarios';
  @override
  String get language => 'Idioma';
  @override
  String get languageFollowDevice => 'Seguir o idioma do dispositivo';
  @override
  String get enableNotifications => 'Activar notificacións';
  @override
  String get enableNotificationsDescription => 'Enviar recordatorios';
  @override
  String get notificationsDisabledTitle =>
      'As notificacións están desactivadas';
  @override
  String get clickToOpenSettings => 'Preme para abrir a configuración';
  @override
  String get exactRemindersDisabled =>
      'Os recordatorio exactos están desactivados';
  @override
  String get remindersDelayed =>
      'Os recordatorios poden ter unha lixeira demora. Preme para abrir a configuración.';
  @override
  String get medicalSettings => 'Configuración médica';
  @override
  String get theme => 'Aspecto';
  @override
  String get themeCustomizeColors => 'Personaliza as cores da aplicación';
  @override
  String get customThemeEnabled => 'Aspecto personalizado';
  @override
  String get themeGenerate => 'Xerar';
  @override
  String get themeVariant => 'Variante';
  @override
  String get themeContrast => 'Contraste';
  @override
  String get themeContrastStandard => 'Estándar';
  @override
  String get themeContrastMedium => 'Medio';
  @override
  String get themeContrastHigh => 'Alto';
  @override
  String get autoUpdate => 'Actualización automática';
  @override
  String get autoUpdateDescription =>
      'Buscar actualizacións automaticamente cando se inicie a aplicación';
  @override
  String get checkForUpdates => 'Buscar actualizacións';
  @override
  String get checkForUpdatesDescription =>
      'Busca a última versión manualmente\nIsto conectarache ao Internet\n(Non se enviarán datos)';
  @override
  String appVersion({required Object version}) => 'Versión ${version} de Mona';
  @override
  String exportFailed({required Object error}) => 'Error ao exportar: ${error}';
  @override
  String get importDataTitle => 'Importar Datos';
  @override
  String get importDataSubtitle => 'Restaurar datos dende unha copia JSON';
  @override
  String get importDataOverwriteWarning =>
      'Isto sobrescribirá todos os teus datos actuais coa copia. Esta acción non se pode desfacer. Queres continuar?';
  @override
  String get importConfirm => 'Importar';
  @override
  String get importSuccessfulTitle => 'Importación exitosa';
  @override
  String get importRestartRequired =>
      'Por favor reinicia a aplicación para aplicar os datos restaurados.';
  @override
  String get closeApp => 'Cerrar Aplicación';
  @override
  String importFailed({required Object error}) => 'Error ao importar: ${error}';
  @override
  String get updates => 'Actualizacións';
  @override
  String get dataManagement => 'Xestión de Datos';
  @override
  String get exportDataTitle => 'Exportar Datos';
  @override
  String get exportDataSubtitle => 'Garda os teus datos a un arquivo JSON';
  @override
  String get units => 'Unidades';
  @override
  String get updateNoCompatibleApk =>
      'Non se encontraron actualizacións compatibles co teu dispositivo.';
  @override
  String get updateAppUpToDate => 'A túa aplicación está ao día!';
  @override
  String get updateCheckNetworkError =>
      'Non se puido buscar actualizacións en este momento.';
  @override
  String get updateDialogTitle => 'Actualización Dispoñible';
  @override
  String updateDialogBody({required Object latest, required Object current}) =>
      'A versión ${latest} está dispoñible! (Actual: ${current})\n\nUnha actualización compatible co teu dispositivo está lista para ser instalada.';
  @override
  String get updateDownloadAndInstall => 'Descargar e Instalar';
  @override
  String get updateInstallPermissionRequired =>
      'Fan falta permisos para instalar actualizacións.';
  @override
  String get updateDownloadingTitle => 'Descargando Actualización...';
  @override
  String updateFailedOpenInstaller({required Object message}) =>
      'Error ao abrir o instalador: ${message}';
  @override
  String get updateDownloadFailed =>
      'Descarga errada. Por favor comproba a túa conexión.';
  @override
  String notificationMedicationReminderTitle({required Object scheduleName}) =>
      'Hora de tomar ${scheduleName}';
  @override
  String notificationMedicationReminderBodyDate({required Object date}) =>
      'Programado para ${date}';
  @override
  String notificationMedicationReminderBodyTime({required Object time}) =>
      'Programado para ${time}';
  @override
  String notificationMedicationReminderBodyWeekday({required Object weekday}) =>
      'Programado para ${weekday}';
  @override
  String get addSchedule => 'Engadir un horario';
  @override
  String get addScheduleToGetStarted => 'Engade un horario para comezar.';
  @override
  String get newSchedule => 'Novo horario';
  @override
  String get every => 'Cada';
  @override
  String get days => 'días';
  @override
  String get startDate => 'Data de inicio';
  @override
  String get pickATime => 'Escolle unha hora';
  @override
  String get addIntakeTime => 'Engade unha hora';
  @override
  String get editScheduleInfo => 'Editar información do horario';
  @override
  String get scheduling => 'Programación';
  @override
  String get editSchedule => 'Editar horario';
  @override
  String deleteSchedule({required Object name}) => 'Eliminar ${name}?';
  @override
  String get addNotification => 'Engadir unha notificación';
  @override
  String get empty_intakes => 'As doses tomadas aparecerán aquí';
  @override
  String get chooseSchedule => 'Selecciona un horario';
  @override
  String get addSchedulesFirst => 'Engade horarios primeiro.';
  @override
  String get editIntake => 'Editar toma';
  @override
  String get date => 'Data';
  @override
  String get amount => 'Cantidade';
  @override
  String get takenAmount => 'Cantidade tomada';
  @override
  String get wastedAmount => 'Cantidade desperdiciada';
  @override
  String get none => 'Ningún';
  @override
  String get supplyItem => 'Elemento de provisións';
  @override
  String get injectionSide => 'Lado de inxección';
  @override
  String get deleteIntake => 'Eliminar esta toma?';
  @override
  String takeMedication({required Object scheduleName}) =>
      'Tomar ${scheduleName}';
  @override
  String get takeIntake => 'Rexistrar toma';
  @override
  String get intakeRecorded => 'Toma rexistrada';
  @override
  String get deadSpace => 'Espazo morto';
  @override
  String get notes => 'Notas';
  @override
  String get microliters => 'μL';
  @override
  String get milliliters => 'mL';
  @override
  String get bloodTestsTitle => 'Análises de sangue';
  @override
  String get empty_blood_tests =>
      'Os análises de sangue feitos aparecerán aquí. Comeza utilizando o botón de Engadir!';
  @override
  String get addBloodTest => 'Engadir análise de sangue';
  @override
  String get editBloodTest => 'Editar análise de sangue';
  @override
  String get newBloodTest => 'Novo análise de sangue';
  @override
  String get deleteBloodTest => 'Eliminar este análise de sangue?';
  @override
  String get estradiolLevelLabel => 'Nivel de Estradiol';
  @override
  String get testosteroneLevelLabel => 'Nivel de Testosterona';
  @override
  String get bloodTestDateLabel => 'Data da análise';
  @override
  String chartNowConcentration({required Object value}) => 'Agora ${value}';
  @override
  String chartBloodTestLevelTooltip(
          {required Object date, required Object level}) =>
      '${date}: ${level}';
  @override
  String chartLevelTooltip({required Object date, required Object level}) =>
      '${date}: ${level}';
  @override
  String get empty_supplies =>
      'Sen provisións. Engade un elemento para comezar.';
  @override
  String get newItem => 'Novo elemento';
  @override
  String get adminRoute => 'Ruta de administración';
  @override
  String get totalAmount => 'Cantidade total';
  @override
  String get concentration => 'Concentración';
  @override
  String get editItem => 'Editar elemento';
  @override
  String get usedAmount => 'Cantidade usada';
  @override
  String deleteItem({required Object name}) => 'Eliminar ${name}?';
  @override
  String get allItemsFilter => 'Todos';
  @override
  String get medicationItemsFilter => 'Medicación';
  @override
  String get genericItems => 'Consumibles';
  @override
  String get medicationItemType => 'Medicación';
  @override
  String get genericItemType => 'Consumible';
  @override
  String get supplyType => 'Tipo';
  @override
  String get syringe => 'Xiringa';
  @override
  String get wipe => 'Toalliñas';
  @override
  String get needle => 'Agullas';
  @override
  String get gloves => 'Guantes';
  @override
  String get bandage => 'Vendas';
  @override
  String get add => 'Engadir';
  @override
  String get save => 'Gardar';
  @override
  String get cancel => 'Cancelar';
  @override
  String get next => 'Seguinte';
  @override
  String get delete => 'Eliminar';
  @override
  String get deleteElement => 'Eliminar este elemento?';
  @override
  String get irreversibleAction => 'Esta acción non se pode desfacer.';
  @override
  String get name => 'Nome';
  @override
  String get molecule => 'Molécula';
  @override
  String get ester => 'Éster';
  @override
  String get estradiol => 'Estradiol';
  @override
  String get progesterone => 'Proxesterona';
  @override
  String get testosterone => 'Testosterona';
  @override
  String get nandrolone => 'Nandrolona';
  @override
  String get dihydrotestosterone => 'Dihidrotestosterona';
  @override
  String get spironolactone => 'Espironolactona';
  @override
  String get cyproteroneAcetate => 'Acetato de ciproterona';
  @override
  String get asNeeded => 'Cando sexa necesario';
  @override
  String get scheduleFrequencyDailyDescription =>
      'Todos os días, a horas concretas';
  @override
  String get scheduleFrequencyIntervalDescription => 'Cada poucos días';
  @override
  String get scheduleFrequencyWeeklyDescription => 'Certos días da semana';
  @override
  String get scheduleFrequencyMonthly => 'Mensual';
  @override
  String get scheduleFrequencyMonthlyDescription => 'O mesmo día de cada mes';
  @override
  String get scheduleFrequencyAsNeeded => 'Cando sexa necesario';
  @override
  String get scheduleFrequencyAsNeededDescription => 'Sen horario fixo';
  @override
  String get anchorToLastIntake => 'Recalcular segundo a última toma';
  @override
  String get anchorToLastIntakeDescription =>
      'Programa a seguinte toma un intervalo completo despois da última';
  @override
  String get getInvolved => 'Participa';
  @override
  String get reportBug => 'Informar dun erro';
  @override
  String get reportBugDescription => 'Abre unha incidencia en GitHub';
  @override
  String get translateApp => 'Traduce a app';
  @override
  String get translateAppDescription => 'Axuda a traducir Mona en Weblate';
  @override
  String get missingTranslation => 'Falta algunha tradución?';
  @override
  String get donate => 'Doar';
  @override
  String get donateDescription => 'Apoia a Mona en Ko-fi';
  @override
  String get backupSaved => 'Copia de seguridade gardada';
  @override
  String get secretSettings => 'Axustes secretos';
  @override
  String get slimeMode => 'Modo slime';
  @override
  String get dayOfMonth => 'Día do mes';
  @override
  String get months => 'meses';
  @override
  String get LevelsCalibration => 'Calibración';
  @override
  String get LevelsCalibrationDescription =>
      'Calibra o simulador coas análises de sangue';
  @override
  String get HrtCounter => 'Tempo en TH';
  @override
  String get HrtCounterDescription =>
      'Amosa canto tempo levas en TH e o total de tomas';
  @override
  String get hrtStartDate => 'Data de inicio da TH';
  @override
  String get hrtStartDateDefault => 'Data da túa primeira toma';
  @override
  String get hrtWidgetPlaceholder =>
      'Abre Mona para rexistrar a túa primeira toma';
  @override
  String get hrtWidgetPreviewSample => 'En TH desde hai 8 meses';
  @override
  String get hrtWidgetPreviewIntakeSample => '16 tomas rexistradas';
  @override
  String get startOfDay => 'Inicio do día';
  @override
  String startOfDayDescription({required Object time}) =>
      'O tempo antes das ${time} conta para o día anterior';
  @override
  String get addWastedAmount => 'Engadir cantidade desperdiciada';
  @override
  String get clear => 'Borrar';
  @override
  String get chooseItem => 'Escolle un elemento';
  @override
  String get noItemsToAdd => 'Non hai elementos dispoñibles';
  @override
  String get addDeadSpace => 'Engadir espazo morto';
  @override
  String get suggested => 'Suxerido';
  @override
  String get deadSpaceStandard => 'Estándar';
  @override
  String get deadSpaceLowDeadSpaceSyringe => 'Xiringa de baixo espazo morto';
  @override
  String get deadSpaceLowDeadSpaceNeedle => 'Agulla de baixo espazo morto';
  @override
  String get deadSpaceFixedNeedle => 'Xiringa de agulla fixa';
  @override
  String get deadSpaceCustom => 'Personalizado';
  @override
  String get enterDeadSpace => 'Introduce un espazo morto';
  @override
  String get injectionType => 'Tipo de inxección';
  @override
  String get intramuscular => 'Intramuscular';
  @override
  String get subcutaneous => 'Subcutánea';
  @override
  String get empty_levels =>
      'Engade unha análise de sangue ou rexistra unha inxección de estradiol para comezar';
  @override
  String get estradiolLevelsTitle => 'Niveis de estradiol';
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
  String dosePerUnitLabel({required Object unit}) => 'Dose por ${unit}';
  @override
  String get syringeType => 'Tipo de xiringa';
  @override
  String get needleType => 'Tipo de agulla';
  @override
  String get notSpecified => 'Sen especificar';
  @override
  String get syringeTypeStandard => 'Estándar';
  @override
  String get syringeTypeLowDeadSpace => 'Baixo espazo morto';
  @override
  String get syringeTypeFixedNeedle => 'Agulla fixa';
  @override
  String get needleTypeStandard => 'Estándar';
  @override
  String get needleTypeLowDeadSpace => 'Baixo espazo morto';
  @override
  String get ok => 'Aceptar';
  @override
  String get leuprorelinAcetate => 'Acetato de leuprorelina';
  @override
  String get bicalutamide => 'Bicalutamida';
  @override
  String get decapeptyl => 'Decapeptyl';
  @override
  String get raloxifene => 'Raloxifeno';
  @override
  String get tamoxifen => 'Tamoxifeno';
  @override
  String get finasteride => 'Finasterida';
  @override
  String get dutasteride => 'Dutasterida';
  @override
  String get minoxidil => 'Minoxidil';
  @override
  String get pioglitazone => 'Pioglitazona';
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
  String get cypionateSuspension => 'Suspensión de cipionato';
  @override
  String get medicationEstradiolEnanthate => 'Enantato de estradiol';
  @override
  String get medicationEstradiolValerate => 'Valerato de estradiol';
  @override
  String get medicationEstradiolCypionate => 'Cipionato de estradiol';
  @override
  String get medicationEstradiolUndecylate => 'Undecilato de estradiol';
  @override
  String get medicationEstradiolBenzoate => 'Benzoato de estradiol';
  @override
  String get medicationEstradiolCypionateSuspension =>
      'Suspensión de cipionato de estradiol';
  @override
  String get medicationTestosteroneEnanthate => 'Enantato de testosterona';
  @override
  String get medicationTestosteroneValerate => 'Valerato de testosterona';
  @override
  String get medicationTestosteroneCypionate => 'Cipionato de testosterona';
  @override
  String get medicationTestosteroneUndecylate => 'Undecilato de testosterona';
  @override
  String get medicationTestosteroneBenzoate => 'Benzoato de testosterona';
  @override
  String get medicationTestosteroneCypionateSuspension =>
      'Suspensión de cipionato de testosterona';
  @override
  String get injection => 'Inxección';
  @override
  String get oral => 'Oral';
  @override
  String get sublingual => 'Sublingual';
  @override
  String get patch => 'Parche';
  @override
  String get gel => 'Xel';
  @override
  String get implant => 'Implante';
  @override
  String get suppository => 'Supositorio';
  @override
  String get transdermalSpray => 'Espray transdérmico';
  @override
  String get transdermalDrops => 'Pingas transdérmicas';
  @override
  String get deliveryForm => 'Presentación';
  @override
  String get deliveryFormPump => 'Dosificador';
  @override
  String get deliveryFormSachet => 'Sobre';
  @override
  String get deliveryFormGram => 'Tubo';
  @override
  String get valueComparisonEqual => 'Igual a';
  @override
  String get valueComparisonBelow => 'Igual ou inferior a';
  @override
  String get valueComparisonAbove => 'Igual ou superior a';
  @override
  String get injectionSideLeft => 'Esquerda';
  @override
  String get injectionSideRight => 'Dereita';
  @override
  String get placementLeft => 'Lado esquerdo';
  @override
  String get placementRight => 'Lado dereito';
  @override
  String get placementLeftThigh => 'Coxa esquerda';
  @override
  String get placementRightThigh => 'Coxa dereita';
  @override
  String get placementLeftArm => 'Brazo esquerdo';
  @override
  String get placementRightArm => 'Brazo dereito';
  @override
  String get placementLeftButtock => 'Nádega esquerda';
  @override
  String get placementRightButtock => 'Nádega dereita';
  @override
  String get placementLeftAbdomen => 'Abdome esquerdo';
  @override
  String get placementRightAbdomen => 'Abdome dereito';
  @override
  String get applicationSites => 'Zonas de aplicación';
  @override
  String get applicationSitesDescription =>
      'Xestiona as zonas entre as que rotas';
  @override
  String get applicationSitesInstructions =>
      'Xestiona as zonas entre as que rotas. As zonas suxírense segundo o teu historial de tomas. Mantén premido para reordenar.';
  @override
  String get addApplicationSite => 'Engadir zona';
  @override
  String get customSiteLabel => 'Nome de zona personalizado';
  @override
  String get noApplicationSitesYet => 'Aínda non hai zonas';
  @override
  String get addSiteToGetStarted =>
      'Engade unha zona a continuación para comezar.';
  @override
  String get placementSuggestionPerScheduleTitle => 'Suxerir por horario';
  @override
  String get placementSuggestionPerScheduleDescription =>
      'Basea a suxestión da seguinte zona unicamente no historial deste horario.';
  @override
  String get requiredField => 'Campo obrigatorio';
  @override
  String get mustBePositiveNumber => 'Debe ser un número positivo';
  @override
  String get mustBeBetween1And28 => 'Debe estar entre 1 e 28';
  @override
  String mustBeAtMost({required Object max}) => 'Non pode superar ${max}';
  @override
  String get invalidTotalAmount => 'Cantidade total non válida';
  @override
  String get cannotExceedTotalCapacity => 'Non pode superar a capacidade total';
  @override
  String get calculatorTickValue => 'Valor de 1 raíña';
  @override
  String get calculatorTicks => 'raíñas';
  @override
  String get calculatorMolarMass => 'Masa molar';
  @override
  String get calculatorEnterEstradiol => 'O teu nivel de estradiol';
  @override
  String get calculatorEnterTestosterone => 'O teu nivel de testosterona';
  @override
  String get levelCalculator => 'Calculadora de niveis';
  @override
  String get doseConcentration => 'Concentración';
  @override
  String get decimalSeparator => 'Separador decimal';
  @override
  String get decimalPoint => 'Punto (0.5)';
  @override
  String get decimalComma => 'Coma (0,5)';
  @override
  String get levelsWidgetTitle => 'Niveis de estradiol';
  @override
  String get levelsWidgetDescription =>
      'Amosa o teu nivel estimado de estradiol arredor de agora';
  @override
  String get levelsWidgetPreviewSample => 'Agora 182 pg/mL';
  @override
  String get chartFutureIntake => '(toma futura)';
  @override
  String get bloodTestSimulated => 'Simulado';
  @override
  String get bloodTestMissingIntakes => 'Non calibra: faltan tomas anteriores';
  @override
  String get bloodTestNotExact => 'Non calibra: o nivel non é exacto';
  @override
  String get simulateFutureIntake => 'Simular a toma futura';
  @override
  String get simulateRecurringIntakes => 'Simular de forma recorrente';
  @override
  String daysAgoCount({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('gl'))(
        count,
        one: 'fai ${count} día',
        other: 'fai ${count} días',
      );
  @override
  String inDaysCount({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('gl'))(
        count,
        one: 'dentro de ${count} día',
        other: 'dentro de ${count} días',
      );
  @override
  String scheduleFrequencyEveryNDays({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('gl'))(
        count,
        one: 'Cada ${count} día',
        other: 'Cada ${count} días',
      );
  @override
  String schedulesCreated({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('gl'))(
        count,
        one: '${count} creado',
        other: '${count} creados',
      );
  @override
  String remaining({required num count, required Object unit}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('gl'))(
        count,
        one: '${count} ${unit} restante',
        other: '${count} ${unit} restantes',
      );
  @override
  String syringeRemaining({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('gl'))(
        count,
        one: 'Queda ${count} xiringa',
        other: 'Quedan ${count} xiringa',
      );
  @override
  String wipeRemaining({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('gl'))(
        count,
        one: 'Queda ${count} toalliña',
        other: 'Quedan ${count} toalliñas',
      );
  @override
  String needleRemaining({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('gl'))(
        count,
        one: 'Queda ${count} agulla',
        other: 'Quedan ${count} agullas',
      );
  @override
  String glovesRemaining({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('gl'))(
        count,
        one: 'Queda ${count} guante',
        other: 'Quedan ${count} guantes',
      );
  @override
  String bandageRemaining({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('gl'))(
        count,
        one: 'Queda ${count} venda',
        other: 'Quedan ${count} vendas',
      );
  @override
  String scheduleFrequencyOnDayEveryNMonths(
          {required num count, required Object day}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('gl'))(
        count,
        one: 'O día ${day} de cada mes',
        other: 'O día ${day}, cada ${count} meses',
      );
  @override
  String onHrtForDays({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('gl'))(
        count,
        one: 'En TH desde hai 1 día',
        other: 'En TH desde hai ${count} días',
      );
  @override
  String onHrtForWeeks({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('gl'))(
        count,
        one: 'En TH desde hai 1 semana',
        other: 'En TH desde hai ${count} semanas',
      );
  @override
  String onHrtForMonths({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('gl'))(
        count,
        one: 'En TH desde hai 1 mes',
        other: 'En TH desde hai ${count} meses',
      );
  @override
  String onHrtForYears({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('gl'))(
        count,
        one: 'En TH desde hai 1 ano',
        other: 'En TH desde hai ${count} anos',
      );
  @override
  String intakesLoggedCount({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('gl'))(
        count,
        one: '1 toma rexistrada',
        other: '${count} tomas rexistradas',
      );
  @override
  String administrationRouteUnitPill({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('gl'))(
        count,
        one: 'comprimido',
        other: 'comprimidos',
      );
  @override
  String administrationRouteUnitPatch({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('gl'))(
        count,
        one: 'parche',
        other: 'parches',
      );
  @override
  String administrationRouteUnitPump({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('gl'))(
        count,
        one: 'pulsación',
        other: 'pulsacións',
      );
  @override
  String administrationRouteUnitSachet({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('gl'))(
        count,
        one: 'sobre',
        other: 'sobres',
      );
  @override
  String administrationRouteUnitGram({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('gl'))(
        count,
        one: 'gramo',
        other: 'gramos',
      );
  @override
  String administrationRouteUnitImplant({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('gl'))(
        count,
        one: 'implante',
        other: 'implantes',
      );
  @override
  String administrationRouteUnitSuppository({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('gl'))(
        count,
        one: 'supositorio',
        other: 'supositorios',
      );
  @override
  String administrationRouteUnitSpray({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('gl'))(
        count,
        one: 'pulverización',
        other: 'pulverizacións',
      );
}

/// The flat map containing all translations for locale <gl>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsGl {
  dynamic _flatMapFunction(String path) {
    return switch (path) {
      'appTitle' => 'Mona',
      'nav_home' => 'Mona',
      'nav_intakes' => 'Tomas',
      'nav_levels' => 'Niveis',
      'nav_supplies' => 'Provisións',
      'takeAnIntake' => 'Rexistrar unha toma',
      'addAnItem' => 'Engadir un elemento',
      'empty_home' => 'Comeza engadindo un horario na Configuración',
      'allDone' => 'Todo feito!',
      'noIntakesDue' => 'Non hai tomas pendentes hoxe',
      'upcoming' => 'Seguintes',
      'taken' => 'Tomado',
      'yesterday' => 'onte',
      'tomorrow' => 'mañá',
      'lastTaken' => 'Última toma',
      'neverTakenYet' => 'Non tomado nunca',
      'scheduleFrequencyDaily' => 'Tódolos días',
      'scheduleFrequencyInterval' => 'Intervalo',
      'scheduleFrequencyWeekly' => 'Semanalmente',
      'newUpdateAvailable' => 'Hai unha nova actualización dispoñible!',
      'goToSettings' => 'Ir a Configuración',
      'settingsTitle' => 'Configuración',
      'notifications' => 'Notificacións',
      'schedulesAndNotifications' => 'Horarios e notificacións',
      'general' => 'Xeral',
      'schedules' => 'Horarios',
      'noSchedules' => 'Sen horarios',
      'language' => 'Idioma',
      'languageFollowDevice' => 'Seguir o idioma do dispositivo',
      'enableNotifications' => 'Activar notificacións',
      'enableNotificationsDescription' => 'Enviar recordatorios',
      'notificationsDisabledTitle' => 'As notificacións están desactivadas',
      'clickToOpenSettings' => 'Preme para abrir a configuración',
      'exactRemindersDisabled' => 'Os recordatorio exactos están desactivados',
      'remindersDelayed' =>
        'Os recordatorios poden ter unha lixeira demora. Preme para abrir a configuración.',
      'medicalSettings' => 'Configuración médica',
      'theme' => 'Aspecto',
      'themeCustomizeColors' => 'Personaliza as cores da aplicación',
      'customThemeEnabled' => 'Aspecto personalizado',
      'themeGenerate' => 'Xerar',
      'themeVariant' => 'Variante',
      'themeContrast' => 'Contraste',
      'themeContrastStandard' => 'Estándar',
      'themeContrastMedium' => 'Medio',
      'themeContrastHigh' => 'Alto',
      'autoUpdate' => 'Actualización automática',
      'autoUpdateDescription' =>
        'Buscar actualizacións automaticamente cando se inicie a aplicación',
      'checkForUpdates' => 'Buscar actualizacións',
      'checkForUpdatesDescription' =>
        'Busca a última versión manualmente\nIsto conectarache ao Internet\n(Non se enviarán datos)',
      'appVersion' => ({required Object version}) =>
          'Versión ${version} de Mona',
      'exportFailed' => ({required Object error}) =>
          'Error ao exportar: ${error}',
      'importDataTitle' => 'Importar Datos',
      'importDataSubtitle' => 'Restaurar datos dende unha copia JSON',
      'importDataOverwriteWarning' =>
        'Isto sobrescribirá todos os teus datos actuais coa copia. Esta acción non se pode desfacer. Queres continuar?',
      'importConfirm' => 'Importar',
      'importSuccessfulTitle' => 'Importación exitosa',
      'importRestartRequired' =>
        'Por favor reinicia a aplicación para aplicar os datos restaurados.',
      'closeApp' => 'Cerrar Aplicación',
      'importFailed' => ({required Object error}) =>
          'Error ao importar: ${error}',
      'updates' => 'Actualizacións',
      'dataManagement' => 'Xestión de Datos',
      'exportDataTitle' => 'Exportar Datos',
      'exportDataSubtitle' => 'Garda os teus datos a un arquivo JSON',
      'units' => 'Unidades',
      'updateNoCompatibleApk' =>
        'Non se encontraron actualizacións compatibles co teu dispositivo.',
      'updateAppUpToDate' => 'A túa aplicación está ao día!',
      'updateCheckNetworkError' =>
        'Non se puido buscar actualizacións en este momento.',
      'updateDialogTitle' => 'Actualización Dispoñible',
      'updateDialogBody' => (
              {required Object latest, required Object current}) =>
          'A versión ${latest} está dispoñible! (Actual: ${current})\n\nUnha actualización compatible co teu dispositivo está lista para ser instalada.',
      'updateDownloadAndInstall' => 'Descargar e Instalar',
      'updateInstallPermissionRequired' =>
        'Fan falta permisos para instalar actualizacións.',
      'updateDownloadingTitle' => 'Descargando Actualización...',
      'updateFailedOpenInstaller' => ({required Object message}) =>
          'Error ao abrir o instalador: ${message}',
      'updateDownloadFailed' =>
        'Descarga errada. Por favor comproba a túa conexión.',
      'notificationMedicationReminderTitle' =>
        ({required Object scheduleName}) => 'Hora de tomar ${scheduleName}',
      'notificationMedicationReminderBodyDate' => ({required Object date}) =>
          'Programado para ${date}',
      'notificationMedicationReminderBodyTime' => ({required Object time}) =>
          'Programado para ${time}',
      'notificationMedicationReminderBodyWeekday' =>
        ({required Object weekday}) => 'Programado para ${weekday}',
      'addSchedule' => 'Engadir un horario',
      'addScheduleToGetStarted' => 'Engade un horario para comezar.',
      'newSchedule' => 'Novo horario',
      'every' => 'Cada',
      'days' => 'días',
      'startDate' => 'Data de inicio',
      'pickATime' => 'Escolle unha hora',
      'addIntakeTime' => 'Engade unha hora',
      'editScheduleInfo' => 'Editar información do horario',
      'scheduling' => 'Programación',
      'editSchedule' => 'Editar horario',
      'deleteSchedule' => ({required Object name}) => 'Eliminar ${name}?',
      'addNotification' => 'Engadir unha notificación',
      'empty_intakes' => 'As doses tomadas aparecerán aquí',
      'chooseSchedule' => 'Selecciona un horario',
      'addSchedulesFirst' => 'Engade horarios primeiro.',
      'editIntake' => 'Editar toma',
      'date' => 'Data',
      'amount' => 'Cantidade',
      'takenAmount' => 'Cantidade tomada',
      'wastedAmount' => 'Cantidade desperdiciada',
      'none' => 'Ningún',
      'supplyItem' => 'Elemento de provisións',
      'injectionSide' => 'Lado de inxección',
      'deleteIntake' => 'Eliminar esta toma?',
      'takeMedication' => ({required Object scheduleName}) =>
          'Tomar ${scheduleName}',
      'takeIntake' => 'Rexistrar toma',
      'intakeRecorded' => 'Toma rexistrada',
      'deadSpace' => 'Espazo morto',
      'notes' => 'Notas',
      'microliters' => 'μL',
      'milliliters' => 'mL',
      'bloodTestsTitle' => 'Análises de sangue',
      'empty_blood_tests' =>
        'Os análises de sangue feitos aparecerán aquí. Comeza utilizando o botón de Engadir!',
      'addBloodTest' => 'Engadir análise de sangue',
      'editBloodTest' => 'Editar análise de sangue',
      'newBloodTest' => 'Novo análise de sangue',
      'deleteBloodTest' => 'Eliminar este análise de sangue?',
      'estradiolLevelLabel' => 'Nivel de Estradiol',
      'testosteroneLevelLabel' => 'Nivel de Testosterona',
      'bloodTestDateLabel' => 'Data da análise',
      'chartNowConcentration' => ({required Object value}) => 'Agora ${value}',
      'chartBloodTestLevelTooltip' =>
        ({required Object date, required Object level}) => '${date}: ${level}',
      'chartLevelTooltip' => ({required Object date, required Object level}) =>
          '${date}: ${level}',
      'empty_supplies' => 'Sen provisións. Engade un elemento para comezar.',
      'newItem' => 'Novo elemento',
      'adminRoute' => 'Ruta de administración',
      'totalAmount' => 'Cantidade total',
      'concentration' => 'Concentración',
      'editItem' => 'Editar elemento',
      'usedAmount' => 'Cantidade usada',
      'deleteItem' => ({required Object name}) => 'Eliminar ${name}?',
      'allItemsFilter' => 'Todos',
      'medicationItemsFilter' => 'Medicación',
      'genericItems' => 'Consumibles',
      'medicationItemType' => 'Medicación',
      'genericItemType' => 'Consumible',
      'supplyType' => 'Tipo',
      'syringe' => 'Xiringa',
      'wipe' => 'Toalliñas',
      'needle' => 'Agullas',
      'gloves' => 'Guantes',
      'bandage' => 'Vendas',
      'add' => 'Engadir',
      'save' => 'Gardar',
      'cancel' => 'Cancelar',
      'next' => 'Seguinte',
      'delete' => 'Eliminar',
      'deleteElement' => 'Eliminar este elemento?',
      'irreversibleAction' => 'Esta acción non se pode desfacer.',
      'name' => 'Nome',
      'molecule' => 'Molécula',
      'ester' => 'Éster',
      'estradiol' => 'Estradiol',
      'progesterone' => 'Proxesterona',
      'testosterone' => 'Testosterona',
      'nandrolone' => 'Nandrolona',
      'dihydrotestosterone' => 'Dihidrotestosterona',
      'spironolactone' => 'Espironolactona',
      'cyproteroneAcetate' => 'Acetato de ciproterona',
      'asNeeded' => 'Cando sexa necesario',
      'scheduleFrequencyDailyDescription' => 'Todos os días, a horas concretas',
      'scheduleFrequencyIntervalDescription' => 'Cada poucos días',
      'scheduleFrequencyWeeklyDescription' => 'Certos días da semana',
      'scheduleFrequencyMonthly' => 'Mensual',
      'scheduleFrequencyMonthlyDescription' => 'O mesmo día de cada mes',
      'scheduleFrequencyAsNeeded' => 'Cando sexa necesario',
      'scheduleFrequencyAsNeededDescription' => 'Sen horario fixo',
      'anchorToLastIntake' => 'Recalcular segundo a última toma',
      'anchorToLastIntakeDescription' =>
        'Programa a seguinte toma un intervalo completo despois da última',
      'getInvolved' => 'Participa',
      'reportBug' => 'Informar dun erro',
      'reportBugDescription' => 'Abre unha incidencia en GitHub',
      'translateApp' => 'Traduce a app',
      'translateAppDescription' => 'Axuda a traducir Mona en Weblate',
      'missingTranslation' => 'Falta algunha tradución?',
      'donate' => 'Doar',
      'donateDescription' => 'Apoia a Mona en Ko-fi',
      'backupSaved' => 'Copia de seguridade gardada',
      'secretSettings' => 'Axustes secretos',
      'slimeMode' => 'Modo slime',
      'dayOfMonth' => 'Día do mes',
      'months' => 'meses',
      'LevelsCalibration' => 'Calibración',
      'LevelsCalibrationDescription' =>
        'Calibra o simulador coas análises de sangue',
      'HrtCounter' => 'Tempo en TH',
      'HrtCounterDescription' =>
        'Amosa canto tempo levas en TH e o total de tomas',
      'hrtStartDate' => 'Data de inicio da TH',
      'hrtStartDateDefault' => 'Data da túa primeira toma',
      'hrtWidgetPlaceholder' => 'Abre Mona para rexistrar a túa primeira toma',
      'hrtWidgetPreviewSample' => 'En TH desde hai 8 meses',
      'hrtWidgetPreviewIntakeSample' => '16 tomas rexistradas',
      'startOfDay' => 'Inicio do día',
      'startOfDayDescription' => ({required Object time}) =>
          'O tempo antes das ${time} conta para o día anterior',
      'addWastedAmount' => 'Engadir cantidade desperdiciada',
      'clear' => 'Borrar',
      'chooseItem' => 'Escolle un elemento',
      'noItemsToAdd' => 'Non hai elementos dispoñibles',
      'addDeadSpace' => 'Engadir espazo morto',
      'suggested' => 'Suxerido',
      'deadSpaceStandard' => 'Estándar',
      'deadSpaceLowDeadSpaceSyringe' => 'Xiringa de baixo espazo morto',
      'deadSpaceLowDeadSpaceNeedle' => 'Agulla de baixo espazo morto',
      'deadSpaceFixedNeedle' => 'Xiringa de agulla fixa',
      'deadSpaceCustom' => 'Personalizado',
      'enterDeadSpace' => 'Introduce un espazo morto',
      'injectionType' => 'Tipo de inxección',
      'intramuscular' => 'Intramuscular',
      'subcutaneous' => 'Subcutánea',
      'empty_levels' =>
        'Engade unha análise de sangue ou rexistra unha inxección de estradiol para comezar',
      'estradiolLevelsTitle' => 'Niveis de estradiol',
      'week' => 'S',
      'twoWeeks' => '2 S',
      'threeMonths' => '3 M',
      'sixMonths' => '6 M',
      'month' => 'M',
      'year' => 'A',
      'dosePerUnitLabel' => ({required Object unit}) => 'Dose por ${unit}',
      'syringeType' => 'Tipo de xiringa',
      'needleType' => 'Tipo de agulla',
      'notSpecified' => 'Sen especificar',
      'syringeTypeStandard' => 'Estándar',
      'syringeTypeLowDeadSpace' => 'Baixo espazo morto',
      'syringeTypeFixedNeedle' => 'Agulla fixa',
      'needleTypeStandard' => 'Estándar',
      'needleTypeLowDeadSpace' => 'Baixo espazo morto',
      'ok' => 'Aceptar',
      'leuprorelinAcetate' => 'Acetato de leuprorelina',
      'bicalutamide' => 'Bicalutamida',
      'decapeptyl' => 'Decapeptyl',
      'raloxifene' => 'Raloxifeno',
      'tamoxifen' => 'Tamoxifeno',
      'finasteride' => 'Finasterida',
      'dutasteride' => 'Dutasterida',
      'minoxidil' => 'Minoxidil',
      'pioglitazone' => 'Pioglitazona',
      'enanthate' => 'Enantato',
      'valerate' => 'Valerato',
      'cypionate' => 'Cipionato',
      'undecylate' => 'Undecilato',
      'benzoate' => 'Benzoato',
      'cypionateSuspension' => 'Suspensión de cipionato',
      'medicationEstradiolEnanthate' => 'Enantato de estradiol',
      'medicationEstradiolValerate' => 'Valerato de estradiol',
      'medicationEstradiolCypionate' => 'Cipionato de estradiol',
      'medicationEstradiolUndecylate' => 'Undecilato de estradiol',
      'medicationEstradiolBenzoate' => 'Benzoato de estradiol',
      'medicationEstradiolCypionateSuspension' =>
        'Suspensión de cipionato de estradiol',
      'medicationTestosteroneEnanthate' => 'Enantato de testosterona',
      'medicationTestosteroneValerate' => 'Valerato de testosterona',
      'medicationTestosteroneCypionate' => 'Cipionato de testosterona',
      'medicationTestosteroneUndecylate' => 'Undecilato de testosterona',
      'medicationTestosteroneBenzoate' => 'Benzoato de testosterona',
      'medicationTestosteroneCypionateSuspension' =>
        'Suspensión de cipionato de testosterona',
      'injection' => 'Inxección',
      'oral' => 'Oral',
      'sublingual' => 'Sublingual',
      'patch' => 'Parche',
      'gel' => 'Xel',
      'implant' => 'Implante',
      'suppository' => 'Supositorio',
      'transdermalSpray' => 'Espray transdérmico',
      'transdermalDrops' => 'Pingas transdérmicas',
      'deliveryForm' => 'Presentación',
      'deliveryFormPump' => 'Dosificador',
      'deliveryFormSachet' => 'Sobre',
      'deliveryFormGram' => 'Tubo',
      'valueComparisonEqual' => 'Igual a',
      'valueComparisonBelow' => 'Igual ou inferior a',
      'valueComparisonAbove' => 'Igual ou superior a',
      'injectionSideLeft' => 'Esquerda',
      'injectionSideRight' => 'Dereita',
      'placementLeft' => 'Lado esquerdo',
      'placementRight' => 'Lado dereito',
      'placementLeftThigh' => 'Coxa esquerda',
      'placementRightThigh' => 'Coxa dereita',
      'placementLeftArm' => 'Brazo esquerdo',
      'placementRightArm' => 'Brazo dereito',
      'placementLeftButtock' => 'Nádega esquerda',
      'placementRightButtock' => 'Nádega dereita',
      'placementLeftAbdomen' => 'Abdome esquerdo',
      'placementRightAbdomen' => 'Abdome dereito',
      'applicationSites' => 'Zonas de aplicación',
      'applicationSitesDescription' => 'Xestiona as zonas entre as que rotas',
      'applicationSitesInstructions' =>
        'Xestiona as zonas entre as que rotas. As zonas suxírense segundo o teu historial de tomas. Mantén premido para reordenar.',
      'addApplicationSite' => 'Engadir zona',
      'customSiteLabel' => 'Nome de zona personalizado',
      'noApplicationSitesYet' => 'Aínda non hai zonas',
      'addSiteToGetStarted' => 'Engade unha zona a continuación para comezar.',
      'placementSuggestionPerScheduleTitle' => 'Suxerir por horario',
      'placementSuggestionPerScheduleDescription' =>
        'Basea a suxestión da seguinte zona unicamente no historial deste horario.',
      'requiredField' => 'Campo obrigatorio',
      'mustBePositiveNumber' => 'Debe ser un número positivo',
      'mustBeBetween1And28' => 'Debe estar entre 1 e 28',
      'mustBeAtMost' => ({required Object max}) => 'Non pode superar ${max}',
      'invalidTotalAmount' => 'Cantidade total non válida',
      'cannotExceedTotalCapacity' => 'Non pode superar a capacidade total',
      'calculatorTickValue' => 'Valor de 1 raíña',
      'calculatorTicks' => 'raíñas',
      'calculatorMolarMass' => 'Masa molar',
      'calculatorEnterEstradiol' => 'O teu nivel de estradiol',
      'calculatorEnterTestosterone' => 'O teu nivel de testosterona',
      'levelCalculator' => 'Calculadora de niveis',
      'doseConcentration' => 'Concentración',
      'decimalSeparator' => 'Separador decimal',
      'decimalPoint' => 'Punto (0.5)',
      'decimalComma' => 'Coma (0,5)',
      'levelsWidgetTitle' => 'Niveis de estradiol',
      'levelsWidgetDescription' =>
        'Amosa o teu nivel estimado de estradiol arredor de agora',
      'levelsWidgetPreviewSample' => 'Agora 182 pg/mL',
      'chartFutureIntake' => '(toma futura)',
      'bloodTestSimulated' => 'Simulado',
      'bloodTestMissingIntakes' => 'Non calibra: faltan tomas anteriores',
      'bloodTestNotExact' => 'Non calibra: o nivel non é exacto',
      'simulateFutureIntake' => 'Simular a toma futura',
      'simulateRecurringIntakes' => 'Simular de forma recorrente',
      'daysAgoCount' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('gl'))(
            count,
            one: 'fai ${count} día',
            other: 'fai ${count} días',
          ),
      'inDaysCount' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('gl'))(
            count,
            one: 'dentro de ${count} día',
            other: 'dentro de ${count} días',
          ),
      'scheduleFrequencyEveryNDays' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('gl'))(
            count,
            one: 'Cada ${count} día',
            other: 'Cada ${count} días',
          ),
      'schedulesCreated' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('gl'))(
            count,
            one: '${count} creado',
            other: '${count} creados',
          ),
      'remaining' => ({required num count, required Object unit}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('gl'))(
            count,
            one: '${count} ${unit} restante',
            other: '${count} ${unit} restantes',
          ),
      'syringeRemaining' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('gl'))(
            count,
            one: 'Queda ${count} xiringa',
            other: 'Quedan ${count} xiringa',
          ),
      'wipeRemaining' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('gl'))(
            count,
            one: 'Queda ${count} toalliña',
            other: 'Quedan ${count} toalliñas',
          ),
      'needleRemaining' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('gl'))(
            count,
            one: 'Queda ${count} agulla',
            other: 'Quedan ${count} agullas',
          ),
      'glovesRemaining' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('gl'))(
            count,
            one: 'Queda ${count} guante',
            other: 'Quedan ${count} guantes',
          ),
      'bandageRemaining' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('gl'))(
            count,
            one: 'Queda ${count} venda',
            other: 'Quedan ${count} vendas',
          ),
      'scheduleFrequencyOnDayEveryNMonths' => (
              {required num count, required Object day}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('gl'))(
            count,
            one: 'O día ${day} de cada mes',
            other: 'O día ${day}, cada ${count} meses',
          ),
      'onHrtForDays' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('gl'))(
            count,
            one: 'En TH desde hai 1 día',
            other: 'En TH desde hai ${count} días',
          ),
      'onHrtForWeeks' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('gl'))(
            count,
            one: 'En TH desde hai 1 semana',
            other: 'En TH desde hai ${count} semanas',
          ),
      'onHrtForMonths' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('gl'))(
            count,
            one: 'En TH desde hai 1 mes',
            other: 'En TH desde hai ${count} meses',
          ),
      'onHrtForYears' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('gl'))(
            count,
            one: 'En TH desde hai 1 ano',
            other: 'En TH desde hai ${count} anos',
          ),
      'intakesLoggedCount' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('gl'))(
            count,
            one: '1 toma rexistrada',
            other: '${count} tomas rexistradas',
          ),
      'administrationRouteUnitPill' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('gl'))(
            count,
            one: 'comprimido',
            other: 'comprimidos',
          ),
      'administrationRouteUnitPatch' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('gl'))(
            count,
            one: 'parche',
            other: 'parches',
          ),
      'administrationRouteUnitPump' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('gl'))(
            count,
            one: 'pulsación',
            other: 'pulsacións',
          ),
      'administrationRouteUnitSachet' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('gl'))(
            count,
            one: 'sobre',
            other: 'sobres',
          ),
      'administrationRouteUnitGram' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('gl'))(
            count,
            one: 'gramo',
            other: 'gramos',
          ),
      'administrationRouteUnitImplant' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('gl'))(
            count,
            one: 'implante',
            other: 'implantes',
          ),
      'administrationRouteUnitSuppository' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('gl'))(
            count,
            one: 'supositorio',
            other: 'supositorios',
          ),
      'administrationRouteUnitSpray' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('gl'))(
            count,
            one: 'pulverización',
            other: 'pulverizacións',
          ),
      _ => null,
    };
  }
}
