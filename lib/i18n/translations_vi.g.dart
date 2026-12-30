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
class TranslationsVi extends Translations
    with BaseTranslations<AppLocale, Translations> {
  /// You can call this constructor and build your own translation instance of this locale.
  /// Constructing via the enum [AppLocale.build] is preferred.
  TranslationsVi(
      {Map<String, Node>? overrides,
      PluralResolver? cardinalResolver,
      PluralResolver? ordinalResolver,
      TranslationMetadata<AppLocale, Translations>? meta})
      : assert(overrides == null,
            'Set "translation_overrides: true" in order to enable this feature.'),
        $meta = meta ??
            TranslationMetadata(
              locale: AppLocale.vi,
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

  /// Metadata for the translations of <vi>.
  @override
  final TranslationMetadata<AppLocale, Translations> $meta;

  /// Access flat map
  @override
  dynamic operator [](String key) =>
      $meta.getTranslation(key) ?? super.$meta.getTranslation(key);

  late final TranslationsVi _root = this; // ignore: unused_field

  @override
  TranslationsVi $copyWith(
          {TranslationMetadata<AppLocale, Translations>? meta}) =>
      TranslationsVi(meta: meta ?? this.$meta);

  // Translations
  @override
  String get appTitle => 'Mona';
  @override
  String get nav_home => 'Mona';
  @override
  String get nav_intakes => 'Lần dùng';
  @override
  String get nav_levels => 'Nồng độ';
  @override
  String get nav_supplies => 'Vật tư';
  @override
  String get takeAnIntake => 'Ghi một lần dùng';
  @override
  String get addAnItem => 'Thêm một mục';
  @override
  String get empty_home => 'Hãy bắt đầu bằng cách thêm lịch trong Cài đặt';
  @override
  String get allDone => 'Đã xong hết!';
  @override
  String get noIntakesDue => 'Hôm nay không có lần dùng nào';
  @override
  String get upcoming => 'Sắp tới';
  @override
  String get asNeeded => 'Khi cần';
  @override
  String get taken => 'Đã dùng';
  @override
  String get yesterday => 'hôm qua';
  @override
  String get tomorrow => 'ngày mai';
  @override
  String get lastTaken => 'Lần dùng gần nhất';
  @override
  String get neverTakenYet => 'Chưa dùng lần nào';
  @override
  String get scheduleFrequencyDaily => 'Hằng ngày';
  @override
  String get scheduleFrequencyDailyDescription =>
      'Mỗi ngày, vào những giờ cố định';
  @override
  String get scheduleFrequencyInterval => 'Khoảng cách';
  @override
  String get scheduleFrequencyIntervalDescription => 'Vài ngày một lần';
  @override
  String get scheduleFrequencyWeekly => 'Hằng tuần';
  @override
  String get scheduleFrequencyWeeklyDescription => 'Một số ngày trong tuần';
  @override
  String get scheduleFrequencyMonthly => 'Hằng tháng';
  @override
  String get scheduleFrequencyMonthlyDescription => 'Cùng một ngày mỗi tháng';
  @override
  String get scheduleFrequencyAsNeeded => 'Khi cần';
  @override
  String get scheduleFrequencyAsNeededDescription => 'Không có lịch cố định';
  @override
  String get newUpdateAvailable => 'Đã có bản cập nhật mới!';
  @override
  String get goToSettings => 'Mở Cài đặt';
  @override
  String get settingsTitle => 'Cài đặt';
  @override
  String get notifications => 'Thông báo';
  @override
  String get schedulesAndNotifications => 'Lịch và thông báo';
  @override
  String get general => 'Chung';
  @override
  String get schedules => 'Lịch';
  @override
  String get noSchedules => 'Chưa có lịch';
  @override
  String get language => 'Ngôn ngữ';
  @override
  String get languageFollowDevice => 'Theo ngôn ngữ của thiết bị';
  @override
  String get enableNotifications => 'Bật thông báo';
  @override
  String get enableNotificationsDescription => 'Gửi lời nhắc';
  @override
  String get anchorToLastIntake => 'Tính lại dựa trên lần dùng gần nhất';
  @override
  String get anchorToLastIntakeDescription =>
      'Xếp lần dùng tiếp theo cách lần dùng gần nhất đúng một khoảng cách';
  @override
  String get notificationsDisabledTitle => 'Thông báo đang tắt';
  @override
  String get clickToOpenSettings => 'Nhấn để mở cài đặt';
  @override
  String get exactRemindersDisabled => 'Giờ nhắc chính xác đang bị tắt';
  @override
  String get remindersDelayed =>
      'Lời nhắc có thể bị trễ đôi chút. Chạm để mở cài đặt.';
  @override
  String get medicalSettings => 'Cài đặt y tế';
  @override
  String get theme => 'Giao diện';
  @override
  String get themeCustomizeColors => 'Tùy chỉnh màu sắc của ứng dụng';
  @override
  String get customThemeEnabled => 'Giao diện tùy chỉnh';
  @override
  String get themeGenerate => 'Tạo';
  @override
  String get themeVariant => 'Biến thể';
  @override
  String get themeContrast => 'Độ tương phản';
  @override
  String get themeContrastStandard => 'Tiêu chuẩn';
  @override
  String get themeContrastMedium => 'Trung bình';
  @override
  String get themeContrastHigh => 'Cao';
  @override
  String get autoUpdate => 'Tự động cập nhật';
  @override
  String get autoUpdateDescription =>
      'Tự động kiểm tra bản cập nhật mới khi mở ứng dụng';
  @override
  String get checkForUpdates => 'Kiểm tra cập nhật';
  @override
  String get checkForUpdatesDescription =>
      'Kiểm tra phiên bản mới nhất theo cách thủ công\nThao tác này sẽ kết nối Internet\n(Không có dữ liệu nào được gửi đi)';
  @override
  String appVersion({required Object version}) => 'Mona phiên bản ${version}';
  @override
  String get getInvolved => 'Tham gia đóng góp';
  @override
  String get reportBug => 'Báo lỗi';
  @override
  String get reportBugDescription => 'Mở một issue trên GitHub';
  @override
  String get translateApp => 'Dịch ứng dụng';
  @override
  String get translateAppDescription => 'Giúp dịch Mona trên Weblate';
  @override
  String get missingTranslation => 'Thiếu bản dịch?';
  @override
  String get donate => 'Ủng hộ';
  @override
  String get donateDescription => 'Ủng hộ Mona trên Ko-fi';
  @override
  String get backupSaved => 'Đã lưu bản sao lưu';
  @override
  String exportFailed({required Object error}) => 'Xuất thất bại: ${error}';
  @override
  String get importDataTitle => 'Nhập dữ liệu';
  @override
  String get importDataSubtitle => 'Khôi phục dữ liệu từ bản sao lưu JSON';
  @override
  String get importDataOverwriteWarning =>
      'Thao tác này sẽ ghi đè toàn bộ dữ liệu hiện tại bằng bản sao lưu. Không thể hoàn tác. Bạn có muốn tiếp tục không?';
  @override
  String get importConfirm => 'Nhập';
  @override
  String get importSuccessfulTitle => 'Nhập thành công';
  @override
  String get importRestartRequired =>
      'Vui lòng khởi động lại ứng dụng để áp dụng dữ liệu đã khôi phục.';
  @override
  String get closeApp => 'Đóng ứng dụng';
  @override
  String importFailed({required Object error}) => 'Nhập thất bại: ${error}';
  @override
  String get updates => 'Cập nhật';
  @override
  String get dataManagement => 'Quản lý dữ liệu';
  @override
  String get exportDataTitle => 'Xuất dữ liệu';
  @override
  String get exportDataSubtitle => 'Lưu dữ liệu của bạn vào tệp JSON';
  @override
  String get units => 'Đơn vị';
  @override
  String get updateNoCompatibleApk =>
      'Không tìm thấy bản cập nhật tương thích với thiết bị của bạn.';
  @override
  String get updateAppUpToDate => 'Ứng dụng của bạn đã là bản mới nhất!';
  @override
  String get updateCheckNetworkError => 'Hiện không thể kiểm tra cập nhật.';
  @override
  String get updateDialogTitle => 'Có bản cập nhật';
  @override
  String updateDialogBody({required Object latest, required Object current}) =>
      'Đã có phiên bản ${latest}! (Hiện tại: ${current})\n\nMột bản cập nhật tương thích với thiết bị của bạn đã sẵn sàng để cài đặt.';
  @override
  String get updateDownloadAndInstall => 'Tải về và cài đặt';
  @override
  String get updateInstallPermissionRequired =>
      'Cần cấp quyền để cài đặt bản cập nhật.';
  @override
  String get updateDownloadingTitle => 'Đang tải bản cập nhật...';
  @override
  String updateFailedOpenInstaller({required Object message}) =>
      'Không mở được trình cài đặt: ${message}';
  @override
  String get updateDownloadFailed =>
      'Tải về thất bại. Vui lòng kiểm tra kết nối.';
  @override
  String get secretSettings => 'Cài đặt bí mật';
  @override
  String get slimeMode => 'Chế độ slime';
  @override
  String notificationMedicationReminderTitle({required Object scheduleName}) =>
      'Đến giờ dùng ${scheduleName}';
  @override
  String notificationMedicationReminderBodyDate({required Object date}) =>
      'Đã lên lịch vào ${date}';
  @override
  String notificationMedicationReminderBodyTime({required Object time}) =>
      'Đã lên lịch lúc ${time}';
  @override
  String notificationMedicationReminderBodyWeekday({required Object weekday}) =>
      'Đã lên lịch vào ${weekday}';
  @override
  String get addSchedule => 'Thêm lịch';
  @override
  String get addScheduleToGetStarted => 'Thêm một lịch để bắt đầu.';
  @override
  String get newSchedule => 'Lịch mới';
  @override
  String get every => 'Mỗi';
  @override
  String get days => 'ngày';
  @override
  String get dayOfMonth => 'Ngày trong tháng';
  @override
  String get months => 'tháng';
  @override
  String get startDate => 'Ngày bắt đầu';
  @override
  String get pickATime => 'Chọn giờ';
  @override
  String get addIntakeTime => 'Thêm giờ';
  @override
  String get editScheduleInfo => 'Sửa thông tin lịch';
  @override
  String get scheduling => 'Lên lịch';
  @override
  String get editSchedule => 'Sửa lịch';
  @override
  String deleteSchedule({required Object name}) => 'Xóa ${name}?';
  @override
  String get addNotification => 'Thêm thông báo';
  @override
  String get empty_intakes => 'Các lần đã dùng sẽ hiện ở đây';
  @override
  String get LevelsCalibration => 'Hiệu chuẩn';
  @override
  String get LevelsCalibrationDescription =>
      'Hiệu chuẩn trình mô phỏng dựa trên xét nghiệm máu';
  @override
  String get HrtCounter => 'Thời gian dùng HRT';
  @override
  String get HrtCounterDescription =>
      'Hiển thị bạn đã dùng HRT được bao lâu và tổng số lần dùng';
  @override
  String get hrtStartDate => 'Ngày bắt đầu HRT';
  @override
  String get hrtStartDateDefault => 'Ngày của lần dùng đầu tiên';
  @override
  String get hrtWidgetPlaceholder => 'Mở Mona để ghi lần dùng đầu tiên';
  @override
  String get hrtWidgetPreviewSample => 'Đã dùng HRT được 8 tháng';
  @override
  String get hrtWidgetPreviewIntakeSample => 'Đã ghi 16 lần dùng';
  @override
  String get startOfDay => 'Thời điểm bắt đầu ngày';
  @override
  String startOfDayDescription({required Object time}) =>
      'Thời gian trước ${time} được tính vào ngày hôm trước';
  @override
  String get chooseSchedule => 'Chọn một lịch';
  @override
  String get addSchedulesFirst => 'Hãy thêm lịch trước.';
  @override
  String get editIntake => 'Sửa lần dùng';
  @override
  String get date => 'Ngày';
  @override
  String get amount => 'Lượng';
  @override
  String get takenAmount => 'Lượng đã dùng';
  @override
  String get wastedAmount => 'Lượng hao hụt';
  @override
  String get addWastedAmount => 'Thêm lượng hao hụt';
  @override
  String get none => 'Không có';
  @override
  String get clear => 'Xóa';
  @override
  String get supplyItem => 'Vật tư';
  @override
  String get chooseItem => 'Chọn một mục';
  @override
  String get noItemsToAdd => 'Không có mục nào';
  @override
  String get injectionSide => 'Bên tiêm';
  @override
  String get deleteIntake => 'Xóa lần dùng này?';
  @override
  String takeMedication({required Object scheduleName}) =>
      'Dùng ${scheduleName}';
  @override
  String get takeIntake => 'Ghi lần dùng';
  @override
  String get intakeRecorded => 'Đã ghi lần dùng';
  @override
  String get deadSpace => 'Khoảng chết';
  @override
  String get addDeadSpace => 'Thêm khoảng chết';
  @override
  String get suggested => 'Gợi ý';
  @override
  String get deadSpaceStandard => 'Tiêu chuẩn';
  @override
  String get deadSpaceLowDeadSpaceSyringe => 'Bơm tiêm khoảng chết thấp';
  @override
  String get deadSpaceLowDeadSpaceNeedle => 'Kim tiêm khoảng chết thấp';
  @override
  String get deadSpaceFixedNeedle => 'Bơm tiêm gắn liền kim';
  @override
  String get deadSpaceCustom => 'Tùy chỉnh';
  @override
  String get enterDeadSpace => 'Nhập khoảng chết';
  @override
  String get notes => 'Ghi chú';
  @override
  String get injectionType => 'Kiểu tiêm';
  @override
  String get intramuscular => 'Tiêm bắp';
  @override
  String get subcutaneous => 'Tiêm dưới da';
  @override
  String get empty_levels =>
      'Thêm một xét nghiệm máu hoặc ghi một lần tiêm estradiol để bắt đầu';
  @override
  String get bloodTestsTitle => 'Xét nghiệm máu';
  @override
  String get estradiolLevelsTitle => 'Nồng độ estradiol';
  @override
  String get week => 'T';
  @override
  String get twoWeeks => '2 T';
  @override
  String get threeMonths => '3 Th';
  @override
  String get sixMonths => '6 Th';
  @override
  String get month => 'Th';
  @override
  String get year => 'N';
  @override
  String get empty_blood_tests =>
      'Các xét nghiệm máu đã làm sẽ hiện ở đây. Hãy bắt đầu bằng nút Thêm!';
  @override
  String get addBloodTest => 'Thêm xét nghiệm máu';
  @override
  String get editBloodTest => 'Sửa xét nghiệm máu';
  @override
  String get newBloodTest => 'Xét nghiệm máu mới';
  @override
  String get deleteBloodTest => 'Xóa xét nghiệm máu này?';
  @override
  String get estradiolLevelLabel => 'Nồng độ estradiol';
  @override
  String get testosteroneLevelLabel => 'Nồng độ testosterone';
  @override
  String get bloodTestDateLabel => 'Ngày xét nghiệm';
  @override
  String chartNowConcentration({required Object value}) => 'Hiện tại ${value}';
  @override
  String get empty_supplies => 'Chưa có vật tư. Thêm một mục để bắt đầu.';
  @override
  String get newItem => 'Mục mới';
  @override
  String get adminRoute => 'Đường dùng';
  @override
  String get totalAmount => 'Tổng lượng';
  @override
  String get concentration => 'Nồng độ';
  @override
  String dosePerUnitLabel({required Object unit}) => 'Liều mỗi ${unit}';
  @override
  String get editItem => 'Sửa mục';
  @override
  String get usedAmount => 'Lượng đã dùng';
  @override
  String deleteItem({required Object name}) => 'Xóa ${name}?';
  @override
  String get allItemsFilter => 'Tất cả';
  @override
  String get medicationItemsFilter => 'Thuốc';
  @override
  String get genericItems => 'Vật tư tiêu hao';
  @override
  String get medicationItemType => 'Thuốc';
  @override
  String get genericItemType => 'Vật tư tiêu hao';
  @override
  String get supplyType => 'Loại';
  @override
  String get syringe => 'Bơm tiêm';
  @override
  String get wipe => 'Bông cồn';
  @override
  String get needle => 'Kim tiêm';
  @override
  String get gloves => 'Găng tay';
  @override
  String get bandage => 'Băng dán';
  @override
  String get syringeType => 'Loại bơm tiêm';
  @override
  String get needleType => 'Loại kim tiêm';
  @override
  String get notSpecified => 'Không xác định';
  @override
  String get syringeTypeStandard => 'Tiêu chuẩn';
  @override
  String get syringeTypeLowDeadSpace => 'Khoảng chết thấp';
  @override
  String get syringeTypeFixedNeedle => 'Kim gắn liền';
  @override
  String get needleTypeStandard => 'Tiêu chuẩn';
  @override
  String get needleTypeLowDeadSpace => 'Khoảng chết thấp';
  @override
  String get add => 'Thêm';
  @override
  String get save => 'Lưu';
  @override
  String get cancel => 'Hủy';
  @override
  String get ok => 'OK';
  @override
  String get next => 'Tiếp';
  @override
  String get delete => 'Xóa';
  @override
  String get deleteElement => 'Xóa mục này?';
  @override
  String get irreversibleAction => 'Không thể hoàn tác thao tác này.';
  @override
  String get name => 'Tên';
  @override
  String get molecule => 'Phân tử';
  @override
  String get ester => 'Este';
  @override
  String get estradiol => 'Estradiol';
  @override
  String get progesterone => 'Progesterone';
  @override
  String get testosterone => 'Testosterone';
  @override
  String get nandrolone => 'Nandrolone';
  @override
  String get dihydrotestosterone => 'Dihydrotestosterone';
  @override
  String get spironolactone => 'Spironolactone';
  @override
  String get cyproteroneAcetate => 'Cyproterone acetate';
  @override
  String get leuprorelinAcetate => 'Leuprorelin acetate';
  @override
  String get bicalutamide => 'Bicalutamide';
  @override
  String get decapeptyl => 'Decapeptyl';
  @override
  String get raloxifene => 'Raloxifene';
  @override
  String get tamoxifen => 'Tamoxifen';
  @override
  String get finasteride => 'Finasteride';
  @override
  String get dutasteride => 'Dutasteride';
  @override
  String get minoxidil => 'Minoxidil';
  @override
  String get pioglitazone => 'Pioglitazone';
  @override
  String get enanthate => 'Enanthate';
  @override
  String get valerate => 'Valerate';
  @override
  String get cypionate => 'Cypionate';
  @override
  String get undecylate => 'Undecylate';
  @override
  String get benzoate => 'Benzoate';
  @override
  String get cypionateSuspension => 'Hỗn dịch cypionate';
  @override
  String get medicationEstradiolEnanthate => 'Estradiol enanthate';
  @override
  String get medicationEstradiolValerate => 'Estradiol valerate';
  @override
  String get medicationEstradiolCypionate => 'Estradiol cypionate';
  @override
  String get medicationEstradiolUndecylate => 'Estradiol undecylate';
  @override
  String get medicationEstradiolBenzoate => 'Estradiol benzoate';
  @override
  String get medicationEstradiolCypionateSuspension =>
      'Hỗn dịch estradiol cypionate';
  @override
  String get medicationTestosteroneEnanthate => 'Testosterone enanthate';
  @override
  String get medicationTestosteroneValerate => 'Testosterone valerate';
  @override
  String get medicationTestosteroneCypionate => 'Testosterone cypionate';
  @override
  String get medicationTestosteroneUndecylate => 'Testosterone undecylate';
  @override
  String get medicationTestosteroneBenzoate => 'Testosterone benzoate';
  @override
  String get medicationTestosteroneCypionateSuspension =>
      'Hỗn dịch testosterone cypionate';
  @override
  String get injection => 'Tiêm';
  @override
  String get oral => 'Uống';
  @override
  String get sublingual => 'Ngậm dưới lưỡi';
  @override
  String get patch => 'Miếng dán';
  @override
  String get gel => 'Gel';
  @override
  String get implant => 'Que cấy';
  @override
  String get suppository => 'Viên đặt';
  @override
  String get transdermalSpray => 'Xịt qua da';
  @override
  String get transdermalDrops => 'Nhỏ giọt qua da';
  @override
  String get deliveryForm => 'Dạng';
  @override
  String get deliveryFormPump => 'Chai bơm';
  @override
  String get deliveryFormSachet => 'Gói';
  @override
  String get deliveryFormGram => 'Tuýp';
  @override
  String get valueComparisonEqual => 'Bằng';
  @override
  String get valueComparisonBelow => 'Bằng hoặc thấp hơn';
  @override
  String get valueComparisonAbove => 'Bằng hoặc cao hơn';
  @override
  String get injectionSideLeft => 'Trái';
  @override
  String get injectionSideRight => 'Phải';
  @override
  String get placementLeft => 'Bên trái';
  @override
  String get placementRight => 'Bên phải';
  @override
  String get placementLeftThigh => 'Đùi trái';
  @override
  String get placementRightThigh => 'Đùi phải';
  @override
  String get placementLeftArm => 'Cánh tay trái';
  @override
  String get placementRightArm => 'Cánh tay phải';
  @override
  String get placementLeftButtock => 'Mông trái';
  @override
  String get placementRightButtock => 'Mông phải';
  @override
  String get placementLeftAbdomen => 'Bụng trái';
  @override
  String get placementRightAbdomen => 'Bụng phải';
  @override
  String get applicationSites => 'Vị trí dùng thuốc';
  @override
  String get applicationSitesDescription => 'Quản lý các vị trí bạn luân phiên';
  @override
  String get applicationSitesInstructions =>
      'Quản lý các vị trí bạn luân phiên. Vị trí được gợi ý dựa trên lịch sử các lần dùng. Nhấn giữ để sắp xếp lại.';
  @override
  String get addApplicationSite => 'Thêm vị trí';
  @override
  String get customSiteLabel => 'Tên vị trí tùy chỉnh';
  @override
  String get noApplicationSitesYet => 'Chưa có vị trí nào';
  @override
  String get addSiteToGetStarted => 'Thêm một vị trí bên dưới để bắt đầu.';
  @override
  String get placementSuggestionPerScheduleTitle => 'Gợi ý theo từng lịch';
  @override
  String get placementSuggestionPerScheduleDescription =>
      'Chỉ dựa vào lịch sử của lịch này để gợi ý vị trí tiếp theo.';
  @override
  String get requiredField => 'Trường bắt buộc';
  @override
  String get mustBePositiveNumber => 'Phải là số dương';
  @override
  String get mustBeBetween1And28 => 'Phải nằm trong khoảng từ 1 đến 28';
  @override
  String mustBeAtMost({required Object max}) => 'Tối đa là ${max}';
  @override
  String get invalidTotalAmount => 'Tổng lượng không hợp lệ';
  @override
  String get cannotExceedTotalCapacity => 'Không được vượt quá tổng dung tích';
  @override
  String get calculatorTickValue => 'Giá trị của 1 vạch';
  @override
  String get calculatorTicks => 'vạch';
  @override
  String get calculatorMolarMass => 'Khối lượng mol';
  @override
  String get calculatorEnterEstradiol => 'Nồng độ estradiol của bạn';
  @override
  String get calculatorEnterTestosterone => 'Nồng độ testosterone của bạn';
  @override
  String get levelCalculator => 'Máy tính nồng độ';
  @override
  String get doseConcentration => 'Nồng độ';
  @override
  String get decimalSeparator => 'Dấu thập phân';
  @override
  String get decimalPoint => 'Dấu chấm (0.5)';
  @override
  String get decimalComma => 'Dấu phẩy (0,5)';
  @override
  String get levelsWidgetTitle => 'Nồng độ estradiol';
  @override
  String get levelsWidgetDescription =>
      'Hiển thị nồng độ estradiol ước tính của bạn quanh thời điểm hiện tại';
  @override
  String get levelsWidgetPreviewSample => 'Hiện tại 182 pg/mL';
  @override
  String get chartFutureIntake => '(liều sắp tới)';
  @override
  String get bloodTestSimulated => 'Mô phỏng';
  @override
  String get bloodTestMissingIntakes =>
      'Không dùng để hiệu chuẩn: thiếu các liều trước đó';
  @override
  String get bloodTestNotExact =>
      'Không dùng để hiệu chuẩn: nồng độ không chính xác';
  @override
  String get simulateFutureIntake => 'Mô phỏng liều sắp tới';
  @override
  String get simulateRecurringIntakes => 'Mô phỏng lặp lại';
  @override
  String daysAgoCount({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('vi'))(
        count,
        other: '${count} ngày trước',
      );
  @override
  String inDaysCount({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('vi'))(
        count,
        other: 'trong ${count} ngày nữa',
      );
  @override
  String scheduleFrequencyEveryNDays({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('vi'))(
        count,
        other: 'Mỗi ${count} ngày',
      );
  @override
  String scheduleFrequencyOnDayEveryNMonths(
          {required num count, required Object day}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('vi'))(
        count,
        other: 'Ngày ${day}, mỗi ${count} tháng',
      );
  @override
  String schedulesCreated({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('vi'))(
        count,
        other: 'Đã tạo ${count}',
      );
  @override
  String onHrtForDays({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('vi'))(
        count,
        other: 'Đã dùng HRT được ${count} ngày',
      );
  @override
  String onHrtForWeeks({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('vi'))(
        count,
        other: 'Đã dùng HRT được ${count} tuần',
      );
  @override
  String onHrtForMonths({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('vi'))(
        count,
        other: 'Đã dùng HRT được ${count} tháng',
      );
  @override
  String onHrtForYears({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('vi'))(
        count,
        other: 'Đã dùng HRT được ${count} năm',
      );
  @override
  String intakesLoggedCount({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('vi'))(
        count,
        other: 'Đã ghi ${count} lần dùng',
      );
  @override
  String remaining({required num count, required Object unit}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('vi'))(
        count,
        other: 'Còn ${count} ${unit}',
      );
  @override
  String syringeRemaining({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('vi'))(
        count,
        other: 'Còn ${count} bơm tiêm',
      );
  @override
  String wipeRemaining({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('vi'))(
        count,
        other: 'Còn ${count} bông cồn',
      );
  @override
  String needleRemaining({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('vi'))(
        count,
        other: 'Còn ${count} kim tiêm',
      );
  @override
  String glovesRemaining({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('vi'))(
        count,
        other: 'Còn ${count} găng tay',
      );
  @override
  String bandageRemaining({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('vi'))(
        count,
        other: 'Còn ${count} băng dán',
      );
  @override
  String administrationRouteUnitPill({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('vi'))(
        count,
        other: 'viên',
      );
  @override
  String administrationRouteUnitPatch({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('vi'))(
        count,
        other: 'miếng dán',
      );
  @override
  String administrationRouteUnitPump({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('vi'))(
        count,
        other: 'lần bơm',
      );
  @override
  String administrationRouteUnitSachet({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('vi'))(
        count,
        other: 'gói',
      );
  @override
  String administrationRouteUnitGram({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('vi'))(
        count,
        other: 'gam',
      );
  @override
  String administrationRouteUnitImplant({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('vi'))(
        count,
        other: 'que cấy',
      );
  @override
  String administrationRouteUnitSuppository({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('vi'))(
        count,
        other: 'viên đặt',
      );
  @override
  String administrationRouteUnitSpray({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('vi'))(
        count,
        other: 'lần xịt',
      );
}

/// The flat map containing all translations for locale <vi>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsVi {
  dynamic _flatMapFunction(String path) {
    return switch (path) {
      'appTitle' => 'Mona',
      'nav_home' => 'Mona',
      'nav_intakes' => 'Lần dùng',
      'nav_levels' => 'Nồng độ',
      'nav_supplies' => 'Vật tư',
      'takeAnIntake' => 'Ghi một lần dùng',
      'addAnItem' => 'Thêm một mục',
      'empty_home' => 'Hãy bắt đầu bằng cách thêm lịch trong Cài đặt',
      'allDone' => 'Đã xong hết!',
      'noIntakesDue' => 'Hôm nay không có lần dùng nào',
      'upcoming' => 'Sắp tới',
      'asNeeded' => 'Khi cần',
      'taken' => 'Đã dùng',
      'yesterday' => 'hôm qua',
      'tomorrow' => 'ngày mai',
      'lastTaken' => 'Lần dùng gần nhất',
      'neverTakenYet' => 'Chưa dùng lần nào',
      'scheduleFrequencyDaily' => 'Hằng ngày',
      'scheduleFrequencyDailyDescription' => 'Mỗi ngày, vào những giờ cố định',
      'scheduleFrequencyInterval' => 'Khoảng cách',
      'scheduleFrequencyIntervalDescription' => 'Vài ngày một lần',
      'scheduleFrequencyWeekly' => 'Hằng tuần',
      'scheduleFrequencyWeeklyDescription' => 'Một số ngày trong tuần',
      'scheduleFrequencyMonthly' => 'Hằng tháng',
      'scheduleFrequencyMonthlyDescription' => 'Cùng một ngày mỗi tháng',
      'scheduleFrequencyAsNeeded' => 'Khi cần',
      'scheduleFrequencyAsNeededDescription' => 'Không có lịch cố định',
      'newUpdateAvailable' => 'Đã có bản cập nhật mới!',
      'goToSettings' => 'Mở Cài đặt',
      'settingsTitle' => 'Cài đặt',
      'notifications' => 'Thông báo',
      'schedulesAndNotifications' => 'Lịch và thông báo',
      'general' => 'Chung',
      'schedules' => 'Lịch',
      'noSchedules' => 'Chưa có lịch',
      'language' => 'Ngôn ngữ',
      'languageFollowDevice' => 'Theo ngôn ngữ của thiết bị',
      'enableNotifications' => 'Bật thông báo',
      'enableNotificationsDescription' => 'Gửi lời nhắc',
      'anchorToLastIntake' => 'Tính lại dựa trên lần dùng gần nhất',
      'anchorToLastIntakeDescription' =>
        'Xếp lần dùng tiếp theo cách lần dùng gần nhất đúng một khoảng cách',
      'notificationsDisabledTitle' => 'Thông báo đang tắt',
      'clickToOpenSettings' => 'Nhấn để mở cài đặt',
      'exactRemindersDisabled' => 'Giờ nhắc chính xác đang bị tắt',
      'remindersDelayed' =>
        'Lời nhắc có thể bị trễ đôi chút. Chạm để mở cài đặt.',
      'medicalSettings' => 'Cài đặt y tế',
      'theme' => 'Giao diện',
      'themeCustomizeColors' => 'Tùy chỉnh màu sắc của ứng dụng',
      'customThemeEnabled' => 'Giao diện tùy chỉnh',
      'themeGenerate' => 'Tạo',
      'themeVariant' => 'Biến thể',
      'themeContrast' => 'Độ tương phản',
      'themeContrastStandard' => 'Tiêu chuẩn',
      'themeContrastMedium' => 'Trung bình',
      'themeContrastHigh' => 'Cao',
      'autoUpdate' => 'Tự động cập nhật',
      'autoUpdateDescription' =>
        'Tự động kiểm tra bản cập nhật mới khi mở ứng dụng',
      'checkForUpdates' => 'Kiểm tra cập nhật',
      'checkForUpdatesDescription' =>
        'Kiểm tra phiên bản mới nhất theo cách thủ công\nThao tác này sẽ kết nối Internet\n(Không có dữ liệu nào được gửi đi)',
      'appVersion' => ({required Object version}) =>
          'Mona phiên bản ${version}',
      'getInvolved' => 'Tham gia đóng góp',
      'reportBug' => 'Báo lỗi',
      'reportBugDescription' => 'Mở một issue trên GitHub',
      'translateApp' => 'Dịch ứng dụng',
      'translateAppDescription' => 'Giúp dịch Mona trên Weblate',
      'missingTranslation' => 'Thiếu bản dịch?',
      'donate' => 'Ủng hộ',
      'donateDescription' => 'Ủng hộ Mona trên Ko-fi',
      'backupSaved' => 'Đã lưu bản sao lưu',
      'exportFailed' => ({required Object error}) => 'Xuất thất bại: ${error}',
      'importDataTitle' => 'Nhập dữ liệu',
      'importDataSubtitle' => 'Khôi phục dữ liệu từ bản sao lưu JSON',
      'importDataOverwriteWarning' =>
        'Thao tác này sẽ ghi đè toàn bộ dữ liệu hiện tại bằng bản sao lưu. Không thể hoàn tác. Bạn có muốn tiếp tục không?',
      'importConfirm' => 'Nhập',
      'importSuccessfulTitle' => 'Nhập thành công',
      'importRestartRequired' =>
        'Vui lòng khởi động lại ứng dụng để áp dụng dữ liệu đã khôi phục.',
      'closeApp' => 'Đóng ứng dụng',
      'importFailed' => ({required Object error}) => 'Nhập thất bại: ${error}',
      'updates' => 'Cập nhật',
      'dataManagement' => 'Quản lý dữ liệu',
      'exportDataTitle' => 'Xuất dữ liệu',
      'exportDataSubtitle' => 'Lưu dữ liệu của bạn vào tệp JSON',
      'units' => 'Đơn vị',
      'updateNoCompatibleApk' =>
        'Không tìm thấy bản cập nhật tương thích với thiết bị của bạn.',
      'updateAppUpToDate' => 'Ứng dụng của bạn đã là bản mới nhất!',
      'updateCheckNetworkError' => 'Hiện không thể kiểm tra cập nhật.',
      'updateDialogTitle' => 'Có bản cập nhật',
      'updateDialogBody' => (
              {required Object latest, required Object current}) =>
          'Đã có phiên bản ${latest}! (Hiện tại: ${current})\n\nMột bản cập nhật tương thích với thiết bị của bạn đã sẵn sàng để cài đặt.',
      'updateDownloadAndInstall' => 'Tải về và cài đặt',
      'updateInstallPermissionRequired' =>
        'Cần cấp quyền để cài đặt bản cập nhật.',
      'updateDownloadingTitle' => 'Đang tải bản cập nhật...',
      'updateFailedOpenInstaller' => ({required Object message}) =>
          'Không mở được trình cài đặt: ${message}',
      'updateDownloadFailed' => 'Tải về thất bại. Vui lòng kiểm tra kết nối.',
      'secretSettings' => 'Cài đặt bí mật',
      'slimeMode' => 'Chế độ slime',
      'notificationMedicationReminderTitle' =>
        ({required Object scheduleName}) => 'Đến giờ dùng ${scheduleName}',
      'notificationMedicationReminderBodyDate' => ({required Object date}) =>
          'Đã lên lịch vào ${date}',
      'notificationMedicationReminderBodyTime' => ({required Object time}) =>
          'Đã lên lịch lúc ${time}',
      'notificationMedicationReminderBodyWeekday' =>
        ({required Object weekday}) => 'Đã lên lịch vào ${weekday}',
      'addSchedule' => 'Thêm lịch',
      'addScheduleToGetStarted' => 'Thêm một lịch để bắt đầu.',
      'newSchedule' => 'Lịch mới',
      'every' => 'Mỗi',
      'days' => 'ngày',
      'dayOfMonth' => 'Ngày trong tháng',
      'months' => 'tháng',
      'startDate' => 'Ngày bắt đầu',
      'pickATime' => 'Chọn giờ',
      'addIntakeTime' => 'Thêm giờ',
      'editScheduleInfo' => 'Sửa thông tin lịch',
      'scheduling' => 'Lên lịch',
      'editSchedule' => 'Sửa lịch',
      'deleteSchedule' => ({required Object name}) => 'Xóa ${name}?',
      'addNotification' => 'Thêm thông báo',
      'empty_intakes' => 'Các lần đã dùng sẽ hiện ở đây',
      'LevelsCalibration' => 'Hiệu chuẩn',
      'LevelsCalibrationDescription' =>
        'Hiệu chuẩn trình mô phỏng dựa trên xét nghiệm máu',
      'HrtCounter' => 'Thời gian dùng HRT',
      'HrtCounterDescription' =>
        'Hiển thị bạn đã dùng HRT được bao lâu và tổng số lần dùng',
      'hrtStartDate' => 'Ngày bắt đầu HRT',
      'hrtStartDateDefault' => 'Ngày của lần dùng đầu tiên',
      'hrtWidgetPlaceholder' => 'Mở Mona để ghi lần dùng đầu tiên',
      'hrtWidgetPreviewSample' => 'Đã dùng HRT được 8 tháng',
      'hrtWidgetPreviewIntakeSample' => 'Đã ghi 16 lần dùng',
      'startOfDay' => 'Thời điểm bắt đầu ngày',
      'startOfDayDescription' => ({required Object time}) =>
          'Thời gian trước ${time} được tính vào ngày hôm trước',
      'chooseSchedule' => 'Chọn một lịch',
      'addSchedulesFirst' => 'Hãy thêm lịch trước.',
      'editIntake' => 'Sửa lần dùng',
      'date' => 'Ngày',
      'amount' => 'Lượng',
      'takenAmount' => 'Lượng đã dùng',
      'wastedAmount' => 'Lượng hao hụt',
      'addWastedAmount' => 'Thêm lượng hao hụt',
      'none' => 'Không có',
      'clear' => 'Xóa',
      'supplyItem' => 'Vật tư',
      'chooseItem' => 'Chọn một mục',
      'noItemsToAdd' => 'Không có mục nào',
      'injectionSide' => 'Bên tiêm',
      'deleteIntake' => 'Xóa lần dùng này?',
      'takeMedication' => ({required Object scheduleName}) =>
          'Dùng ${scheduleName}',
      'takeIntake' => 'Ghi lần dùng',
      'intakeRecorded' => 'Đã ghi lần dùng',
      'deadSpace' => 'Khoảng chết',
      'addDeadSpace' => 'Thêm khoảng chết',
      'suggested' => 'Gợi ý',
      'deadSpaceStandard' => 'Tiêu chuẩn',
      'deadSpaceLowDeadSpaceSyringe' => 'Bơm tiêm khoảng chết thấp',
      'deadSpaceLowDeadSpaceNeedle' => 'Kim tiêm khoảng chết thấp',
      'deadSpaceFixedNeedle' => 'Bơm tiêm gắn liền kim',
      'deadSpaceCustom' => 'Tùy chỉnh',
      'enterDeadSpace' => 'Nhập khoảng chết',
      'notes' => 'Ghi chú',
      'injectionType' => 'Kiểu tiêm',
      'intramuscular' => 'Tiêm bắp',
      'subcutaneous' => 'Tiêm dưới da',
      'empty_levels' =>
        'Thêm một xét nghiệm máu hoặc ghi một lần tiêm estradiol để bắt đầu',
      'bloodTestsTitle' => 'Xét nghiệm máu',
      'estradiolLevelsTitle' => 'Nồng độ estradiol',
      'week' => 'T',
      'twoWeeks' => '2 T',
      'threeMonths' => '3 Th',
      'sixMonths' => '6 Th',
      'month' => 'Th',
      'year' => 'N',
      'empty_blood_tests' =>
        'Các xét nghiệm máu đã làm sẽ hiện ở đây. Hãy bắt đầu bằng nút Thêm!',
      'addBloodTest' => 'Thêm xét nghiệm máu',
      'editBloodTest' => 'Sửa xét nghiệm máu',
      'newBloodTest' => 'Xét nghiệm máu mới',
      'deleteBloodTest' => 'Xóa xét nghiệm máu này?',
      'estradiolLevelLabel' => 'Nồng độ estradiol',
      'testosteroneLevelLabel' => 'Nồng độ testosterone',
      'bloodTestDateLabel' => 'Ngày xét nghiệm',
      'chartNowConcentration' => ({required Object value}) =>
          'Hiện tại ${value}',
      'empty_supplies' => 'Chưa có vật tư. Thêm một mục để bắt đầu.',
      'newItem' => 'Mục mới',
      'adminRoute' => 'Đường dùng',
      'totalAmount' => 'Tổng lượng',
      'concentration' => 'Nồng độ',
      'dosePerUnitLabel' => ({required Object unit}) => 'Liều mỗi ${unit}',
      'editItem' => 'Sửa mục',
      'usedAmount' => 'Lượng đã dùng',
      'deleteItem' => ({required Object name}) => 'Xóa ${name}?',
      'allItemsFilter' => 'Tất cả',
      'medicationItemsFilter' => 'Thuốc',
      'genericItems' => 'Vật tư tiêu hao',
      'medicationItemType' => 'Thuốc',
      'genericItemType' => 'Vật tư tiêu hao',
      'supplyType' => 'Loại',
      'syringe' => 'Bơm tiêm',
      'wipe' => 'Bông cồn',
      'needle' => 'Kim tiêm',
      'gloves' => 'Găng tay',
      'bandage' => 'Băng dán',
      'syringeType' => 'Loại bơm tiêm',
      'needleType' => 'Loại kim tiêm',
      'notSpecified' => 'Không xác định',
      'syringeTypeStandard' => 'Tiêu chuẩn',
      'syringeTypeLowDeadSpace' => 'Khoảng chết thấp',
      'syringeTypeFixedNeedle' => 'Kim gắn liền',
      'needleTypeStandard' => 'Tiêu chuẩn',
      'needleTypeLowDeadSpace' => 'Khoảng chết thấp',
      'add' => 'Thêm',
      'save' => 'Lưu',
      'cancel' => 'Hủy',
      'ok' => 'OK',
      'next' => 'Tiếp',
      'delete' => 'Xóa',
      'deleteElement' => 'Xóa mục này?',
      'irreversibleAction' => 'Không thể hoàn tác thao tác này.',
      'name' => 'Tên',
      'molecule' => 'Phân tử',
      'ester' => 'Este',
      'estradiol' => 'Estradiol',
      'progesterone' => 'Progesterone',
      'testosterone' => 'Testosterone',
      'nandrolone' => 'Nandrolone',
      'dihydrotestosterone' => 'Dihydrotestosterone',
      'spironolactone' => 'Spironolactone',
      'cyproteroneAcetate' => 'Cyproterone acetate',
      'leuprorelinAcetate' => 'Leuprorelin acetate',
      'bicalutamide' => 'Bicalutamide',
      'decapeptyl' => 'Decapeptyl',
      'raloxifene' => 'Raloxifene',
      'tamoxifen' => 'Tamoxifen',
      'finasteride' => 'Finasteride',
      'dutasteride' => 'Dutasteride',
      'minoxidil' => 'Minoxidil',
      'pioglitazone' => 'Pioglitazone',
      'enanthate' => 'Enanthate',
      'valerate' => 'Valerate',
      'cypionate' => 'Cypionate',
      'undecylate' => 'Undecylate',
      'benzoate' => 'Benzoate',
      'cypionateSuspension' => 'Hỗn dịch cypionate',
      'medicationEstradiolEnanthate' => 'Estradiol enanthate',
      'medicationEstradiolValerate' => 'Estradiol valerate',
      'medicationEstradiolCypionate' => 'Estradiol cypionate',
      'medicationEstradiolUndecylate' => 'Estradiol undecylate',
      'medicationEstradiolBenzoate' => 'Estradiol benzoate',
      'medicationEstradiolCypionateSuspension' =>
        'Hỗn dịch estradiol cypionate',
      'medicationTestosteroneEnanthate' => 'Testosterone enanthate',
      'medicationTestosteroneValerate' => 'Testosterone valerate',
      'medicationTestosteroneCypionate' => 'Testosterone cypionate',
      'medicationTestosteroneUndecylate' => 'Testosterone undecylate',
      'medicationTestosteroneBenzoate' => 'Testosterone benzoate',
      'medicationTestosteroneCypionateSuspension' =>
        'Hỗn dịch testosterone cypionate',
      'injection' => 'Tiêm',
      'oral' => 'Uống',
      'sublingual' => 'Ngậm dưới lưỡi',
      'patch' => 'Miếng dán',
      'gel' => 'Gel',
      'implant' => 'Que cấy',
      'suppository' => 'Viên đặt',
      'transdermalSpray' => 'Xịt qua da',
      'transdermalDrops' => 'Nhỏ giọt qua da',
      'deliveryForm' => 'Dạng',
      'deliveryFormPump' => 'Chai bơm',
      'deliveryFormSachet' => 'Gói',
      'deliveryFormGram' => 'Tuýp',
      'valueComparisonEqual' => 'Bằng',
      'valueComparisonBelow' => 'Bằng hoặc thấp hơn',
      'valueComparisonAbove' => 'Bằng hoặc cao hơn',
      'injectionSideLeft' => 'Trái',
      'injectionSideRight' => 'Phải',
      'placementLeft' => 'Bên trái',
      'placementRight' => 'Bên phải',
      'placementLeftThigh' => 'Đùi trái',
      'placementRightThigh' => 'Đùi phải',
      'placementLeftArm' => 'Cánh tay trái',
      'placementRightArm' => 'Cánh tay phải',
      'placementLeftButtock' => 'Mông trái',
      'placementRightButtock' => 'Mông phải',
      'placementLeftAbdomen' => 'Bụng trái',
      'placementRightAbdomen' => 'Bụng phải',
      'applicationSites' => 'Vị trí dùng thuốc',
      'applicationSitesDescription' => 'Quản lý các vị trí bạn luân phiên',
      'applicationSitesInstructions' =>
        'Quản lý các vị trí bạn luân phiên. Vị trí được gợi ý dựa trên lịch sử các lần dùng. Nhấn giữ để sắp xếp lại.',
      'addApplicationSite' => 'Thêm vị trí',
      'customSiteLabel' => 'Tên vị trí tùy chỉnh',
      'noApplicationSitesYet' => 'Chưa có vị trí nào',
      'addSiteToGetStarted' => 'Thêm một vị trí bên dưới để bắt đầu.',
      'placementSuggestionPerScheduleTitle' => 'Gợi ý theo từng lịch',
      'placementSuggestionPerScheduleDescription' =>
        'Chỉ dựa vào lịch sử của lịch này để gợi ý vị trí tiếp theo.',
      'requiredField' => 'Trường bắt buộc',
      'mustBePositiveNumber' => 'Phải là số dương',
      'mustBeBetween1And28' => 'Phải nằm trong khoảng từ 1 đến 28',
      'mustBeAtMost' => ({required Object max}) => 'Tối đa là ${max}',
      'invalidTotalAmount' => 'Tổng lượng không hợp lệ',
      'cannotExceedTotalCapacity' => 'Không được vượt quá tổng dung tích',
      'calculatorTickValue' => 'Giá trị của 1 vạch',
      'calculatorTicks' => 'vạch',
      'calculatorMolarMass' => 'Khối lượng mol',
      'calculatorEnterEstradiol' => 'Nồng độ estradiol của bạn',
      'calculatorEnterTestosterone' => 'Nồng độ testosterone của bạn',
      'levelCalculator' => 'Máy tính nồng độ',
      'doseConcentration' => 'Nồng độ',
      'decimalSeparator' => 'Dấu thập phân',
      'decimalPoint' => 'Dấu chấm (0.5)',
      'decimalComma' => 'Dấu phẩy (0,5)',
      'levelsWidgetTitle' => 'Nồng độ estradiol',
      'levelsWidgetDescription' =>
        'Hiển thị nồng độ estradiol ước tính của bạn quanh thời điểm hiện tại',
      'levelsWidgetPreviewSample' => 'Hiện tại 182 pg/mL',
      'chartFutureIntake' => '(liều sắp tới)',
      'bloodTestSimulated' => 'Mô phỏng',
      'bloodTestMissingIntakes' =>
        'Không dùng để hiệu chuẩn: thiếu các liều trước đó',
      'bloodTestNotExact' =>
        'Không dùng để hiệu chuẩn: nồng độ không chính xác',
      'simulateFutureIntake' => 'Mô phỏng liều sắp tới',
      'simulateRecurringIntakes' => 'Mô phỏng lặp lại',
      'daysAgoCount' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('vi'))(
            count,
            other: '${count} ngày trước',
          ),
      'inDaysCount' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('vi'))(
            count,
            other: 'trong ${count} ngày nữa',
          ),
      'scheduleFrequencyEveryNDays' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('vi'))(
            count,
            other: 'Mỗi ${count} ngày',
          ),
      'scheduleFrequencyOnDayEveryNMonths' => (
              {required num count, required Object day}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('vi'))(
            count,
            other: 'Ngày ${day}, mỗi ${count} tháng',
          ),
      'schedulesCreated' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('vi'))(
            count,
            other: 'Đã tạo ${count}',
          ),
      'onHrtForDays' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('vi'))(
            count,
            other: 'Đã dùng HRT được ${count} ngày',
          ),
      'onHrtForWeeks' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('vi'))(
            count,
            other: 'Đã dùng HRT được ${count} tuần',
          ),
      'onHrtForMonths' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('vi'))(
            count,
            other: 'Đã dùng HRT được ${count} tháng',
          ),
      'onHrtForYears' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('vi'))(
            count,
            other: 'Đã dùng HRT được ${count} năm',
          ),
      'intakesLoggedCount' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('vi'))(
            count,
            other: 'Đã ghi ${count} lần dùng',
          ),
      'remaining' => ({required num count, required Object unit}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('vi'))(
            count,
            other: 'Còn ${count} ${unit}',
          ),
      'syringeRemaining' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('vi'))(
            count,
            other: 'Còn ${count} bơm tiêm',
          ),
      'wipeRemaining' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('vi'))(
            count,
            other: 'Còn ${count} bông cồn',
          ),
      'needleRemaining' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('vi'))(
            count,
            other: 'Còn ${count} kim tiêm',
          ),
      'glovesRemaining' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('vi'))(
            count,
            other: 'Còn ${count} găng tay',
          ),
      'bandageRemaining' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('vi'))(
            count,
            other: 'Còn ${count} băng dán',
          ),
      'administrationRouteUnitPill' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('vi'))(
            count,
            other: 'viên',
          ),
      'administrationRouteUnitPatch' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('vi'))(
            count,
            other: 'miếng dán',
          ),
      'administrationRouteUnitPump' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('vi'))(
            count,
            other: 'lần bơm',
          ),
      'administrationRouteUnitSachet' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('vi'))(
            count,
            other: 'gói',
          ),
      'administrationRouteUnitGram' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('vi'))(
            count,
            other: 'gam',
          ),
      'administrationRouteUnitImplant' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('vi'))(
            count,
            other: 'que cấy',
          ),
      'administrationRouteUnitSuppository' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('vi'))(
            count,
            other: 'viên đặt',
          ),
      'administrationRouteUnitSpray' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('vi'))(
            count,
            other: 'lần xịt',
          ),
      _ => null,
    };
  }
}
