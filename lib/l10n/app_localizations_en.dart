// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get about => 'About';

  @override
  String get adNotAvailable =>
      'Video not available. Try later or upgrade to Pro.';

  @override
  String get addedToFavorites => 'Added to favorites';

  @override
  String get advanced_mode => 'Advanced mode';

  @override
  String get all => 'All';

  @override
  String get appName => 'Truth Tables';

  @override
  String get appearance => 'Appearance';

  @override
  String get ascending => 'Ascending';

  @override
  String get becomePro => 'Become Pro!';

  @override
  String get bestStreak => 'Best streak';

  @override
  String get buyPro => 'Buy';

  @override
  String get calculationHistory => 'Calculation History';

  @override
  String get cancel => 'Cancel';

  @override
  String get checkEquivalence => 'Check Equivalence';

  @override
  String get chooseDifficulty => 'Choose difficulty';

  @override
  String get clear_all => 'Clear all';

  @override
  String get close => 'Close';

  @override
  String get cnfDescription =>
      'AND of maxterms: one OR-term for each row where the result is 0.';

  @override
  String get cnfTautology =>
      'No CNF exists — the expression is a tautology (always true).';

  @override
  String get cnfTitle => 'Conjunctive Normal Form (CNF)';

  @override
  String get comparisonTable => 'Comparison Table';

  @override
  String get confirmReset => 'Confirm Reset';

  @override
  String get confirmResetDesc =>
      'Are you sure you want to reset all settings to their defaults?';

  @override
  String get contingency => 'Contingency ⚠️';

  @override
  String get contingency_description =>
      'A contingency refers to a proposition or formula that is neither a tautology nor a contradiction. In other words, it is an expression that can be true or false, depending on the circumstances or the truth values of its components.';

  @override
  String get contradiction => 'Contradiction ❌';

  @override
  String get contradiction_description =>
      'A contradiction is a proposition or logical formula that is always false, regardless of the truth values of its components. In other words, it is an expression that does not hold under any interpretation or assignment of truth values to its variables.';

  @override
  String get correctAnswer => 'Correct! 🎉';

  @override
  String get correctAnswers => 'Correct';

  @override
  String get darkMode => 'Dark mode';

  @override
  String get descending => 'Descending';

  @override
  String get dnfContradiction =>
      'No DNF exists — the expression is a contradiction (always false).';

  @override
  String get dnfDescription =>
      'OR of minterms: one AND-term for each row where the result is 1.';

  @override
  String get dnfTitle => 'Disjunctive Normal Form (DNF)';

  @override
  String get easy => 'Easy';

  @override
  String get easyDesc => 'Simple expressions with 1-2 variables';

  @override
  String get emptyExpression => 'Please enter a logical expression';

  @override
  String get equivalenceChecker => 'Equivalence Checker';

  @override
  String get equivalenceError => 'Evaluation Error';

  @override
  String get equivalentDescription =>
      'Both expressions produce the same truth values for all possible input combinations.';

  @override
  String get expression => 'Expression';

  @override
  String get expressionA => 'Expression A';

  @override
  String get expressionB => 'Expression B';

  @override
  String get expressionLibrary => 'Expression Library';

  @override
  String get expressionsEquivalent => 'Equivalent ✅';

  @override
  String get expressionsNotEquivalent => 'Not Equivalent ❌';

  @override
  String expressionsRemaining(int count) {
    return '$count more expressions remaining';
  }

  @override
  String get favorites => 'Favorites';

  @override
  String get fileOptions => 'File Options';

  @override
  String get fullFeatureAccess => 'Full access to all features';

  @override
  String get fullLibraryAccess => 'Full access to expression library';

  @override
  String get fullTable => 'Full table';

  @override
  String get getStarted => 'Get started!';

  @override
  String get hard => 'Hard';

  @override
  String get hardDesc => 'Complex expressions with 3-4 variables';

  @override
  String get history => 'History';

  @override
  String get language => 'Language';

  @override
  String get later => 'Later';

  @override
  String get libraryUnlocked => '🎉 Complete library unlocked!';

  @override
  String get maxterms => 'maxterms';

  @override
  String get medium => 'Medium';

  @override
  String get mediumDesc => 'Compound expressions with 2-3 variables';

  @override
  String get mintermOrder => 'Order of minterms';

  @override
  String get minterms => 'minterms';

  @override
  String get moreExpressions => 'more expressions';

  @override
  String get more_info => 'More information';

  @override
  String get next => 'Next';

  @override
  String get noAds => 'No ads';

  @override
  String get noFavorites => 'No favorites yet';

  @override
  String get noPurchasesFound => 'No previous purchases found';

  @override
  String get no_history => 'No history';

  @override
  String get normalForms => 'Normal Forms';

  @override
  String get normalFormsAdGate =>
      'Watch a short video to unlock the Normal Forms for this expression.';

  @override
  String get normalFormsDescription =>
      'Convert the expression into its Disjunctive Normal Form (DNF) and Conjunctive Normal Form (CNF) using the truth table.';

  @override
  String get normalFormsProHint =>
      'Upgrade to Pro to see Normal Forms instantly without ads.';

  @override
  String get normalFormsTitle => 'Normal Forms';

  @override
  String normalFormsTooManyVars(Object max) {
    return 'Too many variables (max $max)';
  }

  @override
  String get normalFormsTooManyVarsDesc =>
      'Normal form conversion is limited to expressions with up to 5 variables to keep the output readable.';

  @override
  String notEquivalentDescription(Object differing, Object pct, Object total) {
    return 'They differ in $differing of $total rows ($pct% match).';
  }

  @override
  String get numberOfPropositions => 'Number of propositions';

  @override
  String get numberOfRows => 'Number of rows';

  @override
  String rowCountTitle(int rows) {
    return 'Why are there $rows rows?';
  }

  @override
  String rowCountExplanation(int vars) {
    return 'Each proposition has 2 possible values (T or F). With $vars propositions there are 2 to the power of $vars combinations: one for each row.';
  }

  @override
  String get ok => 'OK';

  @override
  String get onboardingDesc1 =>
      'Use the keypad to enter any logical expression with variables and operators';

  @override
  String get onboardingDesc2 =>
      'See each step of the resolution and the complete truth table';

  @override
  String get onboardingDesc3 =>
      'Generate professional PDFs and share your results easily';

  @override
  String get onboardingTitle1 => 'Write your expression';

  @override
  String get onboardingTitle2 => 'Step-by-step solution';

  @override
  String get onboardingTitle3 => 'Export and share';

  @override
  String get oneTimePurchase => 'One-time purchase';

  @override
  String get only_tutorials => 'Show only tutorials';

  @override
  String get openFile => 'Open File';

  @override
  String get pdfFilename => 'truth_table';

  @override
  String get playAgain => 'Play again';

  @override
  String get practiceMode => 'Practice Mode';

  @override
  String get preferences => 'Preferences';

  @override
  String get premiumOperator => 'Premium Operator';

  @override
  String get premiumOperatorMessage =>
      'This advanced operator requires watching a video or upgrading to Pro for unlimited access.';

  @override
  String get premiumOperatorsAccess => 'Access to all premium operators';

  @override
  String get premiumSupport => 'Premium Support';

  @override
  String get privacyPolicy => 'Privacy Policy';

  @override
  String get proUpgradeHint =>
      'Upgrade to Pro for unlimited practice with all operators and no ads!';

  @override
  String get propositions => 'Propositions';

  @override
  String get purchaseError => 'Purchase failed. Please try again.';

  @override
  String get question => 'Question';

  @override
  String get quizResults => 'Quiz Results';

  @override
  String get quizzesPlayed => 'Played';

  @override
  String get rateTheApp => 'Rate the app';

  @override
  String get ratingDialogMessage =>
      'Your opinion is very important to us! If you enjoyed Truth Tables, we would love for you to leave us a 5-star rating ⭐';

  @override
  String get ratingDialogTitle => 'Enjoying the app?';

  @override
  String get ratingLater => 'Later';

  @override
  String get ratingNoThanks => 'No, thanks';

  @override
  String get ratingRateNow => 'Rate now!';

  @override
  String get remainingExpressions => 'Remaining';

  @override
  String get removedFromFavorites => 'Removed from favorites';

  @override
  String get resetDefaults => 'Reset to Defaults';

  @override
  String get restorePurchases => 'Restore Purchases';

  @override
  String get result => 'Result';

  @override
  String get searchHistory => 'Search history...';

  @override
  String get seeResults => 'See results';

  @override
  String get settings => 'Settings';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settings_mode => 'Mode';

  @override
  String get shareFile => 'Share File';

  @override
  String get shareFileMessage => 'I\'m sharing this file with you.';

  @override
  String get simple_mode => 'Simple mode';

  @override
  String get skip => 'Skip';

  @override
  String get socialProof => 'Trusted by thousands of students';

  @override
  String get steps => 'Resolution steps';

  @override
  String get supportDeveloper => 'Support the developer';

  @override
  String get swapExpressions => 'Swap expressions';

  @override
  String get t_f => 'T/F';

  @override
  String get tautology => 'Tautology ✅';

  @override
  String get tautology_description =>
      'A tautology is a proposition or logical formula that is always true, regardless of the truth values of its components. In other words, it is an expression that holds under any interpretation or assignment of truth values to its variables.';

  @override
  String get truthValues => 'Truth values';

  @override
  String get tutorials => 'Tutorials';

  @override
  String get type => 'Type';

  @override
  String get unlimitedPremiumOps => 'Unlimited premium operators';

  @override
  String get unlockFullLibrary => 'Unlock the complete library!';

  @override
  String get unlockLibraryTitle => '🎯 Unlock the complete library!';

  @override
  String get upgradePro => 'Upgrade to Pro';

  @override
  String get validationMissingOperand => 'Missing operand';

  @override
  String get validationMissingOperator => 'Missing operator between variables';

  @override
  String get validationTrailingOp => 'Expression is incomplete';

  @override
  String get validationUnmatched => 'Unmatched parentheses';

  @override
  String get validationValid => 'Ready to evaluate';

  @override
  String get videoFABLabel => 'Watch video';

  @override
  String get videoFABTooltip => 'Video explanation';

  @override
  String get videoScreenDescription =>
      'This video explains the step-by-step resolution of this logical expression.';

  @override
  String get videoScreenTitle => 'Video Explanation';

  @override
  String get watchVideoFree => 'Watch Video (Free)';

  @override
  String get whatTypeIsThis => 'What type is this expression?';

  @override
  String get wrongAnswer => 'Incorrect. Keep trying!';

  @override
  String get yourStats => 'Your stats';

  @override
  String get youtubeChannel => 'YouTube Channel';

  @override
  String get shareExpression => 'Share expression';

  @override
  String get instagramFollow => 'Follow the developer';

  @override
  String get argumentValidator => 'Argument Validator';

  @override
  String get premise => 'Premise';

  @override
  String get addPremise => 'Add premise';

  @override
  String get removePremise => 'Remove';

  @override
  String get conclusionLabel => 'Conclusion';

  @override
  String get validateArgument => 'Validate argument';

  @override
  String get validArgument => 'Valid Argument ✅';

  @override
  String get invalidArgument => 'Invalid Argument ❌';

  @override
  String get validArgumentDesc =>
      'In all combinations where the premises are true, the conclusion is also true. The argument is logically valid.';

  @override
  String get invalidArgumentDesc =>
      'There is at least one combination where all premises are true but the conclusion is false.';

  @override
  String get counterexamples => 'Counterexamples';

  @override
  String get argumentHint => 'Enter a logical expression';

  @override
  String get karnaughTab => 'Karnaugh';

  @override
  String get karnaughTitle => 'Karnaugh map';

  @override
  String get karnaughDescription =>
      'Group adjacent cells in powers of 2 to obtain the minimal Boolean expression of the function.';

  @override
  String get karnaughUnsupportedVars => 'Available for 2 to 5 variables';

  @override
  String get karnaughUnsupportedVarsDesc =>
      'The Karnaugh map is shown for expressions with 2 to 5 variables (without constants).';

  @override
  String get karnaughAdGate =>
      'Watch a short video to unlock the Karnaugh map for this expression.';

  @override
  String get karnaughSopDescription => 'SOP: groups the 1s (sum of products)';

  @override
  String get karnaughPosDescription => 'POS: groups the 0s (product of sums)';

  @override
  String get karnaughMinimizedExpression => 'Minimized expression';

  @override
  String get karnaughGroupsTitle => 'Groups';

  @override
  String karnaughGroupCells(int count) {
    return '$count cells';
  }

  @override
  String get karnaughConstant =>
      'The function is constant: there are no groups to form.';

  @override
  String get simplificationTab => 'Simplify';

  @override
  String get simplificationTitle => 'Step-by-step simplification';

  @override
  String get simplificationDescription =>
      'Applies the laws of propositional algebra to reduce the expression to a simpler form. Commutativity and associativity are applied implicitly.';

  @override
  String get simplificationAdGate =>
      'Watch a short video to unlock the step-by-step simplification of this expression.';

  @override
  String get simplificationOriginal => 'Original expression';

  @override
  String get simplificationResult => 'Result';

  @override
  String get simplificationAlreadySimple =>
      'The expression is already in its simplest form.';

  @override
  String simplificationStepCount(int count) {
    return '$count steps';
  }

  @override
  String get lawConditional => 'Material implication';

  @override
  String get lawBiconditional => 'Biconditional definition';

  @override
  String get lawConverse => 'Converse implication';

  @override
  String get lawXorDefinition => 'XOR definition';

  @override
  String get lawNandDefinition => 'NAND definition';

  @override
  String get lawNorDefinition => 'NOR definition';

  @override
  String get lawNegatedConditional => 'Negated conditional';

  @override
  String get lawNegatedConverse => 'Negated converse';

  @override
  String get lawNegatedBiconditional => 'Negated biconditional';

  @override
  String get lawTautologyOperator => 'Tautology operator';

  @override
  String get lawContradictionOperator => 'Contradiction operator';

  @override
  String get lawDoubleNegation => 'Double negation';

  @override
  String get lawDeMorgan => 'De Morgan\'s law';

  @override
  String get lawNegationOfConstant => 'Negation of a constant';

  @override
  String get lawIdempotence => 'Idempotence';

  @override
  String get lawIdentity => 'Identity';

  @override
  String get lawDomination => 'Domination';

  @override
  String get lawComplement => 'Complement';

  @override
  String get lawAbsorption => 'Absorption';

  @override
  String get lawFactorization => 'Distributivity (factoring)';

  @override
  String get instagramPromoTitle => 'Follow me on Instagram!';

  @override
  String get instagramPromoButton => 'Follow on Instagram';

  @override
  String get instagramPromoLater => 'Maybe later';

  @override
  String get a11yBackspace => 'Delete';

  @override
  String get a11yToggleCase => 'Toggle case';

  @override
  String get a11yEvaluate => 'Calculate';

  @override
  String a11yKarnaughMap(int count) {
    return 'Karnaugh map with $count groups';
  }

  @override
  String a11yKarnaughGroup(int number, String term, int count) {
    return 'Group $number: $term, $count cells';
  }

  @override
  String get example => 'Example';

  @override
  String get hapticFeedback => 'Haptic feedback';

  @override
  String get classifyMode => 'Classify';

  @override
  String get fillTableMode => 'Fill the table';

  @override
  String get practiceType => 'Practice type';

  @override
  String get fillTableInstruction =>
      'Tap the truth value of the final column in each row.';

  @override
  String get verifyAnswers => 'Check answers';

  @override
  String get tablesCompleted => 'Tables';

  @override
  String get accuracy => 'Accuracy';

  @override
  String cellsCorrectOfTotal(int correct, int total) {
    return '$correct/$total cells correct';
  }

  @override
  String get proKarnaughBenefit => 'Karnaugh maps without ads';

  @override
  String get proSimplificationBenefit =>
      'Step-by-step simplification, instantly';

  @override
  String get proNormalFormsBenefit => 'Normal forms (DNF/CNF) instantly';

  @override
  String get tableToExpression => 'Table to expression';

  @override
  String get tableToExpressionInstruction =>
      'Mark the rows where the function is 1 and get its minimal expression.';

  @override
  String get mintermListHint => 'e.g. 0, 1, 4, 5';

  @override
  String get openInCalculator => 'Open in calculator';

  @override
  String get variableCount => 'Variables';

  @override
  String get numberSystems => 'Number systems';

  @override
  String get nbConvertTab => 'Convert';

  @override
  String get nbOperateTab => 'Operate';

  @override
  String get nbBaseBinary => 'Binary';

  @override
  String get nbBaseOctal => 'Octal';

  @override
  String get nbBaseDecimal => 'Decimal';

  @override
  String get nbBaseHex => 'Hexadecimal';

  @override
  String nbNumberIn(String base) {
    return 'Number in $base';
  }

  @override
  String get nbProcedure => 'Procedure';

  @override
  String nbToDecimal(String base, String radix) {
    return '$base → decimal (powers of $radix)';
  }

  @override
  String nbFromDecimal(String base, String radix) {
    return 'Decimal → $base (division by $radix)';
  }

  @override
  String get nbTwosComplement => 'Two\'s complement';

  @override
  String nbBitsCount(String count) {
    return '$count bits';
  }

  @override
  String nbTwosNegative(String value) {
    return 'Invert the bits of $value and add 1.';
  }

  @override
  String get nbTwosPositive => 'Positive: the sign bit is 0.';

  @override
  String nbTwosOutOfRange(String bits, String min, String max) {
    return 'Doesn\'t fit in $bits bits (range $min to $max).';
  }

  @override
  String get nbFirstNumber => 'First number';

  @override
  String get nbSecondNumber => 'Second number';

  @override
  String get nbShiftPositions => 'Positions (decimal)';

  @override
  String nbRemainder(String value) {
    return 'Remainder: $value';
  }

  @override
  String get nbBitwise => 'Bit by bit';

  @override
  String nbCopyValue(String base) {
    return 'Copy $base';
  }

  @override
  String nbValueCopied(String base) {
    return '$base copied';
  }

  @override
  String nbDivisionLine(
    String dividend,
    String radix,
    String quotient,
    String remainder,
  ) {
    return '$dividend ÷ $radix = $quotient   remainder $remainder';
  }

  @override
  String nbRemaindersUp(String digits) {
    return 'Remainders from bottom to top: $digits';
  }

  @override
  String get nbOpAdd => 'Addition';

  @override
  String get nbOpSubtract => 'Subtraction';

  @override
  String get nbOpMultiply => 'Multiplication';

  @override
  String get nbOpDivide => 'Integer division';

  @override
  String nbOpBitwise(String name) {
    return 'Bitwise $name';
  }

  @override
  String get nbOpShiftLeft => 'Shift left';

  @override
  String get nbOpShiftRight => 'Shift right';

  @override
  String get nbShare => 'Share';

  @override
  String get nbErrorEmptyNumber => 'Enter a number.';

  @override
  String nbErrorInvalidDigit(String digit) {
    return '“$digit” is not a valid digit in this base.';
  }

  @override
  String get nbErrorBitwiseNegative =>
      'Bitwise operations use non-negative numbers.';

  @override
  String get nbErrorDivisionByZero => 'You can\'t divide by zero.';

  @override
  String get nbErrorShiftTooLarge => 'Shift is too large.';

  @override
  String get circuitTab => 'Circuit';

  @override
  String get circuitTitle => 'Logic circuit';

  @override
  String get circuitCommon => 'Standard';

  @override
  String get circuitNandOnly => 'NAND only';

  @override
  String get circuitNorOnly => 'NOR only';

  @override
  String get circuitSimplified => 'Simplified';

  @override
  String get circuitOriginal => 'Original';

  @override
  String get circuitCommonSimplifiedDesc =>
      'Minimal sum of products with AND, OR and NOT.';

  @override
  String get circuitCommonOriginalDesc =>
      'Follows the structure of the expression as you wrote it.';

  @override
  String get circuitNandDesc =>
      'NAND–NAND form: the minimal sum of products with a single kind of gate.';

  @override
  String get circuitNorDesc =>
      'NOR–NOR form: the minimal product of sums with a single kind of gate.';

  @override
  String get circuitNandOriginalDesc =>
      'The original expression built with NAND gates only.';

  @override
  String get circuitNorOriginalDesc =>
      'The original expression built with NOR gates only.';

  @override
  String get circuitNoMinimal =>
      'The simplified version is available with 2 to 5 variables.';

  @override
  String get circuitZoomHint =>
      'Pinch to zoom. Tap an input to change its value.';

  @override
  String get circuitGates => 'Gates';

  @override
  String get circuitGateInputs => 'Gate inputs';

  @override
  String get circuitOutput => 'Output';

  @override
  String get circuitSwitches => 'Switches';

  @override
  String get circuitAdGate =>
      'Watch a short video to unlock the logic circuit for this expression.';

  @override
  String get simTitle => 'Circuit simulator';

  @override
  String get simPartSwitch => 'Switch';

  @override
  String get simPartLed => 'LED';

  @override
  String get simPartConstant => 'Constant';

  @override
  String simPartGate(String name) {
    return '$name gate';
  }

  @override
  String simAddPart(String name) {
    return 'Add $name';
  }

  @override
  String get simEmpty =>
      'Add switches, gates and an LED from the bottom bar to get started.';

  @override
  String get simWireHint => 'Tap the input you want to connect the wire to.';

  @override
  String get simHowTo => 'How to use it';

  @override
  String get simHowToTitle => 'How to use the simulator';

  @override
  String get simHowToBody =>
      '• Add parts from the bottom bar.\n• Drag a part to move it.\n• Tap a part\'s output (right) and then an input (left) to connect them.\n• Tap a connected input to release its wire.\n• Tap a switch to change its value.\n• Long-press a part to change its inputs or delete it.\n• Pinch to zoom and drag the background to move around.\n\nThe board is saved automatically.';

  @override
  String get simGotIt => 'Got it';

  @override
  String get simClearBoard => 'Clear board';

  @override
  String get simClearTitle => 'Clear the board?';

  @override
  String get simClearBody => 'All parts will be removed.';

  @override
  String get simClear => 'Clear';

  @override
  String get simInputs => 'Inputs';

  @override
  String get simRemoveConnections => 'Remove its connections';

  @override
  String get simDeletePart => 'Delete part';

  @override
  String get simReplaceTitle => 'Replace the board?';

  @override
  String get simReplaceBody =>
      'The simulator has a saved circuit. Loading the new one will replace it.';

  @override
  String get simKeep => 'Keep';

  @override
  String get simReplace => 'Replace';

  @override
  String get simOpenInSimulator => 'Open in the simulator';

  @override
  String get ttxCycleHint =>
      'Tap an output cell to cycle it through 0, 1 and X. X (don\'t care) is grouped only when it makes the expression shorter.';

  @override
  String get ttxOutputs => 'Outputs';

  @override
  String get ttxAddOutput => 'Add output';

  @override
  String ttxRemoveOutput(String name) {
    return 'Remove output $name';
  }

  @override
  String get ttxAllOutputs => 'All outputs';

  @override
  String get shareImage => 'Share image';

  @override
  String get shareImageError => 'Couldn\'t share the image.';

  @override
  String get theoryLogicGate => 'Logic gate';
}
