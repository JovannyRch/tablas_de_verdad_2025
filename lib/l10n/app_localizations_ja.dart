// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get about => 'アプリについて';

  @override
  String get adNotAvailable => 'ビデオは利用できません。後でもう一度試すか、プロ版にアップグレードしてください。';

  @override
  String get addedToFavorites => 'お気に入りに追加しました';

  @override
  String get advanced_mode => '高度なモード';

  @override
  String get all => 'すべて';

  @override
  String get appName => '真理値表';

  @override
  String get appearance => '外観';

  @override
  String get ascending => '昇順';

  @override
  String get becomePro => 'プロになる！';

  @override
  String get bestStreak => 'ベスト連続';

  @override
  String get buyPro => '購入';

  @override
  String get calculationHistory => '計算履歴';

  @override
  String get cancel => 'キャンセル';

  @override
  String get checkEquivalence => '等価性を確認';

  @override
  String get chooseDifficulty => '難易度を選択';

  @override
  String get clear_all => 'すべてクリア';

  @override
  String get close => '閉じる';

  @override
  String get cnfDescription => '最大項のAND：結果が0の各行に対する1つのOR項。';

  @override
  String get cnfTautology => 'CNFなし — 式はトートロジー（常に真）です。';

  @override
  String get cnfTitle => '連言標準形 (CNF)';

  @override
  String get comparisonTable => '比較表';

  @override
  String get confirmReset => 'リセットの確認';

  @override
  String get confirmResetDesc => 'すべての設定をデフォルトに戻してもよろしいですか？';

  @override
  String get contingency => '偶発的 ⚠️';

  @override
  String get contingency_description =>
      '偶発的とは、恒真式でも矛盾式でもない命題または式を指します。言い換えれば、状況またはその構成要素の真理値に応じて、真または偽になり得る表現です。';

  @override
  String get contradiction => '矛盾 ❌';

  @override
  String get contradiction_description =>
      '矛盾とは、構成要素の真理値に関係なく常に偽である命題または論理式です。言い換えれば、変数への真理値の解釈または割り当てのいかなる場合でも成立しない表現です。';

  @override
  String get correctAnswer => '正解！🎉';

  @override
  String get correctAnswers => '正解';

  @override
  String get darkMode => 'ダークモード';

  @override
  String get descending => '降順';

  @override
  String get dnfContradiction => 'DNFなし — 式は矛盾（常に偽）です。';

  @override
  String get dnfDescription => '最小項のOR：結果が1の各行に対する1つのAND項。';

  @override
  String get dnfTitle => '選言標準形 (DNF)';

  @override
  String get easy => '簡単';

  @override
  String get easyDesc => '1-2変数の簡単な式';

  @override
  String get emptyExpression => '論理式を入力してください';

  @override
  String get equivalenceChecker => '等価性チェッカー';

  @override
  String get equivalenceError => '評価エラー';

  @override
  String get equivalentDescription => '両方の式は、すべての可能な入力の組み合わせに対して同じ真理値を生成します。';

  @override
  String get expression => '式';

  @override
  String get expressionA => '式 A';

  @override
  String get expressionB => '式 B';

  @override
  String get expressionLibrary => '式ライブラリ';

  @override
  String get expressionsEquivalent => '等価 ✅';

  @override
  String get expressionsNotEquivalent => '等価でない ❌';

  @override
  String expressionsRemaining(int count) {
    return '残り$count個の式';
  }

  @override
  String get favorites => 'お気に入り';

  @override
  String get fileOptions => 'ファイルオプション';

  @override
  String get fullFeatureAccess => 'すべての機能への完全アクセス';

  @override
  String get fullLibraryAccess => '式ライブラリへの完全アクセス';

  @override
  String get fullTable => '完全な表';

  @override
  String get getStarted => '始めよう!';

  @override
  String get hard => '難しい';

  @override
  String get hardDesc => '3-4変数の複雑な式';

  @override
  String get history => '履歴';

  @override
  String get language => '言語';

  @override
  String get later => '後で';

  @override
  String get libraryUnlocked => '🎉 完全なライブラリがアンロックされました！';

  @override
  String get maxterms => '最大項';

  @override
  String get medium => '普通';

  @override
  String get mediumDesc => '2-3変数の複合式';

  @override
  String get mintermOrder => '最小項の順序';

  @override
  String get minterms => '最小項';

  @override
  String get moreExpressions => 'さらに式';

  @override
  String get more_info => '詳細情報';

  @override
  String get next => '次へ';

  @override
  String get noAds => '広告なし';

  @override
  String get noFavorites => 'お気に入りなし';

  @override
  String get noPurchasesFound => '以前の購入が見つかりません';

  @override
  String get no_history => '履歴なし';

  @override
  String get normalForms => '標準形';

  @override
  String get normalFormsAdGate => 'この式の標準形をアンロックするには、短い動画を視聴してください。';

  @override
  String get normalFormsDescription =>
      '真理値表を使用して、式を選言標準形 (DNF) と連言標準形 (CNF) に変換します。';

  @override
  String get normalFormsProHint => 'Proにアップグレードすると、広告なしで標準形を即座に表示できます。';

  @override
  String get normalFormsTitle => '標準形';

  @override
  String normalFormsTooManyVars(Object max) {
    return '変数が多すぎます（最大 $max）';
  }

  @override
  String get normalFormsTooManyVarsDesc =>
      '標準形変換は出力を読みやすく保つため、5変数以下の式に制限されています。';

  @override
  String notEquivalentDescription(Object differing, Object pct, Object total) {
    return '$total 行中 $differing 行が異なります（$pct% 一致）。';
  }

  @override
  String get numberOfPropositions => '命題の数';

  @override
  String get numberOfRows => '行数';

  @override
  String rowCountTitle(int rows) {
    return 'なぜ $rows 行あるのですか？';
  }

  @override
  String rowCountExplanation(int vars) {
    return '各命題には2つの値（真または偽）があります。$vars 個の命題では 2 の $vars 乗通りの組み合わせがあり、各行に1つずつ対応します。';
  }

  @override
  String get ok => 'OK';

  @override
  String get onboardingDesc1 => 'キーパッドを使って変数と演算子で論理式を入力';

  @override
  String get onboardingDesc2 => '解法の各ステップと完全な真理値表を表示';

  @override
  String get onboardingDesc3 => 'プロフェッショナルなPDFを生成し、結果を簡単に共有';

  @override
  String get onboardingTitle1 => '式を入力';

  @override
  String get onboardingTitle2 => 'ステップバイステップの解法';

  @override
  String get onboardingTitle3 => 'エクスポートして共有';

  @override
  String get oneTimePurchase => '1回限りの購入';

  @override
  String get only_tutorials => 'チュートリアルのみ表示';

  @override
  String get openFile => 'ファイルを開く';

  @override
  String get pdfFilename => '真理値表';

  @override
  String get playAgain => 'もう一度プレイ';

  @override
  String get practiceMode => '練習モード';

  @override
  String get preferences => '設定';

  @override
  String get premiumOperator => 'プレミアム演算子';

  @override
  String get premiumOperatorMessage =>
      'この高度な演算子は、ビデオを視聴するか、無制限アクセスのためにプロ版にアップグレードする必要があります。';

  @override
  String get premiumOperatorsAccess => 'すべてのプレミアム演算子へのアクセス';

  @override
  String get premiumSupport => 'プレミアムサポート';

  @override
  String get privacyPolicy => 'プライバシーポリシー';

  @override
  String get proUpgradeHint => 'Proにアップグレードして、すべての演算子で無制限に練習し、広告なしで楽しもう！';

  @override
  String get propositions => '命題';

  @override
  String get purchaseError => '購入に失敗しました。もう一度お試しください。';

  @override
  String get question => '問題';

  @override
  String get quizResults => 'クイズ結果';

  @override
  String get quizzesPlayed => 'プレイ済み';

  @override
  String get rateTheApp => 'アプリを評価';

  @override
  String get ratingDialogMessage =>
      'あなたの意見は私たちにとって非常に重要です！真理値表を気に入っていただけた場合は、5つ星の評価を残していただければ幸いです ⭐';

  @override
  String get ratingDialogTitle => 'アプリを楽しんでいますか？';

  @override
  String get ratingLater => '後で';

  @override
  String get ratingNoThanks => 'いいえ、結構です';

  @override
  String get ratingRateNow => '今すぐ評価！';

  @override
  String get remainingExpressions => '残り';

  @override
  String get removedFromFavorites => 'お気に入りから削除しました';

  @override
  String get resetDefaults => 'デフォルトにリセット';

  @override
  String get restorePurchases => '購入を復元';

  @override
  String get result => '結果';

  @override
  String get searchHistory => '履歴を検索...';

  @override
  String get seeResults => '結果を見る';

  @override
  String get settings => '設定';

  @override
  String get settingsTitle => '設定';

  @override
  String get settings_mode => 'モード';

  @override
  String get shareFile => 'ファイルを共有';

  @override
  String get shareFileMessage => 'このファイルを共有します。';

  @override
  String get simple_mode => 'シンプルモード';

  @override
  String get skip => 'スキップ';

  @override
  String get socialProof => '何千人もの学生に信頼されています';

  @override
  String get steps => '解決の手順';

  @override
  String get supportDeveloper => '開発者をサポート';

  @override
  String get swapExpressions => '式を入れ替え';

  @override
  String get t_f => '真/偽';

  @override
  String get tautology => '恒真式 ✅';

  @override
  String get tautology_description =>
      '恒真式とは、構成要素の真理値に関係なく常に真である命題または論理式です。言い換えれば、変数への真理値の解釈または割り当てのいかなる場合でも成立する表現です。';

  @override
  String get truthValues => '真理値';

  @override
  String get tutorials => 'チュートリアル';

  @override
  String get type => 'タイプ';

  @override
  String get unlimitedPremiumOps => '無制限のプレミアム演算子';

  @override
  String get unlockFullLibrary => '完全なライブラリをアンロック！';

  @override
  String get unlockLibraryTitle => '🎯 完全なライブラリをアンロック！';

  @override
  String get upgradePro => 'プロ版にアップグレード';

  @override
  String get validationMissingOperand => 'オペランドがありません';

  @override
  String get validationMissingOperator => '変数間の演算子がありません';

  @override
  String get validationTrailingOp => '式が不完全です';

  @override
  String get validationUnmatched => '括弧が閉じていません';

  @override
  String get validationValid => '評価準備完了';

  @override
  String get videoFABLabel => 'ビデオを見る';

  @override
  String get videoFABTooltip => 'ビデオ説明';

  @override
  String get videoScreenDescription => 'このビデオは、この論理式の段階的な解法を説明します。';

  @override
  String get videoScreenTitle => 'ビデオ説明';

  @override
  String get watchVideoFree => 'ビデオを見る（無料）';

  @override
  String get whatTypeIsThis => 'この式のタイプは？';

  @override
  String get wrongAnswer => '不正解。頑張って！';

  @override
  String get yourStats => 'あなたの統計';

  @override
  String get youtubeChannel => 'YouTubeチャンネル';

  @override
  String get shareExpression => '式を共有';

  @override
  String get instagramFollow => '開発者をフォロー';

  @override
  String get argumentValidator => '論証バリデーター';

  @override
  String get premise => '前提';

  @override
  String get addPremise => '前提を追加';

  @override
  String get removePremise => '削除';

  @override
  String get conclusionLabel => '結論';

  @override
  String get validateArgument => '論証を検証';

  @override
  String get validArgument => '有効な論証 ✅';

  @override
  String get invalidArgument => '無効な論証 ❌';

  @override
  String get validArgumentDesc => '前提が真であるすべての組み合わせで、結論も真です。論証は論理的に有効です。';

  @override
  String get invalidArgumentDesc =>
      'すべての前提が真であるにもかかわらず、結論が偽である組み合わせが少なくとも1つ存在します。';

  @override
  String get counterexamples => '反例';

  @override
  String get argumentHint => '論理式を入力してください';

  @override
  String get karnaughTab => 'カルノー図';

  @override
  String get karnaughTitle => 'カルノー図';

  @override
  String get karnaughDescription => '隣接するセルを2のべき乗でグループ化し、関数の最簡ブール式を求めます。';

  @override
  String get karnaughUnsupportedVars => '2〜5変数で利用可能';

  @override
  String get karnaughUnsupportedVarsDesc => 'カルノー図は2〜5変数の式（定数なし）で表示されます。';

  @override
  String get karnaughAdGate => '短い動画を見ると、この式のカルノー図のロックを解除できます。';

  @override
  String get karnaughSopDescription => 'SOP：1をグループ化（積和形）';

  @override
  String get karnaughPosDescription => 'POS：0をグループ化（和積形）';

  @override
  String get karnaughMinimizedExpression => '最簡式';

  @override
  String get karnaughGroupsTitle => 'グループ';

  @override
  String karnaughGroupCells(int count) {
    return '$count セル';
  }

  @override
  String get karnaughConstant => 'この関数は定数です。作成するグループはありません。';

  @override
  String get simplificationTab => '簡略化';

  @override
  String get simplificationTitle => 'ステップごとの簡略化';

  @override
  String get simplificationDescription =>
      '命題代数の法則を適用して式をより簡単な形に簡略化します。交換法則と結合法則は暗黙的に適用されます。';

  @override
  String get simplificationAdGate => '短い動画を見ると、この式のステップごとの簡略化のロックを解除できます。';

  @override
  String get simplificationOriginal => '元の式';

  @override
  String get simplificationResult => '結果';

  @override
  String get simplificationAlreadySimple => '式はすでに最も簡単な形です。';

  @override
  String simplificationStepCount(int count) {
    return '$count ステップ';
  }

  @override
  String get lawConditional => '含意の定義';

  @override
  String get lawBiconditional => '双条件の定義';

  @override
  String get lawConverse => '逆含意';

  @override
  String get lawXorDefinition => 'XORの定義';

  @override
  String get lawNandDefinition => 'NANDの定義';

  @override
  String get lawNorDefinition => 'NORの定義';

  @override
  String get lawNegatedConditional => '含意の否定';

  @override
  String get lawNegatedConverse => '逆含意の否定';

  @override
  String get lawNegatedBiconditional => '双条件の否定';

  @override
  String get lawTautologyOperator => 'トートロジー演算子';

  @override
  String get lawContradictionOperator => '矛盾演算子';

  @override
  String get lawDoubleNegation => '二重否定';

  @override
  String get lawDeMorgan => 'ド・モルガンの法則';

  @override
  String get lawNegationOfConstant => '定数の否定';

  @override
  String get lawIdempotence => 'べき等律';

  @override
  String get lawIdentity => '同一律';

  @override
  String get lawDomination => '支配律';

  @override
  String get lawComplement => '補元律';

  @override
  String get lawAbsorption => '吸収律';

  @override
  String get lawFactorization => '分配律（因数分解）';

  @override
  String get instagramPromoTitle => 'Instagramでフォローしてください！';

  @override
  String get instagramPromoButton => 'Instagramでフォロー';

  @override
  String get instagramPromoLater => '後で';

  @override
  String get a11yBackspace => '削除';

  @override
  String get a11yToggleCase => '大文字小文字切替';

  @override
  String get a11yEvaluate => '計算';

  @override
  String a11yKarnaughMap(int count) {
    return '$count個のグループを持つカルノー図';
  }

  @override
  String a11yKarnaughGroup(int number, String term, int count) {
    return 'グループ$number：$term、$countセル';
  }

  @override
  String get example => '例';

  @override
  String get hapticFeedback => '触覚フィードバック';

  @override
  String get classifyMode => '分類';

  @override
  String get fillTableMode => '表を完成';

  @override
  String get practiceType => '練習タイプ';

  @override
  String get fillTableInstruction => '各行の最終列の真理値をタップしてください。';

  @override
  String get verifyAnswers => '答え合わせ';

  @override
  String get tablesCompleted => '表';

  @override
  String get accuracy => '正確度';

  @override
  String cellsCorrectOfTotal(int correct, int total) {
    return '$correct/$total セル正解';
  }

  @override
  String get proKarnaughBenefit => '広告なしのカルノー図';

  @override
  String get proSimplificationBenefit => 'ステップごとの簡略化を即座に';

  @override
  String get proNormalFormsBenefit => '標準形（DNF/CNF）を即座に';

  @override
  String get tableToExpression => '真理値表から論理式へ';

  @override
  String get tableToExpressionInstruction => '関数が 1 になる行を選ぶと、最簡形の論理式が得られます。';

  @override
  String get mintermListHint => '例: 0, 1, 4, 5';

  @override
  String get openInCalculator => '計算機で開く';

  @override
  String get variableCount => '変数';

  @override
  String get numberSystems => '数体系';

  @override
  String get nbConvertTab => '変換';

  @override
  String get nbOperateTab => '演算';

  @override
  String get nbBaseBinary => '2進数';

  @override
  String get nbBaseOctal => '8進数';

  @override
  String get nbBaseDecimal => '10進数';

  @override
  String get nbBaseHex => '16進数';

  @override
  String nbNumberIn(String base) {
    return '$baseの数';
  }

  @override
  String get nbProcedure => '手順';

  @override
  String nbToDecimal(String base, String radix) {
    return '$base → 10進数（$radix のべき）';
  }

  @override
  String nbFromDecimal(String base, String radix) {
    return '10進数 → $base（$radix で割る）';
  }

  @override
  String get nbTwosComplement => '2の補数';

  @override
  String nbBitsCount(String count) {
    return '$count ビット';
  }

  @override
  String nbTwosNegative(String value) {
    return '$value のビットを反転して 1 を足します。';
  }

  @override
  String get nbTwosPositive => '正の数：符号ビットは 0 です。';

  @override
  String nbTwosOutOfRange(String bits, String min, String max) {
    return '$bits ビットに収まりません（範囲 $min 〜 $max）。';
  }

  @override
  String get nbFirstNumber => '1つ目の数';

  @override
  String get nbSecondNumber => '2つ目の数';

  @override
  String get nbShiftPositions => 'シフト量（10進数）';

  @override
  String nbRemainder(String value) {
    return '余り: $value';
  }

  @override
  String get nbBitwise => 'ビットごと';

  @override
  String nbCopyValue(String base) {
    return '$baseをコピー';
  }

  @override
  String nbValueCopied(String base) {
    return '$baseをコピーしました';
  }

  @override
  String nbDivisionLine(
    String dividend,
    String radix,
    String quotient,
    String remainder,
  ) {
    return '$dividend ÷ $radix = $quotient   余り $remainder';
  }

  @override
  String nbRemaindersUp(String digits) {
    return '余りを下から上へ読む: $digits';
  }

  @override
  String get nbOpAdd => '加算';

  @override
  String get nbOpSubtract => '減算';

  @override
  String get nbOpMultiply => '乗算';

  @override
  String get nbOpDivide => '整数除算';

  @override
  String nbOpBitwise(String name) {
    return 'ビットごとの $name';
  }

  @override
  String get nbOpShiftLeft => '左シフト';

  @override
  String get nbOpShiftRight => '右シフト';

  @override
  String get nbShare => '共有';

  @override
  String get nbErrorEmptyNumber => '数を入力してください。';

  @override
  String nbErrorInvalidDigit(String digit) {
    return '「$digit」はこの基数では使えない数字です。';
  }

  @override
  String get nbErrorBitwiseNegative => 'ビット演算は 0 以上の数で行います。';

  @override
  String get nbErrorDivisionByZero => '0 で割ることはできません。';

  @override
  String get nbErrorShiftTooLarge => 'シフト量が大きすぎます。';

  @override
  String get circuitTab => '回路';

  @override
  String get circuitTitle => '論理回路';

  @override
  String get circuitCommon => '標準';

  @override
  String get circuitNandOnly => 'NAND のみ';

  @override
  String get circuitNorOnly => 'NOR のみ';

  @override
  String get circuitSimplified => '簡略化';

  @override
  String get circuitOriginal => '元の式';

  @override
  String get circuitCommonSimplifiedDesc => 'AND・OR・NOT による最小積和形。';

  @override
  String get circuitCommonOriginalDesc => '入力した式の構造どおりの回路です。';

  @override
  String get circuitNandDesc => 'NAND–NAND 形：最小積和形を 1 種類のゲートだけで作ります。';

  @override
  String get circuitNorDesc => 'NOR–NOR 形：最小和積形を 1 種類のゲートだけで作ります。';

  @override
  String get circuitNandOriginalDesc => '元の式を NAND ゲートだけで組み立てた回路です。';

  @override
  String get circuitNorOriginalDesc => '元の式を NOR ゲートだけで組み立てた回路です。';

  @override
  String get circuitNoMinimal => '簡略化した回路は変数が 2〜5 個のときに使えます。';

  @override
  String get circuitZoomHint => 'ピンチで拡大・縮小。入力をタップすると値が切り替わります。';

  @override
  String get circuitGates => 'ゲート数';

  @override
  String get circuitGateInputs => 'ゲート入力数';

  @override
  String get circuitOutput => '出力';

  @override
  String get circuitSwitches => 'スイッチ';

  @override
  String get circuitAdGate => '短い動画を見ると、この式の論理回路のロックが解除されます。';

  @override
  String get simTitle => '回路シミュレーター';

  @override
  String get simPartSwitch => 'スイッチ';

  @override
  String get simPartLed => 'LED';

  @override
  String get simPartConstant => '定数';

  @override
  String simPartGate(String name) {
    return '$name ゲート';
  }

  @override
  String simAddPart(String name) {
    return '$name を追加';
  }

  @override
  String get simEmpty => '下のバーからスイッチ、ゲート、LED を追加して始めましょう。';

  @override
  String get simWireHint => 'ケーブルをつなぎたい入力をタップしてください。';

  @override
  String get simHowTo => '使い方';

  @override
  String get simHowToTitle => 'シミュレーターの使い方';

  @override
  String get simHowToBody =>
      '• 下のバーから部品を追加します。\n• 部品をドラッグして移動します。\n• 部品の出力（右）をタップしてから入力（左）をタップすると接続されます。\n• 接続済みの入力をタップするとケーブルが外れます。\n• スイッチをタップすると値が切り替わります。\n• 部品を長押しすると入力数の変更や削除ができます。\n• ピンチで拡大・縮小、背景をドラッグして移動します。\n\nボードは自動で保存されます。';

  @override
  String get simGotIt => 'わかりました';

  @override
  String get simClearBoard => 'ボードを空にする';

  @override
  String get simClearTitle => 'ボードを空にしますか？';

  @override
  String get simClearBody => 'すべての部品が削除されます。';

  @override
  String get simClear => '空にする';

  @override
  String get simInputs => '入力';

  @override
  String get simRemoveConnections => '接続を外す';

  @override
  String get simDeletePart => '部品を削除';

  @override
  String get simReplaceTitle => 'ボードを置き換えますか？';

  @override
  String get simReplaceBody => 'シミュレーターには保存済みの回路があります。新しい回路を読み込むと失われます。';

  @override
  String get simKeep => '残す';

  @override
  String get simReplace => '置き換える';

  @override
  String get simOpenInSimulator => 'シミュレーターで開く';

  @override
  String get ttxCycleHint =>
      '出力セルをタップすると 0、1、X が切り替わります。X（ドントケア）は式が短くなる場合だけグループに含まれます。';

  @override
  String get ttxOutputs => '出力';

  @override
  String get ttxAddOutput => '出力を追加';

  @override
  String ttxRemoveOutput(String name) {
    return '出力 $name を削除';
  }

  @override
  String get ttxAllOutputs => 'すべての出力';

  @override
  String get shareImage => '画像を共有';

  @override
  String get shareImageError => '画像を共有できませんでした。';

  @override
  String get theoryLogicGate => '論理ゲート';
}
