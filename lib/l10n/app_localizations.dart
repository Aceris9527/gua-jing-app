import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('zh'),
    Locale('zh', 'TW'),
  ];

  /// No description provided for @appName.
  ///
  /// In zh, this message translates to:
  /// **'卦境'**
  String get appName;

  /// No description provided for @homeTab.
  ///
  /// In zh, this message translates to:
  /// **'首页'**
  String get homeTab;

  /// No description provided for @meTab.
  ///
  /// In zh, this message translates to:
  /// **'我的'**
  String get meTab;

  /// No description provided for @homeSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'以六爻节奏整理问题，在一次完整起卦中获得可执行的情绪指引。'**
  String get homeSubtitle;

  /// No description provided for @homeCapabilitiesTitle.
  ///
  /// In zh, this message translates to:
  /// **'首版能力'**
  String get homeCapabilitiesTitle;

  /// No description provided for @homeCapability1.
  ///
  /// In zh, this message translates to:
  /// **'1. 输入问题，选择关注主题。'**
  String get homeCapability1;

  /// No description provided for @homeCapability2.
  ///
  /// In zh, this message translates to:
  /// **'2. 连续投币 6 次，自动生成主卦与变卦。'**
  String get homeCapability2;

  /// No description provided for @homeCapability3.
  ///
  /// In zh, this message translates to:
  /// **'3. 查看一句话结果、详细解读并分享。'**
  String get homeCapability3;

  /// No description provided for @startDivinationButton.
  ///
  /// In zh, this message translates to:
  /// **'开始占卜'**
  String get startDivinationButton;

  /// No description provided for @dailyReadingComingSoonButton.
  ///
  /// In zh, this message translates to:
  /// **'今日一卦（即将开放）'**
  String get dailyReadingComingSoonButton;

  /// No description provided for @complianceNotice.
  ///
  /// In zh, this message translates to:
  /// **'本应用仅提供娱乐占卜与传统文化体验，不构成医疗、投资或未来结果承诺。'**
  String get complianceNotice;

  /// No description provided for @dailyReadingTitle.
  ///
  /// In zh, this message translates to:
  /// **'今日一卦'**
  String get dailyReadingTitle;

  /// No description provided for @dailyReadingReservedTitle.
  ///
  /// In zh, this message translates to:
  /// **'V1.5 预留能力'**
  String get dailyReadingReservedTitle;

  /// No description provided for @dailyReadingComingSoonDescription.
  ///
  /// In zh, this message translates to:
  /// **'今日一卦将在 V1.5 开放，当前版本先完成起卦与结果闭环。'**
  String get dailyReadingComingSoonDescription;

  /// No description provided for @divinationSetupTitle.
  ///
  /// In zh, this message translates to:
  /// **'问卦设置'**
  String get divinationSetupTitle;

  /// No description provided for @divinationTopicTitle.
  ///
  /// In zh, this message translates to:
  /// **'占卜类型'**
  String get divinationTopicTitle;

  /// No description provided for @divinationTopicCareer.
  ///
  /// In zh, this message translates to:
  /// **'事业'**
  String get divinationTopicCareer;

  /// No description provided for @divinationTopicLove.
  ///
  /// In zh, this message translates to:
  /// **'感情'**
  String get divinationTopicLove;

  /// No description provided for @divinationTopicWealth.
  ///
  /// In zh, this message translates to:
  /// **'财运'**
  String get divinationTopicWealth;

  /// No description provided for @divinationTopicGeneral.
  ///
  /// In zh, this message translates to:
  /// **'其它（默认）'**
  String get divinationTopicGeneral;

  /// No description provided for @optionalQuestionTitle.
  ///
  /// In zh, this message translates to:
  /// **'问题（可选）'**
  String get optionalQuestionTitle;

  /// No description provided for @optionalQuestionHint.
  ///
  /// In zh, this message translates to:
  /// **'你可以写下此刻最想确认的问题，也可以留空直接起卦。'**
  String get optionalQuestionHint;

  /// No description provided for @currentInfoTitle.
  ///
  /// In zh, this message translates to:
  /// **'当前信息'**
  String get currentInfoTitle;

  /// No description provided for @timezoneFieldLabel.
  ///
  /// In zh, this message translates to:
  /// **'当前时区'**
  String get timezoneFieldLabel;

  /// No description provided for @currentTimeFieldLabel.
  ///
  /// In zh, this message translates to:
  /// **'当前时间'**
  String get currentTimeFieldLabel;

  /// No description provided for @lunarFieldLabel.
  ///
  /// In zh, this message translates to:
  /// **'农历干支'**
  String get lunarFieldLabel;

  /// No description provided for @locationFieldLabel.
  ///
  /// In zh, this message translates to:
  /// **'地理位置'**
  String get locationFieldLabel;

  /// No description provided for @loadingLabel.
  ///
  /// In zh, this message translates to:
  /// **'正在获取'**
  String get loadingLabel;

  /// No description provided for @calculatingLabel.
  ///
  /// In zh, this message translates to:
  /// **'正在计算'**
  String get calculatingLabel;

  /// No description provided for @locationResolving.
  ///
  /// In zh, this message translates to:
  /// **'正在申请定位权限并获取当前位置'**
  String get locationResolving;

  /// No description provided for @locationPermissionHint.
  ///
  /// In zh, this message translates to:
  /// **'进入页面时已申请定位权限，未授权则不显示'**
  String get locationPermissionHint;

  /// No description provided for @enteringShakePageButton.
  ///
  /// In zh, this message translates to:
  /// **'进入摇卦页...'**
  String get enteringShakePageButton;

  /// No description provided for @nextStepButton.
  ///
  /// In zh, this message translates to:
  /// **'下一步'**
  String get nextStepButton;

  /// No description provided for @shakePageTitle.
  ///
  /// In zh, this message translates to:
  /// **'摇卦页'**
  String get shakePageTitle;

  /// No description provided for @refillForm.
  ///
  /// In zh, this message translates to:
  /// **'重新填写'**
  String get refillForm;

  /// No description provided for @hexagramInterpretationTitle.
  ///
  /// In zh, this message translates to:
  /// **'卦象解读'**
  String get hexagramInterpretationTitle;

  /// No description provided for @restartDivination.
  ///
  /// In zh, this message translates to:
  /// **'重新起卦'**
  String get restartDivination;

  /// No description provided for @coinRulesTitle.
  ///
  /// In zh, this message translates to:
  /// **'投币规则'**
  String get coinRulesTitle;

  /// No description provided for @coinRuleOldYang.
  ///
  /// In zh, this message translates to:
  /// **'3 阳 = 老阳（变爻）'**
  String get coinRuleOldYang;

  /// No description provided for @coinRuleYoungYang.
  ///
  /// In zh, this message translates to:
  /// **'2 阳 1 阴 = 少阳'**
  String get coinRuleYoungYang;

  /// No description provided for @coinRuleYoungYin.
  ///
  /// In zh, this message translates to:
  /// **'2 阴 1 阳 = 少阴'**
  String get coinRuleYoungYin;

  /// No description provided for @coinRuleOldYin.
  ///
  /// In zh, this message translates to:
  /// **'3 阴 = 老阴（变爻）'**
  String get coinRuleOldYin;

  /// No description provided for @shakeDivinationTitle.
  ///
  /// In zh, this message translates to:
  /// **'摇动起卦'**
  String get shakeDivinationTitle;

  /// No description provided for @ritualIntroLabel.
  ///
  /// In zh, this message translates to:
  /// **'铜钱在上，龟壳在下。点击开始占卜后，铜钱会收入壳中，等待你摇动手机。'**
  String get ritualIntroLabel;

  /// No description provided for @ritualLoadingCoinsLabel.
  ///
  /// In zh, this message translates to:
  /// **'铜钱正在入壳，准备开始这一轮起卦。'**
  String get ritualLoadingCoinsLabel;

  /// No description provided for @ritualWaitingShakeLabel.
  ///
  /// In zh, this message translates to:
  /// **'请拿起手机摇动。检测到停止后，龟壳会倒出铜钱并判定当前爻。'**
  String get ritualWaitingShakeLabel;

  /// No description provided for @ritualShakingLabel.
  ///
  /// In zh, this message translates to:
  /// **'正在感应摇动强度，保持自然节奏，停下后自动落币。'**
  String get ritualShakingLabel;

  /// No description provided for @ritualPouringLabel.
  ///
  /// In zh, this message translates to:
  /// **'龟壳倒出铜钱，正在根据正反面判定本轮爻象。'**
  String get ritualPouringLabel;

  /// No description provided for @ritualLineFocusLabel.
  ///
  /// In zh, this message translates to:
  /// **'本轮卦象已显现，稍后会归位到左上角。'**
  String get ritualLineFocusLabel;

  /// No description provided for @ritualLineDockingLabel.
  ///
  /// In zh, this message translates to:
  /// **'卦象正在归位，准备进入下一轮。'**
  String get ritualLineDockingLabel;

  /// No description provided for @ritualFinalExpandLabel.
  ///
  /// In zh, this message translates to:
  /// **'六爻已成，正在展开完整卦象。'**
  String get ritualFinalExpandLabel;

  /// No description provided for @ritualResultReadyLabel.
  ///
  /// In zh, this message translates to:
  /// **'卦象解读已生成。'**
  String get ritualResultReadyLabel;

  /// No description provided for @shakeGuideIdle.
  ///
  /// In zh, this message translates to:
  /// **'请摇动手机'**
  String get shakeGuideIdle;

  /// No description provided for @shakeGuideActive.
  ///
  /// In zh, this message translates to:
  /// **'继续自然摇动，停下后自动落币'**
  String get shakeGuideActive;

  /// No description provided for @shakeGuideDescription.
  ///
  /// In zh, this message translates to:
  /// **'系统会在你停止摇动后自动判定当前爻。'**
  String get shakeGuideDescription;

  /// No description provided for @shakeGuideFallbackDescription.
  ///
  /// In zh, this message translates to:
  /// **'当前环境无法稳定读取传感器，可点击下方按钮模拟摇动。'**
  String get shakeGuideFallbackDescription;

  /// No description provided for @shakeGuideSimulateButton.
  ///
  /// In zh, this message translates to:
  /// **'未触发时，点此模拟摇动'**
  String get shakeGuideSimulateButton;

  /// No description provided for @shakeGuideSimulateOnlyButton.
  ///
  /// In zh, this message translates to:
  /// **'点击模拟摇动'**
  String get shakeGuideSimulateOnlyButton;

  /// No description provided for @coinFaceYang.
  ///
  /// In zh, this message translates to:
  /// **'阳'**
  String get coinFaceYang;

  /// No description provided for @coinFaceYin.
  ///
  /// In zh, this message translates to:
  /// **'阴'**
  String get coinFaceYin;

  /// No description provided for @lineOldYang.
  ///
  /// In zh, this message translates to:
  /// **'老阳'**
  String get lineOldYang;

  /// No description provided for @lineYoungYang.
  ///
  /// In zh, this message translates to:
  /// **'少阳'**
  String get lineYoungYang;

  /// No description provided for @lineOldYin.
  ///
  /// In zh, this message translates to:
  /// **'老阴'**
  String get lineOldYin;

  /// No description provided for @lineYoungYin.
  ///
  /// In zh, this message translates to:
  /// **'少阴'**
  String get lineYoungYin;

  /// No description provided for @resultPageTitle.
  ///
  /// In zh, this message translates to:
  /// **'结果'**
  String get resultPageTitle;

  /// No description provided for @resultEmptyTitle.
  ///
  /// In zh, this message translates to:
  /// **'还没有可展示的结果'**
  String get resultEmptyTitle;

  /// No description provided for @resultEmptyMessage.
  ///
  /// In zh, this message translates to:
  /// **'请先完成 6 次投币，再进入结果页。'**
  String get resultEmptyMessage;

  /// No description provided for @resultEmptyAction.
  ///
  /// In zh, this message translates to:
  /// **'返回起卦'**
  String get resultEmptyAction;

  /// No description provided for @resultDetailTitle.
  ///
  /// In zh, this message translates to:
  /// **'详细解读'**
  String get resultDetailTitle;

  /// No description provided for @hexagramStructureTitle.
  ///
  /// In zh, this message translates to:
  /// **'六爻结构'**
  String get hexagramStructureTitle;

  /// No description provided for @questionLabel.
  ///
  /// In zh, this message translates to:
  /// **'你的问题：'**
  String get questionLabel;

  /// No description provided for @contextSnapshotTitle.
  ///
  /// In zh, this message translates to:
  /// **'问卦背景'**
  String get contextSnapshotTitle;

  /// No description provided for @timezoneLabel.
  ///
  /// In zh, this message translates to:
  /// **'时区：'**
  String get timezoneLabel;

  /// No description provided for @currentTimeLabel.
  ///
  /// In zh, this message translates to:
  /// **'时间：'**
  String get currentTimeLabel;

  /// No description provided for @lunarLabel.
  ///
  /// In zh, this message translates to:
  /// **'农历：'**
  String get lunarLabel;

  /// No description provided for @locationLabel.
  ///
  /// In zh, this message translates to:
  /// **'位置：'**
  String get locationLabel;

  /// No description provided for @fallbackSummary.
  ///
  /// In zh, this message translates to:
  /// **'眼前局势有推进空间，但更适合在观察中稳步行动。'**
  String get fallbackSummary;

  /// No description provided for @fallbackDetail.
  ///
  /// In zh, this message translates to:
  /// **'当前卦象暂无专属解读，建议把注意力放回现实处境：先澄清目标，再用稳定节奏推进下一步。'**
  String get fallbackDetail;

  /// No description provided for @shareResultButton.
  ///
  /// In zh, this message translates to:
  /// **'分享结果'**
  String get shareResultButton;

  /// No description provided for @shareTitle.
  ///
  /// In zh, this message translates to:
  /// **'卦境 · 本次占卜结果'**
  String get shareTitle;

  /// No description provided for @shareQuestionEmpty.
  ///
  /// In zh, this message translates to:
  /// **'未填写具体问题'**
  String get shareQuestionEmpty;

  /// No description provided for @shareSummaryLabel.
  ///
  /// In zh, this message translates to:
  /// **'一句话：{value}'**
  String shareSummaryLabel(Object value);

  /// No description provided for @shareDetailLabel.
  ///
  /// In zh, this message translates to:
  /// **'补充：{value}'**
  String shareDetailLabel(Object value);

  /// No description provided for @primaryHexagramLabel.
  ///
  /// In zh, this message translates to:
  /// **'主卦：{value}'**
  String primaryHexagramLabel(Object value);

  /// No description provided for @changedHexagramLabel.
  ///
  /// In zh, this message translates to:
  /// **'变卦：{value}'**
  String changedHexagramLabel(Object value);

  /// No description provided for @generatedAtLabel.
  ///
  /// In zh, this message translates to:
  /// **'起卦时间：{value}'**
  String generatedAtLabel(Object value);

  /// No description provided for @hexagramLineOrdinal.
  ///
  /// In zh, this message translates to:
  /// **'第{value}爻'**
  String hexagramLineOrdinal(int value);

  /// No description provided for @historyTitle.
  ///
  /// In zh, this message translates to:
  /// **'占卜历史'**
  String get historyTitle;

  /// No description provided for @historyEntryDescription.
  ///
  /// In zh, this message translates to:
  /// **'查看本地保存的起卦记录，并进入对应结果页回看。'**
  String get historyEntryDescription;

  /// No description provided for @historyEmptyState.
  ///
  /// In zh, this message translates to:
  /// **'还没有历史记录，完成一次占卜后会自动保存到这里。'**
  String get historyEmptyState;

  /// No description provided for @historyLoadError.
  ///
  /// In zh, this message translates to:
  /// **'历史记录读取失败，请稍后重试。'**
  String get historyLoadError;

  /// No description provided for @historyResultTitle.
  ///
  /// In zh, this message translates to:
  /// **'历史结果'**
  String get historyResultTitle;

  /// No description provided for @historyResultMissing.
  ///
  /// In zh, this message translates to:
  /// **'没有找到对应的历史记录。'**
  String get historyResultMissing;

  /// No description provided for @historySummaryChip.
  ///
  /// In zh, this message translates to:
  /// **'历史回看'**
  String get historySummaryChip;

  /// No description provided for @meNicknamePlaceholder.
  ///
  /// In zh, this message translates to:
  /// **'未登录用户'**
  String get meNicknamePlaceholder;

  /// No description provided for @meSubtitlePlaceholder.
  ///
  /// In zh, this message translates to:
  /// **'以平稳节奏记录每一次问卦。'**
  String get meSubtitlePlaceholder;

  /// No description provided for @themeModeTitle.
  ///
  /// In zh, this message translates to:
  /// **'主题模式'**
  String get themeModeTitle;

  /// No description provided for @themeModeSystem.
  ///
  /// In zh, this message translates to:
  /// **'跟随系统'**
  String get themeModeSystem;

  /// No description provided for @themeModeLight.
  ///
  /// In zh, this message translates to:
  /// **'浅色'**
  String get themeModeLight;

  /// No description provided for @themeModeDark.
  ///
  /// In zh, this message translates to:
  /// **'深色'**
  String get themeModeDark;

  /// No description provided for @privacyPolicyTitle.
  ///
  /// In zh, this message translates to:
  /// **'隐私政策'**
  String get privacyPolicyTitle;

  /// No description provided for @userAgreementTitle.
  ///
  /// In zh, this message translates to:
  /// **'用户协议'**
  String get userAgreementTitle;

  /// No description provided for @privacyPolicyPlaceholder.
  ///
  /// In zh, this message translates to:
  /// **'隐私政策内容将在后续版本补充。'**
  String get privacyPolicyPlaceholder;

  /// No description provided for @userAgreementPlaceholder.
  ///
  /// In zh, this message translates to:
  /// **'用户协议内容将在后续版本补充。'**
  String get userAgreementPlaceholder;

  /// No description provided for @versionLabel.
  ///
  /// In zh, this message translates to:
  /// **'版本号'**
  String get versionLabel;

  /// No description provided for @versionUnavailable.
  ///
  /// In zh, this message translates to:
  /// **'暂时无法读取版本信息'**
  String get versionUnavailable;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['zh'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'zh':
      {
        switch (locale.countryCode) {
          case 'TW':
            return AppLocalizationsZhTw();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
