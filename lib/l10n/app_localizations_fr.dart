// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get about => 'À propos';

  @override
  String get adNotAvailable =>
      'Vidéo non disponible. Réessayez plus tard ou passez à Pro.';

  @override
  String get addedToFavorites => 'Ajouté aux favoris';

  @override
  String get advanced_mode => 'Mode avancé';

  @override
  String get all => 'Tous';

  @override
  String get appName => 'Tables de Vérité';

  @override
  String get appearance => 'Apparence';

  @override
  String get ascending => 'Ascendant';

  @override
  String get becomePro => 'Devenez Pro !';

  @override
  String get bestStreak => 'Meilleure série';

  @override
  String get buyPro => 'Acheter';

  @override
  String get calculationHistory => 'Historique des calculs';

  @override
  String get cancel => 'Annuler';

  @override
  String get checkEquivalence => 'Vérifier l\'Équivalence';

  @override
  String get chooseDifficulty => 'Choisissez la difficulté';

  @override
  String get clear_all => 'Tout effacer';

  @override
  String get close => 'Fermer';

  @override
  String get cnfDescription =>
      'ET des maxtermes : un terme OU pour chaque ligne où le résultat est 0.';

  @override
  String get cnfTautology =>
      'Pas de FNC — l\'expression est une tautologie (toujours vraie).';

  @override
  String get cnfTitle => 'Forme Normale Conjonctive (FNC)';

  @override
  String get comparisonTable => 'Tableau Comparatif';

  @override
  String get confirmReset => 'Confirmer la réinitialisation';

  @override
  String get confirmResetDesc =>
      'Êtes-vous sûr de vouloir réinitialiser tous les paramètres par défaut ?';

  @override
  String get contingency => 'Contingence ⚠️';

  @override
  String get contingency_description =>
      'Une contingence fait référence à une proposition ou formule qui n\'est ni une tautologie ni une contradiction. En d\'autres termes, c\'est une expression qui peut être vraie ou fausse, selon les circonstances ou les valeurs de vérité de ses composants.';

  @override
  String get contradiction => 'Contradiction ❌';

  @override
  String get contradiction_description =>
      'Une contradiction est une proposition ou formule logique qui est toujours fausse, indépendamment des valeurs de vérité de ses composants. En d\'autres termes, c\'est une expression qui ne tient sous aucune interprétation ou attribution de valeurs de vérité à ses variables.';

  @override
  String get correctAnswer => 'Correct ! 🎉';

  @override
  String get correctAnswers => 'Correctes';

  @override
  String get darkMode => 'Mode sombre';

  @override
  String get descending => 'Descendant';

  @override
  String get dnfContradiction =>
      'Pas de FND — l\'expression est une contradiction (toujours fausse).';

  @override
  String get dnfDescription =>
      'OU des mintermes : un terme ET pour chaque ligne où le résultat est 1.';

  @override
  String get dnfTitle => 'Forme Normale Disjonctive (FND)';

  @override
  String get easy => 'Facile';

  @override
  String get easyDesc => 'Expressions simples avec 1-2 variables';

  @override
  String get emptyExpression => 'Veuillez saisir une expression logique';

  @override
  String get equivalenceChecker => 'Vérificateur d\'Équivalence';

  @override
  String get equivalenceError => 'Erreur d\'Évaluation';

  @override
  String get equivalentDescription =>
      'Les deux expressions produisent les mêmes valeurs de vérité pour toutes les combinaisons possibles.';

  @override
  String get expression => 'Expression';

  @override
  String get expressionA => 'Expression A';

  @override
  String get expressionB => 'Expression B';

  @override
  String get expressionLibrary => 'Bibliothèque d\'expressions';

  @override
  String get expressionsEquivalent => 'Équivalentes ✅';

  @override
  String get expressionsNotEquivalent => 'Non Équivalentes ❌';

  @override
  String expressionsRemaining(int count) {
    return '$count expressions supplémentaires restantes';
  }

  @override
  String get favorites => 'Favoris';

  @override
  String get fileOptions => 'Options de fichier';

  @override
  String get fullFeatureAccess => 'Accès complet à toutes les fonctionnalités';

  @override
  String get fullLibraryAccess =>
      'Accès complet à la bibliothèque d\'expressions';

  @override
  String get fullTable => 'Table complète';

  @override
  String get getStarted => 'Commencer!';

  @override
  String get hard => 'Difficile';

  @override
  String get hardDesc => 'Expressions complexes avec 3-4 variables';

  @override
  String get history => 'Historique';

  @override
  String get language => 'Langue';

  @override
  String get later => 'Plus tard';

  @override
  String get libraryUnlocked => '🎉 Bibliothèque complète débloquée !';

  @override
  String get maxterms => 'maxtermes';

  @override
  String get medium => 'Moyen';

  @override
  String get mediumDesc => 'Expressions composées avec 2-3 variables';

  @override
  String get mintermOrder => 'Ordre des mintermes';

  @override
  String get minterms => 'mintermes';

  @override
  String get moreExpressions => 'expressions supplémentaires';

  @override
  String get more_info => 'Plus d\'informations';

  @override
  String get next => 'Suivant';

  @override
  String get noAds => 'Sans publicités';

  @override
  String get noFavorites => 'Pas de favoris';

  @override
  String get noPurchasesFound => 'Aucun achat précédent trouvé';

  @override
  String get no_history => 'Aucun historique';

  @override
  String get normalForms => 'Formes Normales';

  @override
  String get normalFormsAdGate =>
      'Regardez une courte vidéo pour débloquer les Formes Normales de cette expression.';

  @override
  String get normalFormsDescription =>
      'Convertissez l\'expression en Forme Normale Disjonctive (FND) et Forme Normale Conjonctive (FNC) à partir de la table de vérité.';

  @override
  String get normalFormsProHint =>
      'Passez à Pro pour voir les Formes Normales instantanément sans publicités.';

  @override
  String get normalFormsTitle => 'Formes Normales';

  @override
  String normalFormsTooManyVars(Object max) {
    return 'Trop de variables (max $max)';
  }

  @override
  String get normalFormsTooManyVarsDesc =>
      'La conversion en formes normales est limitée aux expressions avec jusqu\'à 5 variables pour garder la sortie lisible.';

  @override
  String notEquivalentDescription(Object differing, Object pct, Object total) {
    return 'Elles diffèrent dans $differing sur $total lignes ($pct% correspondent).';
  }

  @override
  String get numberOfPropositions => 'Nombre de propositions';

  @override
  String get numberOfRows => 'Nombre de lignes';

  @override
  String rowCountTitle(int rows) {
    return 'Pourquoi y a-t-il $rows lignes ?';
  }

  @override
  String rowCountExplanation(int vars) {
    return 'Chaque proposition a 2 valeurs possibles (V ou F). Avec $vars propositions, il y a 2 puissance $vars combinaisons : une pour chaque ligne.';
  }

  @override
  String get ok => 'OK';

  @override
  String get onboardingDesc1 =>
      'Utilisez le clavier pour saisir toute expression logique avec des variables et des opérateurs';

  @override
  String get onboardingDesc2 =>
      'Visualisez chaque étape de la résolution et la table de vérité complète';

  @override
  String get onboardingDesc3 =>
      'Générez des PDF professionnels et partagez vos résultats facilement';

  @override
  String get onboardingTitle1 => 'Écrivez votre expression';

  @override
  String get onboardingTitle2 => 'Solution étape par étape';

  @override
  String get onboardingTitle3 => 'Exportez et partagez';

  @override
  String get oneTimePurchase => 'Achat unique';

  @override
  String get only_tutorials => 'Afficher uniquement les tutoriels';

  @override
  String get openFile => 'Ouvrir le fichier';

  @override
  String get pdfFilename => 'table_verite';

  @override
  String get playAgain => 'Rejouer';

  @override
  String get practiceMode => 'Mode Entraînement';

  @override
  String get preferences => 'Préférences';

  @override
  String get premiumOperator => 'Opérateur Premium';

  @override
  String get premiumOperatorMessage =>
      'Cet opérateur avancé nécessite de regarder une vidéo ou de passer à Pro pour un accès illimité.';

  @override
  String get premiumOperatorsAccess => 'Accès à tous les opérateurs premium';

  @override
  String get premiumSupport => 'Support Premium';

  @override
  String get privacyPolicy => 'Politique de confidentialité';

  @override
  String get proUpgradeHint =>
      'Passez à Pro pour une pratique illimitée avec tous les opérateurs et sans publicités !';

  @override
  String get propositions => 'Propositions';

  @override
  String get purchaseError => 'Échec de l\'achat. Veuillez réessayer.';

  @override
  String get question => 'Question';

  @override
  String get quizResults => 'Résultats du quiz';

  @override
  String get quizzesPlayed => 'Joués';

  @override
  String get rateTheApp => 'Noter l\'application';

  @override
  String get ratingDialogMessage =>
      'Votre avis est très important pour nous ! Si vous avez aimé Tables de Vérité, nous aimerions que vous nous laissiez une note de 5 étoiles ⭐';

  @override
  String get ratingDialogTitle => 'Vous aimez l\'application ?';

  @override
  String get ratingLater => 'Plus tard';

  @override
  String get ratingNoThanks => 'Non, merci';

  @override
  String get ratingRateNow => 'Noter maintenant !';

  @override
  String get remainingExpressions => 'Restant';

  @override
  String get removedFromFavorites => 'Retiré des favoris';

  @override
  String get resetDefaults => 'Réinitialiser aux paramètres par défaut';

  @override
  String get restorePurchases => 'Restaurer les achats';

  @override
  String get result => 'Résultat';

  @override
  String get searchHistory => 'Rechercher dans l\'historique...';

  @override
  String get seeResults => 'Voir les résultats';

  @override
  String get settings => 'Paramètres';

  @override
  String get settingsTitle => 'Paramètres';

  @override
  String get settings_mode => 'Mode';

  @override
  String get shareFile => 'Partager le fichier';

  @override
  String get shareFileMessage => 'Je partage ce fichier avec vous.';

  @override
  String get simple_mode => 'Mode simple';

  @override
  String get skip => 'Passer';

  @override
  String get socialProof => 'Utilisé par des milliers d\'étudiants';

  @override
  String get steps => 'Étapes de résolution';

  @override
  String get supportDeveloper => 'Soutenez le développeur';

  @override
  String get swapExpressions => 'Échanger les expressions';

  @override
  String get t_f => 'V/F';

  @override
  String get tautology => 'Tautologie ✅';

  @override
  String get tautology_description =>
      'Une tautologie est une proposition ou formule logique qui est toujours vraie, indépendamment des valeurs de vérité de ses composants. En d\'autres termes, c\'est une expression qui tient sous toute interprétation ou attribution de valeurs de vérité à ses variables.';

  @override
  String get truthValues => 'Valeurs de vérité';

  @override
  String get tutorials => 'Tutoriels';

  @override
  String get type => 'Type';

  @override
  String get unlimitedPremiumOps => 'Opérateurs premium illimités';

  @override
  String get unlockFullLibrary => 'Débloquez la bibliothèque complète !';

  @override
  String get unlockLibraryTitle => '🎯 Débloquez la bibliothèque complète !';

  @override
  String get upgradePro => 'Passer à Pro';

  @override
  String get validationMissingOperand => 'Opérande manquant';

  @override
  String get validationMissingOperator =>
      'Opérateur manquant entre les variables';

  @override
  String get validationTrailingOp => 'Expression incomplète';

  @override
  String get validationUnmatched => 'Parenthèses non fermées';

  @override
  String get validationValid => 'Prêt à évaluer';

  @override
  String get videoFABLabel => 'Voir la vidéo';

  @override
  String get videoFABTooltip => 'Explication vidéo';

  @override
  String get videoScreenDescription =>
      'Cette vidéo explique étape par étape la résolution de cette expression logique.';

  @override
  String get videoScreenTitle => 'Explication vidéo';

  @override
  String get watchVideoFree => 'Voir la vidéo (Gratuit)';

  @override
  String get whatTypeIsThis => 'Quel type est cette expression ?';

  @override
  String get wrongAnswer => 'Incorrect. Continuez !';

  @override
  String get yourStats => 'Vos statistiques';

  @override
  String get youtubeChannel => 'Chaîne YouTube';

  @override
  String get shareExpression => 'Partager l\'expression';

  @override
  String get instagramFollow => 'Suivre le développeur';

  @override
  String get argumentValidator => 'Validateur d\'Arguments';

  @override
  String get premise => 'Prémisse';

  @override
  String get addPremise => 'Ajouter une prémisse';

  @override
  String get removePremise => 'Supprimer';

  @override
  String get conclusionLabel => 'Conclusion';

  @override
  String get validateArgument => 'Valider l\'argument';

  @override
  String get validArgument => 'Argument valide ✅';

  @override
  String get invalidArgument => 'Argument invalide ❌';

  @override
  String get validArgumentDesc =>
      'Dans toutes les combinaisons où les prémisses sont vraies, la conclusion l\'est aussi. L\'argument est logiquement valide.';

  @override
  String get invalidArgumentDesc =>
      'Il existe au moins une combinaison où toutes les prémisses sont vraies mais la conclusion est fausse.';

  @override
  String get counterexamples => 'Contre-exemples';

  @override
  String get argumentHint => 'Entrez une expression logique';

  @override
  String get karnaughTab => 'Karnaugh';

  @override
  String get karnaughTitle => 'Tableau de Karnaugh';

  @override
  String get karnaughDescription =>
      'Regroupez les cellules adjacentes en puissances de 2 pour obtenir l\'expression booléenne minimale de la fonction.';

  @override
  String get karnaughUnsupportedVars => 'Disponible pour 2 à 5 variables';

  @override
  String get karnaughUnsupportedVarsDesc =>
      'Le tableau de Karnaugh est affiché pour les expressions de 2 à 5 variables (sans constantes).';

  @override
  String get karnaughAdGate =>
      'Regardez une courte vidéo pour débloquer le tableau de Karnaugh de cette expression.';

  @override
  String get karnaughSopDescription =>
      'SOP : regroupe les 1 (somme de produits)';

  @override
  String get karnaughPosDescription =>
      'POS : regroupe les 0 (produit de sommes)';

  @override
  String get karnaughMinimizedExpression => 'Expression minimisée';

  @override
  String get karnaughGroupsTitle => 'Groupes';

  @override
  String karnaughGroupCells(int count) {
    return '$count cellules';
  }

  @override
  String get karnaughConstant =>
      'La fonction est constante : aucun groupe à former.';

  @override
  String get simplificationTab => 'Simplifier';

  @override
  String get simplificationTitle => 'Simplification étape par étape';

  @override
  String get simplificationDescription =>
      'Applique les lois de l\'algèbre propositionnelle pour réduire l\'expression à une forme plus simple. La commutativité et l\'associativité sont appliquées implicitement.';

  @override
  String get simplificationAdGate =>
      'Regardez une courte vidéo pour débloquer la simplification étape par étape de cette expression.';

  @override
  String get simplificationOriginal => 'Expression originale';

  @override
  String get simplificationResult => 'Résultat';

  @override
  String get simplificationAlreadySimple =>
      'L\'expression est déjà sous sa forme la plus simple.';

  @override
  String simplificationStepCount(int count) {
    return '$count étapes';
  }

  @override
  String get lawConditional => 'Loi du conditionnel';

  @override
  String get lawBiconditional => 'Loi du biconditionnel';

  @override
  String get lawConverse => 'Implication réciproque';

  @override
  String get lawXorDefinition => 'Définition du XOR';

  @override
  String get lawNandDefinition => 'Définition du NAND';

  @override
  String get lawNorDefinition => 'Définition du NOR';

  @override
  String get lawNegatedConditional => 'Négation du conditionnel';

  @override
  String get lawNegatedConverse => 'Négation de la réciproque';

  @override
  String get lawNegatedBiconditional => 'Négation du biconditionnel';

  @override
  String get lawTautologyOperator => 'Opérateur tautologie';

  @override
  String get lawContradictionOperator => 'Opérateur contradiction';

  @override
  String get lawDoubleNegation => 'Double négation';

  @override
  String get lawDeMorgan => 'Loi de De Morgan';

  @override
  String get lawNegationOfConstant => 'Négation d\'une constante';

  @override
  String get lawIdempotence => 'Idempotence';

  @override
  String get lawIdentity => 'Identité';

  @override
  String get lawDomination => 'Domination';

  @override
  String get lawComplement => 'Complément';

  @override
  String get lawAbsorption => 'Absorption';

  @override
  String get lawFactorization => 'Distributivité (factorisation)';

  @override
  String get instagramPromoTitle => 'Suivez-moi sur Instagram !';

  @override
  String get instagramPromoButton => 'Suivre sur Instagram';

  @override
  String get instagramPromoLater => 'Peut-être plus tard';

  @override
  String get a11yBackspace => 'Supprimer';

  @override
  String get a11yToggleCase => 'Majuscules/minuscules';

  @override
  String get a11yEvaluate => 'Calculer';

  @override
  String a11yKarnaughMap(int count) {
    return 'Carte de Karnaugh avec $count groupes';
  }

  @override
  String a11yKarnaughGroup(int number, String term, int count) {
    return 'Groupe $number : $term, $count cellules';
  }

  @override
  String get example => 'Exemple';

  @override
  String get hapticFeedback => 'Retour haptique';

  @override
  String get classifyMode => 'Classifier';

  @override
  String get fillTableMode => 'Compléter le tableau';

  @override
  String get practiceType => 'Type d\'entraînement';

  @override
  String get fillTableInstruction =>
      'Touchez la valeur de vérité de la dernière colonne sur chaque ligne.';

  @override
  String get verifyAnswers => 'Vérifier';

  @override
  String get tablesCompleted => 'Tableaux';

  @override
  String get accuracy => 'Précision';

  @override
  String cellsCorrectOfTotal(int correct, int total) {
    return '$correct/$total cellules correctes';
  }

  @override
  String get proKarnaughBenefit => 'Tableaux de Karnaugh sans publicité';

  @override
  String get proSimplificationBenefit => 'Simplification pas à pas instantanée';

  @override
  String get proNormalFormsBenefit =>
      'Formes normales (FND/FNC) instantanément';

  @override
  String get tableToExpression => 'Du tableau à l\'expression';

  @override
  String get tableToExpressionInstruction =>
      'Cochez les lignes où la fonction vaut 1 pour obtenir son expression minimale.';

  @override
  String get mintermListHint => 'Ex : 0, 1, 4, 5';

  @override
  String get openInCalculator => 'Ouvrir dans la calculatrice';

  @override
  String get variableCount => 'Variables';

  @override
  String get numberSystems => 'Systèmes de numération';

  @override
  String get nbConvertTab => 'Convertir';

  @override
  String get nbOperateTab => 'Calculer';

  @override
  String get nbBaseBinary => 'Binaire';

  @override
  String get nbBaseOctal => 'Octal';

  @override
  String get nbBaseDecimal => 'Décimal';

  @override
  String get nbBaseHex => 'Hexadécimal';

  @override
  String nbNumberIn(String base) {
    return 'Nombre en $base';
  }

  @override
  String get nbProcedure => 'Méthode';

  @override
  String nbToDecimal(String base, String radix) {
    return '$base → décimal (puissances de $radix)';
  }

  @override
  String nbFromDecimal(String base, String radix) {
    return 'Décimal → $base (divisions par $radix)';
  }

  @override
  String get nbTwosComplement => 'Complément à 2';

  @override
  String nbBitsCount(String count) {
    return '$count bits';
  }

  @override
  String nbTwosNegative(String value) {
    return 'On inverse les bits de $value et on ajoute 1.';
  }

  @override
  String get nbTwosPositive => 'Positif : le bit de signe vaut 0.';

  @override
  String nbTwosOutOfRange(String bits, String min, String max) {
    return 'Ne tient pas sur $bits bits (plage de $min à $max).';
  }

  @override
  String get nbFirstNumber => 'Premier nombre';

  @override
  String get nbSecondNumber => 'Second nombre';

  @override
  String get nbShiftPositions => 'Positions (décimal)';

  @override
  String nbRemainder(String value) {
    return 'Reste : $value';
  }

  @override
  String get nbBitwise => 'Bit à bit';

  @override
  String nbCopyValue(String base) {
    return 'Copier $base';
  }

  @override
  String nbValueCopied(String base) {
    return '$base copié';
  }

  @override
  String nbDivisionLine(
    String dividend,
    String radix,
    String quotient,
    String remainder,
  ) {
    return '$dividend ÷ $radix = $quotient   reste $remainder';
  }

  @override
  String nbRemaindersUp(String digits) {
    return 'Restes de bas en haut : $digits';
  }

  @override
  String get nbOpAdd => 'Addition';

  @override
  String get nbOpSubtract => 'Soustraction';

  @override
  String get nbOpMultiply => 'Multiplication';

  @override
  String get nbOpDivide => 'Division entière';

  @override
  String nbOpBitwise(String name) {
    return '$name bit à bit';
  }

  @override
  String get nbOpShiftLeft => 'Décalage à gauche';

  @override
  String get nbOpShiftRight => 'Décalage à droite';

  @override
  String get nbShare => 'Partager';

  @override
  String get nbErrorEmptyNumber => 'Saisis un nombre.';

  @override
  String nbErrorInvalidDigit(String digit) {
    return '« $digit » n\'est pas un chiffre valide dans cette base.';
  }

  @override
  String get nbErrorBitwiseNegative =>
      'Les opérations bit à bit utilisent des nombres positifs ou nuls.';

  @override
  String get nbErrorDivisionByZero => 'Impossible de diviser par zéro.';

  @override
  String get nbErrorShiftTooLarge => 'Décalage trop grand.';

  @override
  String get circuitTab => 'Circuit';

  @override
  String get circuitTitle => 'Circuit logique';

  @override
  String get circuitCommon => 'Standard';

  @override
  String get circuitNandOnly => 'NAND seul';

  @override
  String get circuitNorOnly => 'NOR seul';

  @override
  String get circuitSimplified => 'Simplifié';

  @override
  String get circuitOriginal => 'Original';

  @override
  String get circuitCommonSimplifiedDesc =>
      'Somme de produits minimale avec AND, OR et NOT.';

  @override
  String get circuitCommonOriginalDesc =>
      'Suit la structure de l\'expression telle que tu l\'as écrite.';

  @override
  String get circuitNandDesc =>
      'Forme NAND–NAND : la somme de produits minimale avec un seul type de porte.';

  @override
  String get circuitNorDesc =>
      'Forme NOR–NOR : le produit de sommes minimal avec un seul type de porte.';

  @override
  String get circuitNandOriginalDesc =>
      'L\'expression d\'origine construite uniquement avec des portes NAND.';

  @override
  String get circuitNorOriginalDesc =>
      'L\'expression d\'origine construite uniquement avec des portes NOR.';

  @override
  String get circuitNoMinimal =>
      'La version simplifiée est disponible de 2 à 5 variables.';

  @override
  String get circuitZoomHint =>
      'Pince pour zoomer. Touche une entrée pour changer sa valeur.';

  @override
  String get circuitGates => 'Portes';

  @override
  String get circuitGateInputs => 'Entrées des portes';

  @override
  String get circuitOutput => 'Sortie';

  @override
  String get circuitSwitches => 'Interrupteurs';

  @override
  String get circuitAdGate =>
      'Regarde une courte vidéo pour débloquer le circuit logique de cette expression.';

  @override
  String get simTitle => 'Simulateur de circuits';

  @override
  String get simPartSwitch => 'Interrupteur';

  @override
  String get simPartLed => 'LED';

  @override
  String get simPartConstant => 'Constante';

  @override
  String simPartGate(String name) {
    return 'Porte $name';
  }

  @override
  String simAddPart(String name) {
    return 'Ajouter $name';
  }

  @override
  String get simEmpty =>
      'Ajoute des interrupteurs, des portes et une LED depuis la barre du bas pour commencer.';

  @override
  String get simWireHint =>
      'Touche l\'entrée à laquelle tu veux relier le fil.';

  @override
  String get simHowTo => 'Mode d\'emploi';

  @override
  String get simHowToTitle => 'Comment utiliser le simulateur';

  @override
  String get simHowToBody =>
      '• Ajoute des pièces depuis la barre du bas.\n• Fais glisser une pièce pour la déplacer.\n• Touche la sortie d\'une pièce (à droite) puis une entrée (à gauche) pour les relier.\n• Touche une entrée reliée pour détacher son fil.\n• Touche un interrupteur pour changer sa valeur.\n• Appuie longuement sur une pièce pour changer ses entrées ou la supprimer.\n• Pince pour zoomer et fais glisser le fond pour te déplacer.\n\nLe tableau est enregistré automatiquement.';

  @override
  String get simGotIt => 'Compris';

  @override
  String get simClearBoard => 'Vider le tableau';

  @override
  String get simClearTitle => 'Vider le tableau ?';

  @override
  String get simClearBody => 'Toutes les pièces seront supprimées.';

  @override
  String get simClear => 'Vider';

  @override
  String get simInputs => 'Entrées';

  @override
  String get simRemoveConnections => 'Retirer ses connexions';

  @override
  String get simDeletePart => 'Supprimer la pièce';

  @override
  String get simReplaceTitle => 'Remplacer le tableau ?';

  @override
  String get simReplaceBody =>
      'Le simulateur contient un circuit enregistré. Si tu charges le nouveau, il sera perdu.';

  @override
  String get simKeep => 'Garder';

  @override
  String get simReplace => 'Remplacer';

  @override
  String get simOpenInSimulator => 'Ouvrir dans le simulateur';

  @override
  String get ttxCycleHint =>
      'Touche une cellule de sortie pour passer entre 0, 1 et X. X (« indifférent ») n\'est regroupé que s\'il raccourcit l\'expression.';

  @override
  String get ttxOutputs => 'Sorties';

  @override
  String get ttxAddOutput => 'Ajouter une sortie';

  @override
  String ttxRemoveOutput(String name) {
    return 'Retirer la sortie $name';
  }

  @override
  String get ttxAllOutputs => 'Toutes les sorties';

  @override
  String get shareImage => 'Partager l\'image';

  @override
  String get shareImageError => 'Impossible de partager l\'image.';

  @override
  String get theoryLogicGate => 'Porte logique';
}
