// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get about => 'Über';

  @override
  String get adNotAvailable =>
      'Video nicht verfügbar. Versuchen Sie es später erneut oder upgraden Sie auf Pro.';

  @override
  String get addedToFavorites => 'Zu Favoriten hinzugefügt';

  @override
  String get advanced_mode => 'Erweiterter Modus';

  @override
  String get all => 'Alle';

  @override
  String get appName => 'Wahrheitstabellen';

  @override
  String get appearance => 'Aussehen';

  @override
  String get ascending => 'Aufsteigend';

  @override
  String get becomePro => 'Werden Sie Pro!';

  @override
  String get bestStreak => 'Beste Serie';

  @override
  String get buyPro => 'Kaufen';

  @override
  String get calculationHistory => 'Berechnungsverlauf';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get checkEquivalence => 'Äquivalenz prüfen';

  @override
  String get chooseDifficulty => 'Schwierigkeit wählen';

  @override
  String get clear_all => 'Alles löschen';

  @override
  String get close => 'Schließen';

  @override
  String get cnfDescription =>
      'UND der Maxterme: ein ODER-Term für jede Zeile, in der das Ergebnis 0 ist.';

  @override
  String get cnfTautology =>
      'Keine KNF vorhanden — der Ausdruck ist eine Tautologie (immer wahr).';

  @override
  String get cnfTitle => 'Konjunktive Normalform (KNF)';

  @override
  String get comparisonTable => 'Vergleichstabelle';

  @override
  String get confirmReset => 'Zurücksetzen bestätigen';

  @override
  String get confirmResetDesc =>
      'Sind Sie sicher, dass Sie alle Einstellungen auf die Standardwerte zurücksetzen möchten?';

  @override
  String get contingency => 'Kontingenz ⚠️';

  @override
  String get contingency_description =>
      'Eine Kontingenz bezieht sich auf eine Aussage oder Formel, die weder eine Tautologie noch ein Widerspruch ist. Mit anderen Worten, es ist ein Ausdruck, der wahr oder falsch sein kann, abhängig von den Umständen oder den Wahrheitswerten seiner Komponenten.';

  @override
  String get contradiction => 'Widerspruch ❌';

  @override
  String get contradiction_description =>
      'Ein Widerspruch ist eine Aussage oder logische Formel, die immer falsch ist, unabhängig von den Wahrheitswerten ihrer Komponenten. Mit anderen Worten, es ist ein Ausdruck, der unter keiner Interpretation oder Zuweisung von Wahrheitswerten zu seinen Variablen gilt.';

  @override
  String get correctAnswer => 'Richtig! 🎉';

  @override
  String get correctAnswers => 'Richtig';

  @override
  String get darkMode => 'Dunkler Modus';

  @override
  String get descending => 'Absteigend';

  @override
  String get dnfContradiction =>
      'Keine DNF vorhanden — der Ausdruck ist ein Widerspruch (immer falsch).';

  @override
  String get dnfDescription =>
      'ODER der Minterme: ein UND-Term für jede Zeile, in der das Ergebnis 1 ist.';

  @override
  String get dnfTitle => 'Disjunktive Normalform (DNF)';

  @override
  String get easy => 'Einfach';

  @override
  String get easyDesc => 'Einfache Ausdrücke mit 1-2 Variablen';

  @override
  String get emptyExpression => 'Bitte geben Sie einen logischen Ausdruck ein';

  @override
  String get equivalenceChecker => 'Äquivalenzprüfer';

  @override
  String get equivalenceError => 'Auswertungsfehler';

  @override
  String get equivalentDescription =>
      'Beide Ausdrücke erzeugen die gleichen Wahrheitswerte für alle möglichen Eingabekombinationen.';

  @override
  String get expression => 'Ausdruck';

  @override
  String get expressionA => 'Ausdruck A';

  @override
  String get expressionB => 'Ausdruck B';

  @override
  String get expressionLibrary => 'Ausdrucksbibliothek';

  @override
  String get expressionsEquivalent => 'Äquivalent ✅';

  @override
  String get expressionsNotEquivalent => 'Nicht Äquivalent ❌';

  @override
  String expressionsRemaining(int count) {
    return '$count weitere Ausdrücke verbleibend';
  }

  @override
  String get favorites => 'Favoriten';

  @override
  String get fileOptions => 'Dateioptionen';

  @override
  String get fullFeatureAccess => 'Vollzugriff auf alle Funktionen';

  @override
  String get fullLibraryAccess => 'Vollzugriff auf die Ausdrucksbibliothek';

  @override
  String get fullTable => 'Vollständige Tabelle';

  @override
  String get getStarted => 'Los geht\'s!';

  @override
  String get hard => 'Schwer';

  @override
  String get hardDesc => 'Komplexe Ausdrücke mit 3-4 Variablen';

  @override
  String get history => 'Verlauf';

  @override
  String get language => 'Sprache';

  @override
  String get later => 'Später';

  @override
  String get libraryUnlocked => '🎉 Vollständige Bibliothek freigeschaltet!';

  @override
  String get maxterms => 'Maxterme';

  @override
  String get medium => 'Mittel';

  @override
  String get mediumDesc => 'Zusammengesetzte Ausdrücke mit 2-3 Variablen';

  @override
  String get mintermOrder => 'Reihenfolge der Minterme';

  @override
  String get minterms => 'Minterme';

  @override
  String get moreExpressions => 'weitere Ausdrücke';

  @override
  String get more_info => 'Mehr Informationen';

  @override
  String get next => 'Weiter';

  @override
  String get noAds => 'Keine Werbung';

  @override
  String get noFavorites => 'Keine Favoriten';

  @override
  String get noPurchasesFound => 'Keine früheren Käufe gefunden';

  @override
  String get no_history => 'Kein Verlauf';

  @override
  String get normalForms => 'Normalformen';

  @override
  String get normalFormsAdGate =>
      'Sehen Sie sich ein kurzes Video an, um die Normalformen für diesen Ausdruck freizuschalten.';

  @override
  String get normalFormsDescription =>
      'Wandeln Sie den Ausdruck in seine Disjunktive Normalform (DNF) und Konjunktive Normalform (KNF) mithilfe der Wahrheitstabelle um.';

  @override
  String get normalFormsProHint =>
      'Upgraden Sie auf Pro, um Normalformen sofort ohne Werbung zu sehen.';

  @override
  String get normalFormsTitle => 'Normalformen';

  @override
  String normalFormsTooManyVars(Object max) {
    return 'Zu viele Variablen (max $max)';
  }

  @override
  String get normalFormsTooManyVarsDesc =>
      'Die Normalformkonvertierung ist auf Ausdrücke mit bis zu 5 Variablen beschränkt, um die Ausgabe lesbar zu halten.';

  @override
  String notEquivalentDescription(Object differing, Object pct, Object total) {
    return 'Sie unterscheiden sich in $differing von $total Zeilen ($pct% stimmen überein).';
  }

  @override
  String get numberOfPropositions => 'Anzahl der Propositionen';

  @override
  String get numberOfRows => 'Anzahl der Zeilen';

  @override
  String rowCountTitle(int rows) {
    return 'Warum gibt es $rows Zeilen?';
  }

  @override
  String rowCountExplanation(int vars) {
    return 'Jede Aussage hat 2 mögliche Werte (W oder F). Bei $vars Aussagen gibt es 2 hoch $vars Kombinationen: eine für jede Zeile.';
  }

  @override
  String get ok => 'OK';

  @override
  String get onboardingDesc1 =>
      'Verwende die Tastatur, um beliebige logische Ausdrücke mit Variablen und Operatoren einzugeben';

  @override
  String get onboardingDesc2 =>
      'Sieh jeden Schritt der Lösung und die vollständige Wahrheitstabelle';

  @override
  String get onboardingDesc3 =>
      'Erstelle professionelle PDFs und teile deine Ergebnisse einfach';

  @override
  String get onboardingTitle1 => 'Schreibe deinen Ausdruck';

  @override
  String get onboardingTitle2 => 'Schritt-für-Schritt-Lösung';

  @override
  String get onboardingTitle3 => 'Exportieren und teilen';

  @override
  String get oneTimePurchase => 'Einmalkauf';

  @override
  String get only_tutorials => 'Nur Tutorials anzeigen';

  @override
  String get openFile => 'Datei öffnen';

  @override
  String get pdfFilename => 'wahrheitstabelle';

  @override
  String get playAgain => 'Nochmal spielen';

  @override
  String get practiceMode => 'Übungsmodus';

  @override
  String get preferences => 'Präferenzen';

  @override
  String get premiumOperator => 'Premium-Operator';

  @override
  String get premiumOperatorMessage =>
      'Dieser erweiterte Operator erfordert das Ansehen eines Videos oder ein Upgrade auf Pro für unbegrenzten Zugriff.';

  @override
  String get premiumOperatorsAccess => 'Zugriff auf alle Premium-Operatoren';

  @override
  String get premiumSupport => 'Premium-Support';

  @override
  String get privacyPolicy => 'Datenschutzrichtlinie';

  @override
  String get proUpgradeHint =>
      'Upgrade auf Pro für unbegrenztes Üben mit allen Operatoren und ohne Werbung!';

  @override
  String get propositions => 'Propositionen';

  @override
  String get purchaseError => 'Kauf fehlgeschlagen. Bitte erneut versuchen.';

  @override
  String get question => 'Frage';

  @override
  String get quizResults => 'Quiz-Ergebnisse';

  @override
  String get quizzesPlayed => 'Gespielt';

  @override
  String get rateTheApp => 'App bewerten';

  @override
  String get ratingDialogMessage =>
      'Ihre Meinung ist uns sehr wichtig! Wenn Ihnen Wahrheitstabellen gefallen hat, würden wir uns freuen, wenn Sie uns eine 5-Sterne-Bewertung geben ⭐';

  @override
  String get ratingDialogTitle => 'Gefällt Ihnen die App?';

  @override
  String get ratingLater => 'Später';

  @override
  String get ratingNoThanks => 'Nein, danke';

  @override
  String get ratingRateNow => 'Jetzt bewerten!';

  @override
  String get remainingExpressions => 'Verbleibend';

  @override
  String get removedFromFavorites => 'Aus Favoriten entfernt';

  @override
  String get resetDefaults => 'Auf Standardeinstellungen zurücksetzen';

  @override
  String get restorePurchases => 'Käufe wiederherstellen';

  @override
  String get result => 'Ergebnis';

  @override
  String get searchHistory => 'Verlauf durchsuchen...';

  @override
  String get seeResults => 'Ergebnisse sehen';

  @override
  String get settings => 'Einstellungen';

  @override
  String get settingsTitle => 'Einstellungen';

  @override
  String get settings_mode => 'Modus';

  @override
  String get shareFile => 'Datei teilen';

  @override
  String get shareFileMessage => 'Ich teile diese Datei mit dir.';

  @override
  String get simple_mode => 'Einfacher Modus';

  @override
  String get skip => 'Überspringen';

  @override
  String get socialProof => 'Von Tausenden Studenten genutzt';

  @override
  String get steps => 'Lösungsschritte';

  @override
  String get supportDeveloper => 'Unterstütze den Entwickler';

  @override
  String get swapExpressions => 'Ausdrücke tauschen';

  @override
  String get t_f => 'W/F';

  @override
  String get tautology => 'Tautologie ✅';

  @override
  String get tautology_description =>
      'Eine Tautologie ist eine Aussage oder logische Formel, die immer wahr ist, unabhängig von den Wahrheitswerten ihrer Komponenten. Mit anderen Worten, es ist ein Ausdruck, der unter jeder Interpretation oder Zuweisung von Wahrheitswerten zu seinen Variablen gilt.';

  @override
  String get truthValues => 'Wahrheitswerte';

  @override
  String get tutorials => 'Tutorials';

  @override
  String get type => 'Typ';

  @override
  String get unlimitedPremiumOps => 'Unbegrenzte Premium-Operatoren';

  @override
  String get unlockFullLibrary =>
      'Schalten Sie die vollständige Bibliothek frei!';

  @override
  String get unlockLibraryTitle =>
      '🎯 Schalten Sie die vollständige Bibliothek frei!';

  @override
  String get upgradePro => 'Auf Pro upgraden';

  @override
  String get validationMissingOperand => 'Operand fehlt';

  @override
  String get validationMissingOperator => 'Operator zwischen Variablen fehlt';

  @override
  String get validationTrailingOp => 'Ausdruck unvollständig';

  @override
  String get validationUnmatched => 'Klammern nicht geschlossen';

  @override
  String get validationValid => 'Bereit zur Auswertung';

  @override
  String get videoFABLabel => 'Video ansehen';

  @override
  String get videoFABTooltip => 'Videoerklärung';

  @override
  String get videoScreenDescription =>
      'Dieses Video erklärt Schritt für Schritt die Lösung dieses logischen Ausdrucks.';

  @override
  String get videoScreenTitle => 'Videoerklärung';

  @override
  String get watchVideoFree => 'Video ansehen (Kostenlos)';

  @override
  String get whatTypeIsThis => 'Welcher Typ ist dieser Ausdruck?';

  @override
  String get wrongAnswer => 'Falsch. Weiter versuchen!';

  @override
  String get yourStats => 'Deine Statistiken';

  @override
  String get youtubeChannel => 'YouTube-Kanal';

  @override
  String get shareExpression => 'Ausdruck teilen';

  @override
  String get instagramFollow => 'Dem Entwickler folgen';

  @override
  String get argumentValidator => 'Argument-Validator';

  @override
  String get premise => 'Prämisse';

  @override
  String get addPremise => 'Prämisse hinzufügen';

  @override
  String get removePremise => 'Entfernen';

  @override
  String get conclusionLabel => 'Schlussfolgerung';

  @override
  String get validateArgument => 'Argument validieren';

  @override
  String get validArgument => 'Gültiges Argument ✅';

  @override
  String get invalidArgument => 'Ungültiges Argument ❌';

  @override
  String get validArgumentDesc =>
      'In allen Kombinationen, in denen die Prämissen wahr sind, ist auch die Schlussfolgerung wahr. Das Argument ist logisch gültig.';

  @override
  String get invalidArgumentDesc =>
      'Es gibt mindestens eine Kombination, in der alle Prämissen wahr sind, die Schlussfolgerung jedoch falsch ist.';

  @override
  String get counterexamples => 'Gegenbeispiele';

  @override
  String get argumentHint => 'Logischen Ausdruck eingeben';

  @override
  String get karnaughTab => 'Karnaugh';

  @override
  String get karnaughTitle => 'Karnaugh-Diagramm';

  @override
  String get karnaughDescription =>
      'Gruppiere benachbarte Zellen in Zweierpotenzen, um den minimalen booleschen Ausdruck der Funktion zu erhalten.';

  @override
  String get karnaughUnsupportedVars => 'Verfügbar für 2 bis 5 Variablen';

  @override
  String get karnaughUnsupportedVarsDesc =>
      'Das Karnaugh-Diagramm wird für Ausdrücke mit 2 bis 5 Variablen angezeigt (ohne Konstanten).';

  @override
  String get karnaughAdGate =>
      'Sieh dir ein kurzes Video an, um das Karnaugh-Diagramm dieses Ausdrucks freizuschalten.';

  @override
  String get karnaughSopDescription =>
      'SOP: gruppiert die 1en (Summe von Produkten)';

  @override
  String get karnaughPosDescription =>
      'POS: gruppiert die 0en (Produkt von Summen)';

  @override
  String get karnaughMinimizedExpression => 'Minimierter Ausdruck';

  @override
  String get karnaughGroupsTitle => 'Gruppen';

  @override
  String karnaughGroupCells(int count) {
    return '$count Zellen';
  }

  @override
  String get karnaughConstant =>
      'Die Funktion ist konstant: Es gibt keine Gruppen zu bilden.';

  @override
  String get simplificationTab => 'Vereinfachen';

  @override
  String get simplificationTitle => 'Schrittweise Vereinfachung';

  @override
  String get simplificationDescription =>
      'Wendet die Gesetze der Aussagenlogik an, um den Ausdruck zu vereinfachen. Kommutativität und Assoziativität werden implizit angewendet.';

  @override
  String get simplificationAdGate =>
      'Sieh dir ein kurzes Video an, um die schrittweise Vereinfachung dieses Ausdrucks freizuschalten.';

  @override
  String get simplificationOriginal => 'Ursprünglicher Ausdruck';

  @override
  String get simplificationResult => 'Ergebnis';

  @override
  String get simplificationAlreadySimple =>
      'Der Ausdruck ist bereits in seiner einfachsten Form.';

  @override
  String simplificationStepCount(int count) {
    return '$count Schritte';
  }

  @override
  String get lawConditional => 'Definition der Implikation';

  @override
  String get lawBiconditional => 'Definition des Bikonditionals';

  @override
  String get lawConverse => 'Umgekehrte Implikation';

  @override
  String get lawXorDefinition => 'XOR-Definition';

  @override
  String get lawNandDefinition => 'NAND-Definition';

  @override
  String get lawNorDefinition => 'NOR-Definition';

  @override
  String get lawNegatedConditional => 'Negierte Implikation';

  @override
  String get lawNegatedConverse => 'Negierte umgekehrte Implikation';

  @override
  String get lawNegatedBiconditional => 'Negiertes Bikonditional';

  @override
  String get lawTautologyOperator => 'Tautologie-Operator';

  @override
  String get lawContradictionOperator => 'Kontradiktions-Operator';

  @override
  String get lawDoubleNegation => 'Doppelte Negation';

  @override
  String get lawDeMorgan => 'De-Morgan-Gesetz';

  @override
  String get lawNegationOfConstant => 'Negation einer Konstanten';

  @override
  String get lawIdempotence => 'Idempotenz';

  @override
  String get lawIdentity => 'Identität';

  @override
  String get lawDomination => 'Dominanz';

  @override
  String get lawComplement => 'Komplement';

  @override
  String get lawAbsorption => 'Absorption';

  @override
  String get lawFactorization => 'Distributivität (Ausklammern)';

  @override
  String get instagramPromoTitle => 'Folge mir auf Instagram!';

  @override
  String get instagramPromoButton => 'Auf Instagram folgen';

  @override
  String get instagramPromoLater => 'Vielleicht später';

  @override
  String get a11yBackspace => 'Löschen';

  @override
  String get a11yToggleCase => 'Groß-/Kleinschreibung';

  @override
  String get a11yEvaluate => 'Berechnen';

  @override
  String a11yKarnaughMap(int count) {
    return 'Karnaugh-Diagramm mit $count Gruppen';
  }

  @override
  String a11yKarnaughGroup(int number, String term, int count) {
    return 'Gruppe $number: $term, $count Zellen';
  }

  @override
  String get example => 'Beispiel';

  @override
  String get hapticFeedback => 'Haptisches Feedback';

  @override
  String get classifyMode => 'Klassifizieren';

  @override
  String get fillTableMode => 'Tabelle ausfüllen';

  @override
  String get practiceType => 'Übungsart';

  @override
  String get fillTableInstruction =>
      'Tippe in jeder Zeile auf den Wahrheitswert der letzten Spalte.';

  @override
  String get verifyAnswers => 'Überprüfen';

  @override
  String get tablesCompleted => 'Tabellen';

  @override
  String get accuracy => 'Genauigkeit';

  @override
  String cellsCorrectOfTotal(int correct, int total) {
    return '$correct/$total Zellen richtig';
  }

  @override
  String get proKarnaughBenefit => 'Karnaugh-Diagramme ohne Werbung';

  @override
  String get proSimplificationBenefit =>
      'Schritt-für-Schritt-Vereinfachung sofort';

  @override
  String get proNormalFormsBenefit => 'Normalformen (DNF/KNF) sofort';

  @override
  String get tableToExpression => 'Von Tabelle zu Ausdruck';

  @override
  String get tableToExpressionInstruction =>
      'Markiere die Zeilen, in denen die Funktion 1 ist, und erhalte den minimalen Ausdruck.';

  @override
  String get mintermListHint => 'z. B. 0, 1, 4, 5';

  @override
  String get openInCalculator => 'Im Rechner öffnen';

  @override
  String get variableCount => 'Variablen';

  @override
  String get numberSystems => 'Zahlensysteme';

  @override
  String get nbConvertTab => 'Umrechnen';

  @override
  String get nbOperateTab => 'Rechnen';

  @override
  String get nbBaseBinary => 'Binär';

  @override
  String get nbBaseOctal => 'Oktal';

  @override
  String get nbBaseDecimal => 'Dezimal';

  @override
  String get nbBaseHex => 'Hexadezimal';

  @override
  String nbNumberIn(String base) {
    return 'Zahl im ${base}system';
  }

  @override
  String get nbProcedure => 'Rechenweg';

  @override
  String nbToDecimal(String base, String radix) {
    return '$base → dezimal (Potenzen von $radix)';
  }

  @override
  String nbFromDecimal(String base, String radix) {
    return 'Dezimal → $base (Division durch $radix)';
  }

  @override
  String get nbTwosComplement => 'Zweierkomplement';

  @override
  String nbBitsCount(String count) {
    return '$count Bit';
  }

  @override
  String nbTwosNegative(String value) {
    return 'Die Bits von $value werden invertiert und 1 wird addiert.';
  }

  @override
  String get nbTwosPositive => 'Positiv: Das Vorzeichenbit ist 0.';

  @override
  String nbTwosOutOfRange(String bits, String min, String max) {
    return 'Passt nicht in $bits Bit (Bereich $min bis $max).';
  }

  @override
  String get nbFirstNumber => 'Erste Zahl';

  @override
  String get nbSecondNumber => 'Zweite Zahl';

  @override
  String get nbShiftPositions => 'Stellen (dezimal)';

  @override
  String nbRemainder(String value) {
    return 'Rest: $value';
  }

  @override
  String get nbBitwise => 'Bitweise';

  @override
  String nbCopyValue(String base) {
    return '$base kopieren';
  }

  @override
  String nbValueCopied(String base) {
    return '$base kopiert';
  }

  @override
  String nbDivisionLine(
    String dividend,
    String radix,
    String quotient,
    String remainder,
  ) {
    return '$dividend ÷ $radix = $quotient   Rest $remainder';
  }

  @override
  String nbRemaindersUp(String digits) {
    return 'Reste von unten nach oben: $digits';
  }

  @override
  String get nbOpAdd => 'Addition';

  @override
  String get nbOpSubtract => 'Subtraktion';

  @override
  String get nbOpMultiply => 'Multiplikation';

  @override
  String get nbOpDivide => 'Ganzzahlige Division';

  @override
  String nbOpBitwise(String name) {
    return 'Bitweises $name';
  }

  @override
  String get nbOpShiftLeft => 'Nach links schieben';

  @override
  String get nbOpShiftRight => 'Nach rechts schieben';

  @override
  String get nbShare => 'Teilen';

  @override
  String get nbErrorEmptyNumber => 'Gib eine Zahl ein.';

  @override
  String nbErrorInvalidDigit(String digit) {
    return '„$digit“ ist in dieser Basis keine gültige Ziffer.';
  }

  @override
  String get nbErrorBitwiseNegative =>
      'Bitweise Operationen verwenden nicht negative Zahlen.';

  @override
  String get nbErrorDivisionByZero => 'Division durch null ist nicht möglich.';

  @override
  String get nbErrorShiftTooLarge => 'Verschiebung zu groß.';

  @override
  String get circuitTab => 'Schaltung';

  @override
  String get circuitTitle => 'Logikschaltung';

  @override
  String get circuitCommon => 'Standard';

  @override
  String get circuitNandOnly => 'Nur NAND';

  @override
  String get circuitNorOnly => 'Nur NOR';

  @override
  String get circuitSimplified => 'Vereinfacht';

  @override
  String get circuitOriginal => 'Original';

  @override
  String get circuitCommonSimplifiedDesc =>
      'Minimale disjunktive Form mit AND, OR und NOT.';

  @override
  String get circuitCommonOriginalDesc =>
      'Folgt der Struktur des Ausdrucks, so wie du ihn geschrieben hast.';

  @override
  String get circuitNandDesc =>
      'NAND–NAND-Form: die minimale disjunktive Form mit nur einer Gatterart.';

  @override
  String get circuitNorDesc =>
      'NOR–NOR-Form: die minimale konjunktive Form mit nur einer Gatterart.';

  @override
  String get circuitNandOriginalDesc =>
      'Der ursprüngliche Ausdruck, nur aus NAND-Gattern aufgebaut.';

  @override
  String get circuitNorOriginalDesc =>
      'Der ursprüngliche Ausdruck, nur aus NOR-Gattern aufgebaut.';

  @override
  String get circuitNoMinimal =>
      'Die vereinfachte Version gibt es für 2 bis 5 Variablen.';

  @override
  String get circuitZoomHint =>
      'Zum Zoomen zwei Finger spreizen. Tippe auf einen Eingang, um seinen Wert zu ändern.';

  @override
  String get circuitGates => 'Gatter';

  @override
  String get circuitGateInputs => 'Gattereingänge';

  @override
  String get circuitOutput => 'Ausgang';

  @override
  String get circuitSwitches => 'Schalter';

  @override
  String get circuitAdGate =>
      'Sieh dir ein kurzes Video an, um die Logikschaltung dieses Ausdrucks freizuschalten.';

  @override
  String get simTitle => 'Schaltungssimulator';

  @override
  String get simPartSwitch => 'Schalter';

  @override
  String get simPartLed => 'LED';

  @override
  String get simPartConstant => 'Konstante';

  @override
  String simPartGate(String name) {
    return '$name-Gatter';
  }

  @override
  String simAddPart(String name) {
    return '$name hinzufügen';
  }

  @override
  String get simEmpty =>
      'Füge über die untere Leiste Schalter, Gatter und eine LED hinzu, um zu beginnen.';

  @override
  String get simWireHint =>
      'Tippe auf den Eingang, mit dem du das Kabel verbinden willst.';

  @override
  String get simHowTo => 'So funktioniert\'s';

  @override
  String get simHowToTitle => 'So benutzt du den Simulator';

  @override
  String get simHowToBody =>
      '• Füge Bauteile über die untere Leiste hinzu.\n• Ziehe ein Bauteil, um es zu verschieben.\n• Tippe auf den Ausgang eines Bauteils (rechts) und dann auf einen Eingang (links), um sie zu verbinden.\n• Tippe auf einen verbundenen Eingang, um sein Kabel zu lösen.\n• Tippe auf einen Schalter, um seinen Wert zu ändern.\n• Halte ein Bauteil gedrückt, um seine Eingänge zu ändern oder es zu löschen.\n• Zum Zoomen zwei Finger spreizen; ziehe den Hintergrund, um dich zu bewegen.\n\nDas Board wird automatisch gespeichert.';

  @override
  String get simGotIt => 'Verstanden';

  @override
  String get simClearBoard => 'Board leeren';

  @override
  String get simClearTitle => 'Board leeren?';

  @override
  String get simClearBody => 'Alle Bauteile werden entfernt.';

  @override
  String get simClear => 'Leeren';

  @override
  String get simInputs => 'Eingänge';

  @override
  String get simRemoveConnections => 'Verbindungen entfernen';

  @override
  String get simDeletePart => 'Bauteil löschen';

  @override
  String get simReplaceTitle => 'Board ersetzen?';

  @override
  String get simReplaceBody =>
      'Im Simulator ist eine Schaltung gespeichert. Wenn du die neue lädst, geht sie verloren.';

  @override
  String get simKeep => 'Behalten';

  @override
  String get simReplace => 'Ersetzen';

  @override
  String get simOpenInSimulator => 'Im Simulator öffnen';

  @override
  String get ttxCycleHint =>
      'Tippe auf eine Ausgabezelle, um zwischen 0, 1 und X zu wechseln. X („egal“) wird nur gruppiert, wenn der Ausdruck dadurch kürzer wird.';

  @override
  String get ttxOutputs => 'Ausgänge';

  @override
  String get ttxAddOutput => 'Ausgang hinzufügen';

  @override
  String ttxRemoveOutput(String name) {
    return 'Ausgang $name entfernen';
  }

  @override
  String get ttxAllOutputs => 'Alle Ausgänge';

  @override
  String get shareImage => 'Bild teilen';

  @override
  String get shareImageError => 'Das Bild konnte nicht geteilt werden.';

  @override
  String get theoryLogicGate => 'Logikgatter';
}
