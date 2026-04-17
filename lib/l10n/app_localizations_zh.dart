// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appName => '卦境';

  @override
  String get homeTab => '首页';

  @override
  String get meTab => '我的';

  @override
  String get homeSubtitle => '以六爻节奏整理问题，在一次完整起卦中获得可执行的情绪指引。';

  @override
  String get homeCapabilitiesTitle => '首版能力';

  @override
  String get homeCapability1 => '1. 输入问题，选择关注主题。';

  @override
  String get homeCapability2 => '2. 连续投币 6 次，自动生成主卦与变卦。';

  @override
  String get homeCapability3 => '3. 查看一句话结果、详细解读并分享。';

  @override
  String get startDivinationButton => '开始占卜';

  @override
  String get dailyReadingComingSoonButton => '今日一卦（即将开放）';

  @override
  String get complianceNotice => '本应用仅提供娱乐占卜与传统文化体验，不构成医疗、投资或未来结果承诺。';

  @override
  String get dailyReadingTitle => '今日一卦';

  @override
  String get dailyReadingReservedTitle => 'V1.5 预留能力';

  @override
  String get dailyReadingComingSoonDescription =>
      '今日一卦将在 V1.5 开放，当前版本先完成起卦与结果闭环。';

  @override
  String get divinationSetupTitle => '问卦设置';

  @override
  String get divinationTopicTitle => '占卜类型';

  @override
  String get divinationTopicCareer => '事业';

  @override
  String get divinationTopicLove => '感情';

  @override
  String get divinationTopicWealth => '财运';

  @override
  String get divinationTopicGeneral => '其它（默认）';

  @override
  String get optionalQuestionTitle => '问题（可选）';

  @override
  String get optionalQuestionHint => '你可以写下此刻最想确认的问题，也可以留空直接起卦。';

  @override
  String get currentInfoTitle => '当前信息';

  @override
  String get timezoneFieldLabel => '当前时区';

  @override
  String get currentTimeFieldLabel => '当前时间';

  @override
  String get lunarFieldLabel => '农历干支';

  @override
  String get locationFieldLabel => '地理位置';

  @override
  String get loadingLabel => '正在获取';

  @override
  String get calculatingLabel => '正在计算';

  @override
  String get locationResolving => '正在申请定位权限并获取当前位置';

  @override
  String get locationPermissionHint => '进入页面时已申请定位权限，未授权则不显示';

  @override
  String get enteringShakePageButton => '进入摇卦页...';

  @override
  String get nextStepButton => '下一步';

  @override
  String get shakePageTitle => '摇卦页';

  @override
  String get refillForm => '重新填写';

  @override
  String get hexagramInterpretationTitle => '卦象解读';

  @override
  String get restartDivination => '重新起卦';

  @override
  String get coinRulesTitle => '投币规则';

  @override
  String get coinRuleOldYang => '3 阳 = 老阳（变爻）';

  @override
  String get coinRuleYoungYang => '2 阳 1 阴 = 少阳';

  @override
  String get coinRuleYoungYin => '2 阴 1 阳 = 少阴';

  @override
  String get coinRuleOldYin => '3 阴 = 老阴（变爻）';

  @override
  String get shakeDivinationTitle => '摇动起卦';

  @override
  String get ritualIntroLabel => '铜钱在上，龟壳在下。点击开始占卜后，铜钱会收入壳中，等待你摇动手机。';

  @override
  String get ritualLoadingCoinsLabel => '铜钱正在入壳，准备开始这一轮起卦。';

  @override
  String get ritualWaitingShakeLabel => '请拿起手机摇动。检测到停止后，龟壳会倒出铜钱并判定当前爻。';

  @override
  String get ritualShakingLabel => '正在感应摇动强度，保持自然节奏，停下后自动落币。';

  @override
  String get ritualPouringLabel => '龟壳倒出铜钱，正在根据正反面判定本轮爻象。';

  @override
  String get ritualLineFocusLabel => '本轮卦象已显现，稍后会归位到左上角。';

  @override
  String get ritualLineDockingLabel => '卦象正在归位，准备进入下一轮。';

  @override
  String get ritualFinalExpandLabel => '六爻已成，正在展开完整卦象。';

  @override
  String get ritualResultReadyLabel => '卦象解读已生成。';

  @override
  String get shakeGuideIdle => '请摇动手机';

  @override
  String get shakeGuideActive => '继续自然摇动，停下后自动落币';

  @override
  String get shakeGuideDescription => '系统会在你停止摇动后自动判定当前爻。';

  @override
  String get shakeGuideFallbackDescription => '当前环境无法稳定读取传感器，可点击下方按钮模拟摇动。';

  @override
  String get shakeGuideSimulateButton => '未触发时，点此模拟摇动';

  @override
  String get shakeGuideSimulateOnlyButton => '点击模拟摇动';

  @override
  String get coinFaceYang => '阳';

  @override
  String get coinFaceYin => '阴';

  @override
  String get lineOldYang => '老阳';

  @override
  String get lineYoungYang => '少阳';

  @override
  String get lineOldYin => '老阴';

  @override
  String get lineYoungYin => '少阴';

  @override
  String get resultPageTitle => '结果';

  @override
  String get resultEmptyTitle => '还没有可展示的结果';

  @override
  String get resultEmptyMessage => '请先完成 6 次投币，再进入结果页。';

  @override
  String get resultEmptyAction => '返回起卦';

  @override
  String get resultDetailTitle => '详细解读';

  @override
  String get hexagramStructureTitle => '六爻结构';

  @override
  String get questionLabel => '你的问题：';

  @override
  String get contextSnapshotTitle => '问卦背景';

  @override
  String get timezoneLabel => '时区：';

  @override
  String get currentTimeLabel => '时间：';

  @override
  String get lunarLabel => '农历：';

  @override
  String get locationLabel => '位置：';

  @override
  String get fallbackSummary => '眼前局势有推进空间，但更适合在观察中稳步行动。';

  @override
  String get fallbackDetail => '当前卦象暂无专属解读，建议把注意力放回现实处境：先澄清目标，再用稳定节奏推进下一步。';

  @override
  String get shareResultButton => '分享结果';

  @override
  String get shareTitle => '卦境 · 本次占卜结果';

  @override
  String get shareQuestionEmpty => '未填写具体问题';

  @override
  String shareSummaryLabel(Object value) {
    return '一句话：$value';
  }

  @override
  String shareDetailLabel(Object value) {
    return '补充：$value';
  }

  @override
  String primaryHexagramLabel(Object value) {
    return '主卦：$value';
  }

  @override
  String changedHexagramLabel(Object value) {
    return '变卦：$value';
  }

  @override
  String generatedAtLabel(Object value) {
    return '起卦时间：$value';
  }

  @override
  String hexagramLineOrdinal(int value) {
    return '第$value爻';
  }

  @override
  String get historyTitle => '占卜历史';

  @override
  String get historyEntryDescription => '查看本地保存的起卦记录，并进入对应结果页回看。';

  @override
  String get historyEmptyState => '还没有历史记录，完成一次占卜后会自动保存到这里。';

  @override
  String get historyLoadError => '历史记录读取失败，请稍后重试。';

  @override
  String get historyResultTitle => '历史结果';

  @override
  String get historyResultMissing => '没有找到对应的历史记录。';

  @override
  String get historySummaryChip => '历史回看';

  @override
  String get meNicknamePlaceholder => '未登录用户';

  @override
  String get meSubtitlePlaceholder => '以平稳节奏记录每一次问卦。';

  @override
  String get themeModeTitle => '主题模式';

  @override
  String get themeModeSystem => '跟随系统';

  @override
  String get themeModeLight => '浅色';

  @override
  String get themeModeDark => '深色';

  @override
  String get privacyPolicyTitle => '隐私政策';

  @override
  String get userAgreementTitle => '用户协议';

  @override
  String get privacyPolicyPlaceholder => '隐私政策内容将在后续版本补充。';

  @override
  String get userAgreementPlaceholder => '用户协议内容将在后续版本补充。';

  @override
  String get versionLabel => '版本号';

  @override
  String get versionUnavailable => '暂时无法读取版本信息';
}

