// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get about => 'Informazioni';

  @override
  String get adNotAvailable =>
      'Video non disponibile. Riprova più tardi o passa a Pro.';

  @override
  String get addedToFavorites => 'Aggiunto ai preferiti';

  @override
  String get advanced_mode => 'Modalità avanzata';

  @override
  String get all => 'Tutti';

  @override
  String get appName => 'Tavole di Verità';

  @override
  String get appearance => 'Aspetto';

  @override
  String get ascending => 'Crescente';

  @override
  String get becomePro => 'Diventa Pro!';

  @override
  String get bestStreak => 'Miglior serie';

  @override
  String get buyPro => 'Acquista';

  @override
  String get calculationHistory => 'Cronologia Calcoli';

  @override
  String get cancel => 'Annulla';

  @override
  String get checkEquivalence => 'Verifica Equivalenza';

  @override
  String get chooseDifficulty => 'Scegli la difficoltà';

  @override
  String get clear_all => 'Cancella tutto';

  @override
  String get close => 'Chiudi';

  @override
  String get cnfDescription =>
      'AND dei maxtermini: un termine OR per ogni riga dove il risultato è 0.';

  @override
  String get cnfTautology =>
      'Non esiste FNC — l\'espressione è una tautologia (sempre vera).';

  @override
  String get cnfTitle => 'Forma Normale Congiuntiva (FNC)';

  @override
  String get comparisonTable => 'Tabella Comparativa';

  @override
  String get confirmReset => 'Conferma ripristino';

  @override
  String get confirmResetDesc =>
      'Sei sicuro di voler ripristinare tutte le impostazioni ai valori predefiniti?';

  @override
  String get contingency => 'Contingenza ⚠️';

  @override
  String get contingency_description =>
      'Una contingenza si riferisce a una proposizione o formula che non è né una tautologia né una contraddizione. In altre parole, è un\'espressione che può essere vera o falsa, a seconda delle circostanze o dei valori di verità dei suoi componenti.';

  @override
  String get contradiction => 'Contraddizione ❌';

  @override
  String get contradiction_description =>
      'Una contraddizione è una proposizione o formula logica che è sempre falsa, indipendentemente dai valori di verità dei suoi componenti. In altre parole, è un\'espressione che non è valida sotto nessuna interpretazione o assegnazione di valori di verità alle sue variabili.';

  @override
  String get correctAnswer => 'Corretto! 🎉';

  @override
  String get correctAnswers => 'Corrette';

  @override
  String get darkMode => 'Modalità scura';

  @override
  String get descending => 'Decrescente';

  @override
  String get dnfContradiction =>
      'Non esiste FND — l\'espressione è una contraddizione (sempre falsa).';

  @override
  String get dnfDescription =>
      'OR dei mintermini: un termine AND per ogni riga dove il risultato è 1.';

  @override
  String get dnfTitle => 'Forma Normale Disgiuntiva (FND)';

  @override
  String get easy => 'Facile';

  @override
  String get easyDesc => 'Espressioni semplici con 1-2 variabili';

  @override
  String get emptyExpression => 'Inserisci un\'espressione logica';

  @override
  String get equivalenceChecker => 'Verifica Equivalenza';

  @override
  String get equivalenceError => 'Errore di Valutazione';

  @override
  String get equivalentDescription =>
      'Entrambe le espressioni producono gli stessi valori di verità per tutte le combinazioni possibili.';

  @override
  String get expression => 'Espressione';

  @override
  String get expressionA => 'Espressione A';

  @override
  String get expressionB => 'Espressione B';

  @override
  String get expressionLibrary => 'Libreria Espressioni';

  @override
  String get expressionsEquivalent => 'Equivalenti ✅';

  @override
  String get expressionsNotEquivalent => 'Non Equivalenti ❌';

  @override
  String expressionsRemaining(int count) {
    return '$count espressioni rimanenti';
  }

  @override
  String get favorites => 'Preferiti';

  @override
  String get fileOptions => 'Opzioni file';

  @override
  String get fullFeatureAccess => 'Accesso completo a tutte le funzionalità';

  @override
  String get fullLibraryAccess => 'Accesso completo alla libreria espressioni';

  @override
  String get fullTable => 'Tabella completa';

  @override
  String get getStarted => 'Iniziamo!';

  @override
  String get hard => 'Difficile';

  @override
  String get hardDesc => 'Espressioni complesse con 3-4 variabili';

  @override
  String get history => 'Cronologia';

  @override
  String get language => 'Lingua';

  @override
  String get later => 'Più tardi';

  @override
  String get libraryUnlocked => '🎉 Libreria completa sbloccata!';

  @override
  String get maxterms => 'maxtermini';

  @override
  String get medium => 'Medio';

  @override
  String get mediumDesc => 'Espressioni composte con 2-3 variabili';

  @override
  String get mintermOrder => 'Ordine dei mintermine';

  @override
  String get minterms => 'mintermini';

  @override
  String get moreExpressions => 'espressioni in più';

  @override
  String get more_info => 'Ulteriori informazioni';

  @override
  String get next => 'Avanti';

  @override
  String get noAds => 'Nessuna pubblicità';

  @override
  String get noFavorites => 'Nessun preferito';

  @override
  String get noPurchasesFound => 'Nessun acquisto precedente trovato';

  @override
  String get no_history => 'Nessuna cronologia';

  @override
  String get normalForms => 'Forme Normali';

  @override
  String get normalFormsAdGate =>
      'Guarda un breve video per sbloccare le Forme Normali di questa espressione.';

  @override
  String get normalFormsDescription =>
      'Converti l\'espressione nella sua Forma Normale Disgiuntiva (FND) e Forma Normale Congiuntiva (FNC) usando la tabella di verità.';

  @override
  String get normalFormsProHint =>
      'Passa a Pro per vedere le Forme Normali istantaneamente senza pubblicità.';

  @override
  String get normalFormsTitle => 'Forme Normali';

  @override
  String normalFormsTooManyVars(Object max) {
    return 'Troppe variabili (max $max)';
  }

  @override
  String get normalFormsTooManyVarsDesc =>
      'La conversione in forme normali è limitata a espressioni con al massimo 5 variabili per mantenere l\'output leggibile.';

  @override
  String notEquivalentDescription(Object differing, Object pct, Object total) {
    return 'Differiscono in $differing su $total righe ($pct% corrispondono).';
  }

  @override
  String get numberOfPropositions => 'Numero di proposizioni';

  @override
  String get numberOfRows => 'Numero di righe';

  @override
  String rowCountTitle(int rows) {
    return 'Perché ci sono $rows righe?';
  }

  @override
  String rowCountExplanation(int vars) {
    return 'Ogni proposizione ha 2 valori possibili (V o F). Con $vars proposizioni ci sono 2 elevato alla $vars combinazioni: una per ogni riga.';
  }

  @override
  String get ok => 'OK';

  @override
  String get onboardingDesc1 =>
      'Usa la tastiera per inserire qualsiasi espressione logica con variabili e operatori';

  @override
  String get onboardingDesc2 =>
      'Visualizza ogni passag della risoluzione e la tabella di verità completa';

  @override
  String get onboardingDesc3 =>
      'Genera PDF professionali e condividi i tuoi risultati facilmente';

  @override
  String get onboardingTitle1 => 'Scrivi la tua espressione';

  @override
  String get onboardingTitle2 => 'Soluzione passo dopo passo';

  @override
  String get onboardingTitle3 => 'Esporta e condividi';

  @override
  String get oneTimePurchase => 'Acquisto una tantum';

  @override
  String get only_tutorials => 'Mostra solo tutorial';

  @override
  String get openFile => 'Apri file';

  @override
  String get pdfFilename => 'tavola_verita';

  @override
  String get playAgain => 'Gioca ancora';

  @override
  String get practiceMode => 'Modalità Pratica';

  @override
  String get preferences => 'Preferenze';

  @override
  String get premiumOperator => 'Operatore Premium';

  @override
  String get premiumOperatorMessage =>
      'Questo operatore avanzato richiede la visione di un video o l\'aggiornamento a Pro per l\'accesso illimitato.';

  @override
  String get premiumOperatorsAccess => 'Accesso a tutti gli operatori premium';

  @override
  String get premiumSupport => 'Supporto Premium';

  @override
  String get privacyPolicy => 'Informativa sulla Privacy';

  @override
  String get proUpgradeHint =>
      'Passa a Pro per pratica illimitata con tutti gli operatori e senza pubblicità!';

  @override
  String get propositions => 'Proposizioni';

  @override
  String get purchaseError => 'Acquisto fallito. Riprova.';

  @override
  String get question => 'Domanda';

  @override
  String get quizResults => 'Risultati del quiz';

  @override
  String get quizzesPlayed => 'Giocati';

  @override
  String get rateTheApp => 'Valuta l\'app';

  @override
  String get ratingDialogMessage =>
      'La tua opinione è molto importante per noi! Se ti è piaciuta Tavole di Verità, ci piacerebbe che lasciassi una recensione a 5 stelle ⭐';

  @override
  String get ratingDialogTitle => 'Ti piace l\'app?';

  @override
  String get ratingLater => 'Più tardi';

  @override
  String get ratingNoThanks => 'No, grazie';

  @override
  String get ratingRateNow => 'Valuta ora!';

  @override
  String get remainingExpressions => 'Rimanenti';

  @override
  String get removedFromFavorites => 'Rimosso dai preferiti';

  @override
  String get resetDefaults => 'Ripristina impostazioni predefinite';

  @override
  String get restorePurchases => 'Ripristina acquisti';

  @override
  String get result => 'Risultato';

  @override
  String get searchHistory => 'Cerca nella cronologia...';

  @override
  String get seeResults => 'Vedi risultati';

  @override
  String get settings => 'Impostazioni';

  @override
  String get settingsTitle => 'Impostazioni';

  @override
  String get settings_mode => 'Modalità';

  @override
  String get shareFile => 'Condividi file';

  @override
  String get shareFileMessage => 'Ti sto inviando questo file.';

  @override
  String get simple_mode => 'Modalità semplice';

  @override
  String get skip => 'Salta';

  @override
  String get socialProof => 'Utilizzato da migliaia di studenti';

  @override
  String get steps => 'Passaggi di risoluzione';

  @override
  String get supportDeveloper => 'Supporta lo sviluppatore';

  @override
  String get swapExpressions => 'Scambia espressioni';

  @override
  String get t_f => 'V/F';

  @override
  String get tautology => 'Tautologia ✅';

  @override
  String get tautology_description =>
      'Una tautologia è una proposizione o formula logica che è sempre vera, indipendentemente dai valori di verità dei suoi componenti. In altre parole, è un\'espressione che è valida sotto qualsiasi interpretazione o assegnazione di valori di verità alle sue variabili.';

  @override
  String get truthValues => 'Valori di verità';

  @override
  String get tutorials => 'Tutorial';

  @override
  String get type => 'Tipo';

  @override
  String get unlimitedPremiumOps => 'Operatori premium illimitati';

  @override
  String get unlockFullLibrary => 'Sblocca la libreria completa!';

  @override
  String get unlockLibraryTitle => '🎯 Sblocca la libreria completa!';

  @override
  String get upgradePro => 'Passa a Pro';

  @override
  String get validationMissingOperand => 'Operando mancante';

  @override
  String get validationMissingOperator => 'Operatore mancante tra le variabili';

  @override
  String get validationTrailingOp => 'Espressione incompleta';

  @override
  String get validationUnmatched => 'Parentesi non chiuse';

  @override
  String get validationValid => 'Pronta per la valutazione';

  @override
  String get videoFABLabel => 'Guarda video';

  @override
  String get videoFABTooltip => 'Spiegazione video';

  @override
  String get videoScreenDescription =>
      'Questo video spiega la risoluzione passo dopo passo di questa espressione logica.';

  @override
  String get videoScreenTitle => 'Spiegazione Video';

  @override
  String get watchVideoFree => 'Guarda Video (Gratis)';

  @override
  String get whatTypeIsThis => 'Che tipo è questa espressione?';

  @override
  String get wrongAnswer => 'Sbagliato. Continua a provare!';

  @override
  String get yourStats => 'Le tue statistiche';

  @override
  String get youtubeChannel => 'Canale YouTube';

  @override
  String get shareExpression => 'Condividi espressione';

  @override
  String get instagramFollow => 'Segui lo sviluppatore';

  @override
  String get argumentValidator => 'Validatore di Argomenti';

  @override
  String get premise => 'Premessa';

  @override
  String get addPremise => 'Aggiungi premessa';

  @override
  String get removePremise => 'Rimuovi';

  @override
  String get conclusionLabel => 'Conclusione';

  @override
  String get validateArgument => 'Valida argomento';

  @override
  String get validArgument => 'Argomento valido ✅';

  @override
  String get invalidArgument => 'Argomento non valido ❌';

  @override
  String get validArgumentDesc =>
      'In tutte le combinazioni in cui le premesse sono vere, anche la conclusione è vera. L\'argomento è logicamente valido.';

  @override
  String get invalidArgumentDesc =>
      'Esiste almeno una combinazione in cui tutte le premesse sono vere ma la conclusione è falsa.';

  @override
  String get counterexamples => 'Controesempi';

  @override
  String get argumentHint => 'Inserisci un\'espressione logica';

  @override
  String get karnaughTab => 'Karnaugh';

  @override
  String get karnaughTitle => 'Mappa di Karnaugh';

  @override
  String get karnaughDescription =>
      'Raggruppa le celle adiacenti in potenze di 2 per ottenere l\'espressione booleana minima della funzione.';

  @override
  String get karnaughUnsupportedVars => 'Disponibile per 2-5 variabili';

  @override
  String get karnaughUnsupportedVarsDesc =>
      'La mappa di Karnaugh è mostrata per espressioni da 2 a 5 variabili (senza costanti).';

  @override
  String get karnaughAdGate =>
      'Guarda un breve video per sbloccare la mappa di Karnaugh di questa espressione.';

  @override
  String get karnaughSopDescription =>
      'SOP: raggruppa gli 1 (somma di prodotti)';

  @override
  String get karnaughPosDescription =>
      'POS: raggruppa gli 0 (prodotto di somme)';

  @override
  String get karnaughMinimizedExpression => 'Espressione minimizzata';

  @override
  String get karnaughGroupsTitle => 'Gruppi';

  @override
  String karnaughGroupCells(int count) {
    return '$count celle';
  }

  @override
  String get karnaughConstant =>
      'La funzione è costante: non ci sono gruppi da formare.';

  @override
  String get simplificationTab => 'Semplifica';

  @override
  String get simplificationTitle => 'Semplificazione passo a passo';

  @override
  String get simplificationDescription =>
      'Applica le leggi dell\'algebra proposizionale per ridurre l\'espressione a una forma più semplice. Commutatività e associatività sono applicate implicitamente.';

  @override
  String get simplificationAdGate =>
      'Guarda un breve video per sbloccare la semplificazione passo a passo di questa espressione.';

  @override
  String get simplificationOriginal => 'Espressione originale';

  @override
  String get simplificationResult => 'Risultato';

  @override
  String get simplificationAlreadySimple =>
      'L\'espressione è già nella sua forma più semplice.';

  @override
  String simplificationStepCount(int count) {
    return '$count passaggi';
  }

  @override
  String get lawConditional => 'Legge del condizionale';

  @override
  String get lawBiconditional => 'Legge del bicondizionale';

  @override
  String get lawConverse => 'Implicazione inversa';

  @override
  String get lawXorDefinition => 'Definizione di XOR';

  @override
  String get lawNandDefinition => 'Definizione di NAND';

  @override
  String get lawNorDefinition => 'Definizione di NOR';

  @override
  String get lawNegatedConditional => 'Negazione del condizionale';

  @override
  String get lawNegatedConverse => 'Negazione dell\'implicazione inversa';

  @override
  String get lawNegatedBiconditional => 'Negazione del bicondizionale';

  @override
  String get lawTautologyOperator => 'Operatore tautologia';

  @override
  String get lawContradictionOperator => 'Operatore contraddizione';

  @override
  String get lawDoubleNegation => 'Doppia negazione';

  @override
  String get lawDeMorgan => 'Legge di De Morgan';

  @override
  String get lawNegationOfConstant => 'Negazione di una costante';

  @override
  String get lawIdempotence => 'Idempotenza';

  @override
  String get lawIdentity => 'Identità';

  @override
  String get lawDomination => 'Dominazione';

  @override
  String get lawComplement => 'Complemento';

  @override
  String get lawAbsorption => 'Assorbimento';

  @override
  String get lawFactorization => 'Distributività (raccoglimento)';

  @override
  String get instagramPromoTitle => 'Seguimi su Instagram!';

  @override
  String get instagramPromoButton => 'Segui su Instagram';

  @override
  String get instagramPromoLater => 'Forse più tardi';

  @override
  String get a11yBackspace => 'Cancella';

  @override
  String get a11yToggleCase => 'Maiuscole/minuscole';

  @override
  String get a11yEvaluate => 'Calcola';

  @override
  String a11yKarnaughMap(int count) {
    return 'Mappa di Karnaugh con $count gruppi';
  }

  @override
  String a11yKarnaughGroup(int number, String term, int count) {
    return 'Gruppo $number: $term, $count celle';
  }

  @override
  String get example => 'Esempio';

  @override
  String get hapticFeedback => 'Feedback aptico';

  @override
  String get classifyMode => 'Classifica';

  @override
  String get fillTableMode => 'Completa la tabella';

  @override
  String get practiceType => 'Tipo di pratica';

  @override
  String get fillTableInstruction =>
      'Tocca il valore di verità dell\'ultima colonna in ogni riga.';

  @override
  String get verifyAnswers => 'Verifica';

  @override
  String get tablesCompleted => 'Tabelle';

  @override
  String get accuracy => 'Precisione';

  @override
  String cellsCorrectOfTotal(int correct, int total) {
    return '$correct/$total celle corrette';
  }

  @override
  String get proKarnaughBenefit => 'Mappe di Karnaugh senza pubblicità';

  @override
  String get proSimplificationBenefit =>
      'Semplificazione passo passo istantanea';

  @override
  String get proNormalFormsBenefit => 'Forme normali (FND/FNC) istantanee';

  @override
  String get tableToExpression => 'Dalla tabella all\'espressione';

  @override
  String get tableToExpressionInstruction =>
      'Segna le righe in cui la funzione vale 1 e ottieni la sua espressione minima.';

  @override
  String get mintermListHint => 'Es: 0, 1, 4, 5';

  @override
  String get openInCalculator => 'Apri nella calcolatrice';

  @override
  String get variableCount => 'Variabili';

  @override
  String get numberSystems => 'Sistemi di numerazione';

  @override
  String get nbConvertTab => 'Converti';

  @override
  String get nbOperateTab => 'Calcola';

  @override
  String get nbBaseBinary => 'Binario';

  @override
  String get nbBaseOctal => 'Ottale';

  @override
  String get nbBaseDecimal => 'Decimale';

  @override
  String get nbBaseHex => 'Esadecimale';

  @override
  String nbNumberIn(String base) {
    return 'Numero in $base';
  }

  @override
  String get nbProcedure => 'Procedimento';

  @override
  String nbToDecimal(String base, String radix) {
    return '$base → decimale (potenze di $radix)';
  }

  @override
  String nbFromDecimal(String base, String radix) {
    return 'Decimale → $base (divisioni per $radix)';
  }

  @override
  String get nbTwosComplement => 'Complemento a 2';

  @override
  String nbBitsCount(String count) {
    return '$count bit';
  }

  @override
  String nbTwosNegative(String value) {
    return 'Si invertono i bit di $value e si somma 1.';
  }

  @override
  String get nbTwosPositive => 'Positivo: il bit di segno è 0.';

  @override
  String nbTwosOutOfRange(String bits, String min, String max) {
    return 'Non sta in $bits bit (intervallo da $min a $max).';
  }

  @override
  String get nbFirstNumber => 'Primo numero';

  @override
  String get nbSecondNumber => 'Secondo numero';

  @override
  String get nbShiftPositions => 'Posizioni (decimale)';

  @override
  String nbRemainder(String value) {
    return 'Resto: $value';
  }

  @override
  String get nbBitwise => 'Bit a bit';

  @override
  String nbCopyValue(String base) {
    return 'Copia $base';
  }

  @override
  String nbValueCopied(String base) {
    return '$base copiato';
  }

  @override
  String nbDivisionLine(
    String dividend,
    String radix,
    String quotient,
    String remainder,
  ) {
    return '$dividend ÷ $radix = $quotient   resto $remainder';
  }

  @override
  String nbRemaindersUp(String digits) {
    return 'Resti dal basso verso l\'alto: $digits';
  }

  @override
  String get nbOpAdd => 'Addizione';

  @override
  String get nbOpSubtract => 'Sottrazione';

  @override
  String get nbOpMultiply => 'Moltiplicazione';

  @override
  String get nbOpDivide => 'Divisione intera';

  @override
  String nbOpBitwise(String name) {
    return '$name bit a bit';
  }

  @override
  String get nbOpShiftLeft => 'Scorrimento a sinistra';

  @override
  String get nbOpShiftRight => 'Scorrimento a destra';

  @override
  String get nbShare => 'Condividi';

  @override
  String get nbErrorEmptyNumber => 'Inserisci un numero.';

  @override
  String nbErrorInvalidDigit(String digit) {
    return '“$digit” non è una cifra valida in questa base.';
  }

  @override
  String get nbErrorBitwiseNegative =>
      'Le operazioni bit a bit usano numeri non negativi.';

  @override
  String get nbErrorDivisionByZero => 'Non si può dividere per zero.';

  @override
  String get nbErrorShiftTooLarge => 'Scorrimento troppo grande.';

  @override
  String get circuitTab => 'Circuito';

  @override
  String get circuitTitle => 'Circuito logico';

  @override
  String get circuitCommon => 'Standard';

  @override
  String get circuitNandOnly => 'Solo NAND';

  @override
  String get circuitNorOnly => 'Solo NOR';

  @override
  String get circuitSimplified => 'Semplificato';

  @override
  String get circuitOriginal => 'Originale';

  @override
  String get circuitCommonSimplifiedDesc =>
      'Somma di prodotti minima con AND, OR e NOT.';

  @override
  String get circuitCommonOriginalDesc =>
      'Segue la struttura dell\'espressione come l\'hai scritta.';

  @override
  String get circuitNandDesc =>
      'Forma NAND–NAND: la somma di prodotti minima con un solo tipo di porta.';

  @override
  String get circuitNorDesc =>
      'Forma NOR–NOR: il prodotto di somme minimo con un solo tipo di porta.';

  @override
  String get circuitNandOriginalDesc =>
      'L\'espressione originale costruita solo con porte NAND.';

  @override
  String get circuitNorOriginalDesc =>
      'L\'espressione originale costruita solo con porte NOR.';

  @override
  String get circuitNoMinimal =>
      'La versione semplificata è disponibile da 2 a 5 variabili.';

  @override
  String get circuitZoomHint =>
      'Pizzica per lo zoom. Tocca un ingresso per cambiarne il valore.';

  @override
  String get circuitGates => 'Porte';

  @override
  String get circuitGateInputs => 'Ingressi delle porte';

  @override
  String get circuitOutput => 'Uscita';

  @override
  String get circuitSwitches => 'Interruttori';

  @override
  String get circuitAdGate =>
      'Guarda un breve video per sbloccare il circuito logico di questa espressione.';

  @override
  String get simTitle => 'Simulatore di circuiti';

  @override
  String get simPartSwitch => 'Interruttore';

  @override
  String get simPartLed => 'LED';

  @override
  String get simPartConstant => 'Costante';

  @override
  String simPartGate(String name) {
    return 'Porta $name';
  }

  @override
  String simAddPart(String name) {
    return 'Aggiungi $name';
  }

  @override
  String get simEmpty =>
      'Aggiungi interruttori, porte e un LED dalla barra in basso per iniziare.';

  @override
  String get simWireHint => 'Tocca l\'ingresso a cui vuoi collegare il filo.';

  @override
  String get simHowTo => 'Come si usa';

  @override
  String get simHowToTitle => 'Come usare il simulatore';

  @override
  String get simHowToBody =>
      '• Aggiungi pezzi dalla barra in basso.\n• Trascina un pezzo per spostarlo.\n• Tocca l\'uscita di un pezzo (a destra) e poi un ingresso (a sinistra) per collegarli.\n• Tocca un ingresso collegato per staccarne il filo.\n• Tocca un interruttore per cambiarne il valore.\n• Tieni premuto un pezzo per cambiarne gli ingressi o eliminarlo.\n• Pizzica per lo zoom e trascina lo sfondo per spostarti.\n\nLa lavagna viene salvata automaticamente.';

  @override
  String get simGotIt => 'Capito';

  @override
  String get simClearBoard => 'Svuota lavagna';

  @override
  String get simClearTitle => 'Svuotare la lavagna?';

  @override
  String get simClearBody => 'Verranno rimossi tutti i pezzi.';

  @override
  String get simClear => 'Svuota';

  @override
  String get simInputs => 'Ingressi';

  @override
  String get simRemoveConnections => 'Rimuovi i collegamenti';

  @override
  String get simDeletePart => 'Elimina pezzo';

  @override
  String get simReplaceTitle => 'Sostituire la lavagna?';

  @override
  String get simReplaceBody =>
      'Il simulatore ha un circuito salvato. Se carichi quello nuovo, andrà perso.';

  @override
  String get simKeep => 'Mantieni';

  @override
  String get simReplace => 'Sostituisci';

  @override
  String get simOpenInSimulator => 'Apri nel simulatore';

  @override
  String get ttxCycleHint =>
      'Tocca una cella di uscita per passare tra 0, 1 e X. X («indifferente») viene raggruppata solo se accorcia l\'espressione.';

  @override
  String get ttxOutputs => 'Uscite';

  @override
  String get ttxAddOutput => 'Aggiungi uscita';

  @override
  String ttxRemoveOutput(String name) {
    return 'Rimuovi l\'uscita $name';
  }

  @override
  String get ttxAllOutputs => 'Tutte le uscite';

  @override
  String get shareImage => 'Condividi immagine';

  @override
  String get shareImageError => 'Impossibile condividere l\'immagine.';

  @override
  String get theoryLogicGate => 'Porta logica';
}
