// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get about => '关于';

  @override
  String get adNotAvailable => '视频不可用。请稍后重试或升级到专业版。';

  @override
  String get addedToFavorites => '已添加到收藏夹';

  @override
  String get advanced_mode => '高级模式';

  @override
  String get all => '全部';

  @override
  String get appName => '真值表';

  @override
  String get appearance => '外观';

  @override
  String get ascending => '升序';

  @override
  String get becomePro => '成为专业版用户！';

  @override
  String get bestStreak => '最佳连胜';

  @override
  String get buyPro => '购买';

  @override
  String get calculationHistory => '计算历史';

  @override
  String get cancel => '取消';

  @override
  String get checkEquivalence => '检查等价性';

  @override
  String get chooseDifficulty => '选择难度';

  @override
  String get clear_all => '清除全部';

  @override
  String get close => '关闭';

  @override
  String get cnfDescription => '最大项的合取：结果为0的每一行对应一个析取项。';

  @override
  String get cnfTautology => '无CNF — 表达式是重言式（恒真）。';

  @override
  String get cnfTitle => '合取范式 (CNF)';

  @override
  String get comparisonTable => '比较表';

  @override
  String get confirmReset => '确认重置';

  @override
  String get confirmResetDesc => '您确定要将所有设置恢复为默认值吗？';

  @override
  String get contingency => '偶然式 ⚠️';

  @override
  String get contingency_description =>
      '偶然式是指既不是重言式也不是矛盾式的命题或公式。换句话说，它是一个可以为真或为假的表达式，取决于情况或其组成部分的真值。';

  @override
  String get contradiction => '矛盾式 ❌';

  @override
  String get contradiction_description =>
      '矛盾式是一个无论其组成部分的真值如何都始终为假的命题或逻辑公式。换句话说，它是一个在任何解释或给其变量赋真值的情况下都不成立的表达式。';

  @override
  String get correctAnswer => '正确！🎉';

  @override
  String get correctAnswers => '正确';

  @override
  String get darkMode => '深色模式';

  @override
  String get descending => '降序';

  @override
  String get dnfContradiction => '无DNF — 表达式是矛盾式（恒假）。';

  @override
  String get dnfDescription => '最小项的析取：结果为1的每一行对应一个合取项。';

  @override
  String get dnfTitle => '析取范式 (DNF)';

  @override
  String get easy => '简单';

  @override
  String get easyDesc => '1-2个变量的简单表达式';

  @override
  String get emptyExpression => '请输入逻辑表达式';

  @override
  String get equivalenceChecker => '等价检查器';

  @override
  String get equivalenceError => '求值错误';

  @override
  String get equivalentDescription => '两个表达式对所有可能的输入组合产生相同的真值。';

  @override
  String get expression => '表达式';

  @override
  String get expressionA => '表达式 A';

  @override
  String get expressionB => '表达式 B';

  @override
  String get expressionLibrary => '表达式库';

  @override
  String get expressionsEquivalent => '等价 ✅';

  @override
  String get expressionsNotEquivalent => '不等价 ❌';

  @override
  String expressionsRemaining(int count) {
    return '还剩 $count 个表达式';
  }

  @override
  String get favorites => '收藏夹';

  @override
  String get fileOptions => '文件选项';

  @override
  String get fullFeatureAccess => '完全访问所有功能';

  @override
  String get fullLibraryAccess => '完全访问表达式库';

  @override
  String get fullTable => '完整表';

  @override
  String get getStarted => '开始吧!';

  @override
  String get hard => '困难';

  @override
  String get hardDesc => '3-4个变量的复杂表达式';

  @override
  String get history => '历史';

  @override
  String get language => '语言';

  @override
  String get later => '稍后';

  @override
  String get libraryUnlocked => '🎉 完整库已解锁！';

  @override
  String get maxterms => '最大项';

  @override
  String get medium => '中等';

  @override
  String get mediumDesc => '2-3个变量的复合表达式';

  @override
  String get mintermOrder => '最小项顺序';

  @override
  String get minterms => '最小项';

  @override
  String get moreExpressions => '更多表达式';

  @override
  String get more_info => '更多信息';

  @override
  String get next => '下一步';

  @override
  String get noAds => '无广告';

  @override
  String get noFavorites => '没有收藏';

  @override
  String get noPurchasesFound => '未找到之前的购买记录';

  @override
  String get no_history => '无历史记录';

  @override
  String get normalForms => '范式';

  @override
  String get normalFormsAdGate => '观看一段短视频以解锁此表达式的范式。';

  @override
  String get normalFormsDescription => '使用真值表将表达式转换为析取范式 (DNF) 和合取范式 (CNF)。';

  @override
  String get normalFormsProHint => '升级到Pro，无需广告即可立即查看范式。';

  @override
  String get normalFormsTitle => '范式';

  @override
  String normalFormsTooManyVars(Object max) {
    return '变量过多（最多 $max 个）';
  }

  @override
  String get normalFormsTooManyVarsDesc => '范式转换限制为不超过5个变量的表达式，以保持输出可读性。';

  @override
  String notEquivalentDescription(Object differing, Object pct, Object total) {
    return '在 $total 行中有 $differing 行不同（$pct% 匹配）。';
  }

  @override
  String get numberOfPropositions => '命题数量';

  @override
  String get numberOfRows => '行数';

  @override
  String rowCountTitle(int rows) {
    return '为什么有 $rows 行？';
  }

  @override
  String rowCountExplanation(int vars) {
    return '每个命题有 2 个可能的取值（真或假）。有 $vars 个命题时，共有 2 的 $vars 次方种组合：每行对应一种。';
  }

  @override
  String get ok => '确定';

  @override
  String get onboardingDesc1 => '使用键盘输入任何包含变量和运算符的逻辑表达式';

  @override
  String get onboardingDesc2 => '查看解题的每一步和完整的真值表';

  @override
  String get onboardingDesc3 => '生成专业的PDF并轻松分享您的结果';

  @override
  String get onboardingTitle1 => '写下你的表达式';

  @override
  String get onboardingTitle2 => '逐步解答';

  @override
  String get onboardingTitle3 => '导出和分享';

  @override
  String get oneTimePurchase => '一次性购买';

  @override
  String get only_tutorials => '仅显示教程';

  @override
  String get openFile => '打开文件';

  @override
  String get pdfFilename => '真值表';

  @override
  String get playAgain => '再玩一次';

  @override
  String get practiceMode => '练习模式';

  @override
  String get preferences => '首选项';

  @override
  String get premiumOperator => '高级运算符';

  @override
  String get premiumOperatorMessage => '此高级运算符需要观看视频或升级到专业版以获得无限访问权限。';

  @override
  String get premiumOperatorsAccess => '访问所有高级运算符';

  @override
  String get premiumSupport => '高级支持';

  @override
  String get privacyPolicy => '隐私政策';

  @override
  String get proUpgradeHint => '升级到Pro版，享受无限练习、所有运算符和无广告体验！';

  @override
  String get propositions => '命题';

  @override
  String get purchaseError => '购买失败，请重试。';

  @override
  String get question => '题目';

  @override
  String get quizResults => '测验结果';

  @override
  String get quizzesPlayed => '已完成';

  @override
  String get rateTheApp => '评价应用';

  @override
  String get ratingDialogMessage => '您的意见对我们非常重要！如果您喜欢真值表，希望您能给我们留下5星评价 ⭐';

  @override
  String get ratingDialogTitle => '喜欢这个应用吗？';

  @override
  String get ratingLater => '稍后';

  @override
  String get ratingNoThanks => '不用了，谢谢';

  @override
  String get ratingRateNow => '立即评价！';

  @override
  String get remainingExpressions => '剩余';

  @override
  String get removedFromFavorites => '已从收藏夹移除';

  @override
  String get resetDefaults => '恢复默认设置';

  @override
  String get restorePurchases => '恢复购买';

  @override
  String get result => '结果';

  @override
  String get searchHistory => '搜索历史...';

  @override
  String get seeResults => '查看结果';

  @override
  String get settings => '设置';

  @override
  String get settingsTitle => '设置';

  @override
  String get settings_mode => '模式';

  @override
  String get shareFile => '分享文件';

  @override
  String get shareFileMessage => '我正在向您分享此文件。';

  @override
  String get simple_mode => '简单模式';

  @override
  String get skip => '跳过';

  @override
  String get socialProof => '受到数千名学生的信赖';

  @override
  String get steps => '解决步骤';

  @override
  String get supportDeveloper => '支持开发者';

  @override
  String get swapExpressions => '交换表达式';

  @override
  String get t_f => '真/假';

  @override
  String get tautology => '重言式 ✅';

  @override
  String get tautology_description =>
      '重言式是一个无论其组成部分的真值如何都始终为真的命题或逻辑公式。换句话说，它是一个在任何解释或给其变量赋真值的情况下都成立的表达式。';

  @override
  String get truthValues => '真值';

  @override
  String get tutorials => '教程';

  @override
  String get type => '类型';

  @override
  String get unlimitedPremiumOps => '无限高级运算符';

  @override
  String get unlockFullLibrary => '解锁完整库！';

  @override
  String get unlockLibraryTitle => '🎯 解锁完整库！';

  @override
  String get upgradePro => '升级到专业版';

  @override
  String get validationMissingOperand => '缺少操作数';

  @override
  String get validationMissingOperator => '变量之间缺少运算符';

  @override
  String get validationTrailingOp => '表达式不完整';

  @override
  String get validationUnmatched => '括号未关闭';

  @override
  String get validationValid => '可以求值';

  @override
  String get videoFABLabel => '观看视频';

  @override
  String get videoFABTooltip => '视频解释';

  @override
  String get videoScreenDescription => '此视频逐步解释了此逻辑表达式的解法。';

  @override
  String get videoScreenTitle => '视频解释';

  @override
  String get watchVideoFree => '观看视频（免费）';

  @override
  String get whatTypeIsThis => '这个表达式是什么类型？';

  @override
  String get wrongAnswer => '不正确。继续尝试！';

  @override
  String get yourStats => '你的统计';

  @override
  String get youtubeChannel => 'YouTube 频道';

  @override
  String get shareExpression => '分享表达式';

  @override
  String get instagramFollow => '关注开发者';

  @override
  String get argumentValidator => '论证验证器';

  @override
  String get premise => '前提';

  @override
  String get addPremise => '添加前提';

  @override
  String get removePremise => '删除';

  @override
  String get conclusionLabel => '结论';

  @override
  String get validateArgument => '验证论证';

  @override
  String get validArgument => '有效论证 ✅';

  @override
  String get invalidArgument => '无效论证 ❌';

  @override
  String get validArgumentDesc => '在所有前提为真的组合中，结论也为真。论证在逻辑上是有效的。';

  @override
  String get invalidArgumentDesc => '至少存在一种组合，其中所有前提为真，但结论为假。';

  @override
  String get counterexamples => '反例';

  @override
  String get argumentHint => '输入逻辑表达式';

  @override
  String get karnaughTab => '卡诺图';

  @override
  String get karnaughTitle => '卡诺图';

  @override
  String get karnaughDescription => '将相邻单元格按 2 的幂分组，以获得函数的最简布尔表达式。';

  @override
  String get karnaughUnsupportedVars => '适用于 2 至 5 个变量';

  @override
  String get karnaughUnsupportedVarsDesc => '卡诺图适用于含 2 至 5 个变量的表达式（不含常量）。';

  @override
  String get karnaughAdGate => '观看一段短视频即可解锁此表达式的卡诺图。';

  @override
  String get karnaughSopDescription => 'SOP：对 1 分组（积之和）';

  @override
  String get karnaughPosDescription => 'POS：对 0 分组（和之积）';

  @override
  String get karnaughMinimizedExpression => '最简表达式';

  @override
  String get karnaughGroupsTitle => '分组';

  @override
  String karnaughGroupCells(int count) {
    return '$count 个单元格';
  }

  @override
  String get karnaughConstant => '该函数为常量：无需分组。';

  @override
  String get simplificationTab => '化简';

  @override
  String get simplificationTitle => '逐步化简';

  @override
  String get simplificationDescription => '应用命题代数定律将表达式化简为更简单的形式。交换律和结合律会隐式应用。';

  @override
  String get simplificationAdGate => '观看一段短视频即可解锁此表达式的逐步化简。';

  @override
  String get simplificationOriginal => '原始表达式';

  @override
  String get simplificationResult => '结果';

  @override
  String get simplificationAlreadySimple => '该表达式已是最简形式。';

  @override
  String simplificationStepCount(int count) {
    return '$count 步';
  }

  @override
  String get lawConditional => '蕴含定义';

  @override
  String get lawBiconditional => '双条件定义';

  @override
  String get lawConverse => '逆蕴含';

  @override
  String get lawXorDefinition => '异或定义';

  @override
  String get lawNandDefinition => '与非定义';

  @override
  String get lawNorDefinition => '或非定义';

  @override
  String get lawNegatedConditional => '蕴含的否定';

  @override
  String get lawNegatedConverse => '逆蕴含的否定';

  @override
  String get lawNegatedBiconditional => '双条件的否定';

  @override
  String get lawTautologyOperator => '永真算子';

  @override
  String get lawContradictionOperator => '矛盾算子';

  @override
  String get lawDoubleNegation => '双重否定';

  @override
  String get lawDeMorgan => '德摩根定律';

  @override
  String get lawNegationOfConstant => '常量取反';

  @override
  String get lawIdempotence => '幂等律';

  @override
  String get lawIdentity => '同一律';

  @override
  String get lawDomination => '支配律';

  @override
  String get lawComplement => '互补律';

  @override
  String get lawAbsorption => '吸收律';

  @override
  String get lawFactorization => '分配律（提取公因子）';

  @override
  String get instagramPromoTitle => '在 Instagram 上关注我！';

  @override
  String get instagramPromoButton => '在 Instagram 上关注';

  @override
  String get instagramPromoLater => '也许以后';

  @override
  String get a11yBackspace => '删除';

  @override
  String get a11yToggleCase => '切换大小写';

  @override
  String get a11yEvaluate => '计算';

  @override
  String a11yKarnaughMap(int count) {
    return '包含 $count 个分组的卡诺图';
  }

  @override
  String a11yKarnaughGroup(int number, String term, int count) {
    return '分组 $number：$term，$count 个单元格';
  }

  @override
  String get example => '示例';

  @override
  String get hapticFeedback => '触觉反馈';

  @override
  String get classifyMode => '分类';

  @override
  String get fillTableMode => '填写表格';

  @override
  String get practiceType => '练习类型';

  @override
  String get fillTableInstruction => '点击每行最后一列的真值。';

  @override
  String get verifyAnswers => '检查答案';

  @override
  String get tablesCompleted => '表格';

  @override
  String get accuracy => '准确率';

  @override
  String cellsCorrectOfTotal(int correct, int total) {
    return '$correct/$total 个单元格正确';
  }

  @override
  String get proKarnaughBenefit => '卡诺图，无广告';

  @override
  String get proSimplificationBenefit => '逐步化简，即时呈现';

  @override
  String get proNormalFormsBenefit => '范式（DNF/CNF）即时生成';

  @override
  String get tableToExpression => '从真值表到表达式';

  @override
  String get tableToExpressionInstruction => '标记函数值为 1 的行，即可得到最简表达式。';

  @override
  String get mintermListHint => '例如：0, 1, 4, 5';

  @override
  String get openInCalculator => '在计算器中打开';

  @override
  String get variableCount => '变量';

  @override
  String get numberSystems => '数制';

  @override
  String get nbConvertTab => '转换';

  @override
  String get nbOperateTab => '运算';

  @override
  String get nbBaseBinary => '二进制';

  @override
  String get nbBaseOctal => '八进制';

  @override
  String get nbBaseDecimal => '十进制';

  @override
  String get nbBaseHex => '十六进制';

  @override
  String nbNumberIn(String base) {
    return '$base数';
  }

  @override
  String get nbProcedure => '步骤';

  @override
  String nbToDecimal(String base, String radix) {
    return '$base → 十进制（$radix 的幂）';
  }

  @override
  String nbFromDecimal(String base, String radix) {
    return '十进制 → $base（除以 $radix）';
  }

  @override
  String get nbTwosComplement => '补码';

  @override
  String nbBitsCount(String count) {
    return '$count 位';
  }

  @override
  String nbTwosNegative(String value) {
    return '将 $value 的各位取反后加 1。';
  }

  @override
  String get nbTwosPositive => '正数：符号位为 0。';

  @override
  String nbTwosOutOfRange(String bits, String min, String max) {
    return '无法用 $bits 位表示（范围 $min 到 $max）。';
  }

  @override
  String get nbFirstNumber => '第一个数';

  @override
  String get nbSecondNumber => '第二个数';

  @override
  String get nbShiftPositions => '移位位数（十进制）';

  @override
  String nbRemainder(String value) {
    return '余数：$value';
  }

  @override
  String get nbBitwise => '按位';

  @override
  String nbCopyValue(String base) {
    return '复制$base';
  }

  @override
  String nbValueCopied(String base) {
    return '已复制$base';
  }

  @override
  String nbDivisionLine(
    String dividend,
    String radix,
    String quotient,
    String remainder,
  ) {
    return '$dividend ÷ $radix = $quotient   余 $remainder';
  }

  @override
  String nbRemaindersUp(String digits) {
    return '余数从下往上读：$digits';
  }

  @override
  String get nbOpAdd => '加法';

  @override
  String get nbOpSubtract => '减法';

  @override
  String get nbOpMultiply => '乘法';

  @override
  String get nbOpDivide => '整数除法';

  @override
  String nbOpBitwise(String name) {
    return '按位 $name';
  }

  @override
  String get nbOpShiftLeft => '左移';

  @override
  String get nbOpShiftRight => '右移';

  @override
  String get nbShare => '分享';

  @override
  String get nbErrorEmptyNumber => '请输入一个数。';

  @override
  String nbErrorInvalidDigit(String digit) {
    return '“$digit”不是该进制下的有效数字。';
  }

  @override
  String get nbErrorBitwiseNegative => '按位运算只能用于非负数。';

  @override
  String get nbErrorDivisionByZero => '不能除以零。';

  @override
  String get nbErrorShiftTooLarge => '移位位数过大。';

  @override
  String get circuitTab => '电路';

  @override
  String get circuitTitle => '逻辑电路';

  @override
  String get circuitCommon => '标准';

  @override
  String get circuitNandOnly => '仅与非门';

  @override
  String get circuitNorOnly => '仅或非门';

  @override
  String get circuitSimplified => '化简';

  @override
  String get circuitOriginal => '原式';

  @override
  String get circuitCommonSimplifiedDesc => '用与、或、非门实现的最简与或式。';

  @override
  String get circuitCommonOriginalDesc => '按你输入的表达式结构搭建。';

  @override
  String get circuitNandDesc => '与非–与非形式：只用一种门实现最简与或式。';

  @override
  String get circuitNorDesc => '或非–或非形式：只用一种门实现最简或与式。';

  @override
  String get circuitNandOriginalDesc => '只用与非门搭建的原表达式。';

  @override
  String get circuitNorOriginalDesc => '只用或非门搭建的原表达式。';

  @override
  String get circuitNoMinimal => '化简后的电路适用于 2 到 5 个变量。';

  @override
  String get circuitZoomHint => '双指缩放。点按输入可切换其值。';

  @override
  String get circuitGates => '门数';

  @override
  String get circuitGateInputs => '门输入数';

  @override
  String get circuitOutput => '输出';

  @override
  String get circuitSwitches => '开关';

  @override
  String get circuitAdGate => '观看一段短视频即可解锁此表达式的逻辑电路。';

  @override
  String get simTitle => '电路模拟器';

  @override
  String get simPartSwitch => '开关';

  @override
  String get simPartLed => 'LED';

  @override
  String get simPartConstant => '常量';

  @override
  String simPartGate(String name) {
    return '$name 门';
  }

  @override
  String simAddPart(String name) {
    return '添加 $name';
  }

  @override
  String get simEmpty => '从底部栏添加开关、逻辑门和一个 LED 即可开始。';

  @override
  String get simWireHint => '点按你要连接导线的输入端。';

  @override
  String get simHowTo => '使用方法';

  @override
  String get simHowToTitle => '如何使用模拟器';

  @override
  String get simHowToBody =>
      '• 从底部栏添加元件。\n• 拖动元件即可移动。\n• 先点按一个元件的输出端（右侧），再点按一个输入端（左侧）即可连接。\n• 点按已连接的输入端可断开导线。\n• 点按开关可切换其值。\n• 长按元件可更改输入数量或删除它。\n• 双指缩放，拖动背景可移动视图。\n\n电路板会自动保存。';

  @override
  String get simGotIt => '知道了';

  @override
  String get simClearBoard => '清空电路板';

  @override
  String get simClearTitle => '清空电路板？';

  @override
  String get simClearBody => '所有元件都会被移除。';

  @override
  String get simClear => '清空';

  @override
  String get simInputs => '输入';

  @override
  String get simRemoveConnections => '移除其连接';

  @override
  String get simDeletePart => '删除元件';

  @override
  String get simReplaceTitle => '替换电路板？';

  @override
  String get simReplaceBody => '模拟器中已有保存的电路。加载新电路会覆盖它。';

  @override
  String get simKeep => '保留';

  @override
  String get simReplace => '替换';

  @override
  String get simOpenInSimulator => '在模拟器中打开';

  @override
  String get ttxCycleHint => '点按输出单元格可在 0、1 和 X 之间切换。X（无关项）只在能让表达式更短时才会被分组。';

  @override
  String get ttxOutputs => '输出';

  @override
  String get ttxAddOutput => '添加输出';

  @override
  String ttxRemoveOutput(String name) {
    return '移除输出 $name';
  }

  @override
  String get ttxAllOutputs => '所有输出';

  @override
  String get shareImage => '分享图片';

  @override
  String get shareImageError => '无法分享图片。';

  @override
  String get theoryLogicGate => '逻辑门';
}