/// The translations for Chinese, as used in Taiwan (`zh_TW`).
class AppLocalizationsZhTw extends AppLocalizationsZh {
  AppLocalizationsZhTw() : super('zh_TW');

  @override
  String get appName => '卦境';

  @override
  String get homeTab => '首頁';

  @override
  String get meTab => '我的';

  @override
  String get homeSubtitle => '以六爻節奏整理問題，在一次完整起卦中獲得可執行的情緒指引。';

  @override
  String get homeCapabilitiesTitle => '首版能力';

  @override
  String get homeCapability1 => '1. 輸入問題，選擇關注主題。';

  @override
  String get homeCapability2 => '2. 連續投幣 6 次，自動生成主卦與變卦。';

  @override
  String get homeCapability3 => '3. 查看一句話結果、詳細解讀並分享。';

  @override
  String get startDivinationButton => '開始占卜';

  @override
  String get dailyReadingComingSoonButton => '今日一卦（即將開放）';

  @override
  String get complianceNotice => '本應用僅提供娛樂占卜與傳統文化體驗，不構成醫療、投資或未來結果承諾。';

  @override
  String get dailyReadingTitle => '今日一卦';

  @override
  String get dailyReadingReservedTitle => 'V1.5 預留能力';

  @override
  String get dailyReadingComingSoonDescription =>
      '今日一卦將在 V1.5 開放，目前版本先完成起卦與結果閉環。';

  @override
  String get divinationSetupTitle => '問卦設定';

  @override
  String get divinationTopicTitle => '占卜類型';

  @override
  String get divinationTopicCareer => '事業';

  @override
  String get divinationTopicLove => '感情';

  @override
  String get divinationTopicWealth => '財運';

  @override
  String get divinationTopicGeneral => '其它（預設）';

  @override
  String get optionalQuestionTitle => '問題（可選）';

  @override
  String get optionalQuestionHint => '你可以寫下此刻最想確認的問題，也可以留空直接起卦。';

  @override
  String get currentInfoTitle => '當前資訊';

  @override
  String get timezoneFieldLabel => '當前時區';

  @override
  String get currentTimeFieldLabel => '當前時間';

  @override
  String get lunarFieldLabel => '農曆干支';

  @override
  String get locationFieldLabel => '地理位置';

  @override
  String get loadingLabel => '讀取中';

  @override
  String get calculatingLabel => '計算中';

  @override
  String get locationResolving => '正在申請定位權限並取得目前位置';

  @override
  String get locationPermissionHint => '進入頁面時已申請定位權限，未授權則不顯示';

  @override
  String get enteringShakePageButton => '進入搖卦頁...';

  @override
  String get nextStepButton => '下一步';

  @override
  String get shakePageTitle => '搖卦頁';

  @override
  String get refillForm => '重新填寫';

  @override
  String get hexagramInterpretationTitle => '卦象解讀';

  @override
  String get restartDivination => '重新起卦';

  @override
  String get coinRulesTitle => '投幣規則';

  @override
  String get coinRuleOldYang => '3 陽 = 老陽（變爻）';

  @override
  String get coinRuleYoungYang => '2 陽 1 陰 = 少陽';

  @override
  String get coinRuleYoungYin => '2 陰 1 陽 = 少陰';

  @override
  String get coinRuleOldYin => '3 陰 = 老陰（變爻）';

  @override
  String get shakeDivinationTitle => '搖動起卦';

  @override
  String get ritualIntroLabel => '銅錢在上，龜殼在下。點擊開始占卜後，銅錢會收入殼中，等待你搖動手機。';

  @override
  String get ritualLoadingCoinsLabel => '銅錢正在入殼，準備開始這一輪起卦。';

  @override
  String get ritualWaitingShakeLabel => '請拿起手機搖動。檢測到停止後，龜殼會倒出銅錢並判定當前爻。';

  @override
  String get ritualShakingLabel => '正在感應搖動強度，保持自然節奏，停下後自動落幣。';

  @override
  String get ritualPouringLabel => '龜殼倒出銅錢，正在根據正反面判定本輪爻象。';

  @override
  String get ritualLineFocusLabel => '本輪卦象已顯現，稍後會歸位到左上角。';

  @override
  String get ritualLineDockingLabel => '卦象正在歸位，準備進入下一輪。';

  @override
  String get ritualFinalExpandLabel => '六爻已成，正在展開完整卦象。';

  @override
  String get ritualResultReadyLabel => '卦象解讀已生成。';

  @override
  String get shakeGuideIdle => '請搖動手機';

  @override
  String get shakeGuideActive => '繼續自然搖動，停下後自動落幣';

  @override
  String get shakeGuideDescription => '系統會在你停止搖動後自動判定當前爻。';

  @override
  String get shakeGuideFallbackDescription => '目前環境無法穩定讀取感測器，可點擊下方按鈕模擬搖動。';

  @override
  String get shakeGuideSimulateButton => '未觸發時，點此模擬搖動';

  @override
  String get shakeGuideSimulateOnlyButton => '點擊模擬搖動';

  @override
  String get coinFaceYang => '陽';

  @override
  String get coinFaceYin => '陰';

  @override
  String get lineOldYang => '老陽';

  @override
  String get lineYoungYang => '少陽';

  @override
  String get lineOldYin => '老陰';

  @override
  String get lineYoungYin => '少陰';

  @override
  String get resultPageTitle => '結果';

  @override
  String get resultEmptyTitle => '還沒有可展示的結果';

  @override
  String get resultEmptyMessage => '請先完成 6 次投幣，再進入結果頁。';

  @override
  String get resultEmptyAction => '返回起卦';

  @override
  String get resultDetailTitle => '詳細解讀';

  @override
  String get hexagramStructureTitle => '六爻結構';

  @override
  String get questionLabel => '你的問題：';

  @override
  String get contextSnapshotTitle => '問卦背景';

  @override
  String get timezoneLabel => '時區：';

  @override
  String get currentTimeLabel => '時間：';

  @override
  String get lunarLabel => '農曆：';

  @override
  String get locationLabel => '位置：';

  @override
  String get fallbackSummary => '眼前局勢有推進空間，但更適合在觀察中穩步行動。';

  @override
  String get fallbackDetail => '目前卦象暫無專屬解讀，建議把注意力放回現實處境：先釐清目標，再用穩定節奏推進下一步。';

  @override
  String get shareResultButton => '分享結果';

  @override
  String get shareTitle => '卦境 · 本次占卜結果';

  @override
  String get shareQuestionEmpty => '未填寫具體問題';

  @override
  String shareSummaryLabel(Object value) {
    return '一句話：$value';
  }

  @override
  String shareDetailLabel(Object value) {
    return '補充：$value';
  }

  @override
  String primaryHexagramLabel(Object value) {
    return '主卦：$value';
  }

  @override
  String changedHexagramLabel(Object value) {
    return '變卦：$value';
  }

  @override
  String generatedAtLabel(Object value) {
    return '起卦時間：$value';
  }

  @override
  String hexagramLineOrdinal(int value) {
    return '第$value爻';
  }

  @override
  String get historyTitle => '占卜歷史';

  @override
  String get historyEntryDescription => '查看本地保存的起卦記錄，並進入對應結果頁回看。';

  @override
  String get historyEmptyState => '還沒有歷史記錄，完成一次占卜後會自動保存到這裡。';

  @override
  String get historyLoadError => '歷史記錄讀取失敗，請稍後重試。';

  @override
  String get historyResultTitle => '歷史結果';

  @override
  String get historyResultMissing => '沒有找到對應的歷史記錄。';

  @override
  String get historySummaryChip => '歷史回看';

  @override
  String get meNicknamePlaceholder => '未登入用戶';

  @override
  String get meSubtitlePlaceholder => '以平穩節奏記錄每一次問卦。';

  @override
  String get themeModeTitle => '主題模式';

  @override
  String get themeModeSystem => '跟隨系統';

  @override
  String get themeModeLight => '淺色';

  @override
  String get themeModeDark => '深色';

  @override
  String get privacyPolicyTitle => '隱私政策';

  @override
  String get userAgreementTitle => '用戶協議';

  @override
  String get privacyPolicyPlaceholder => '隱私政策內容將在後續版本補充。';

  @override
  String get userAgreementPlaceholder => '用戶協議內容將在後續版本補充。';

  @override
  String get versionLabel => '版本號';

  @override
  String get versionUnavailable => '暫時無法讀取版本資訊';
}
