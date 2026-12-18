// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get about => 'Sobre';

  @override
  String get adNotAvailable =>
      'Vídeo não disponível. Tente mais tarde ou atualize para Pro.';

  @override
  String get addedToFavorites => 'Adicionado aos favoritos';

  @override
  String get advanced_mode => 'Modo avançado';

  @override
  String get all => 'Todos';

  @override
  String get appName => 'Tabelas Verdade';

  @override
  String get appearance => 'Aparência';

  @override
  String get ascending => 'Ascendente';

  @override
  String get becomePro => 'Torne-se Pro!';

  @override
  String get bestStreak => 'Melhor sequência';

  @override
  String get buyPro => 'Adquirir';

  @override
  String get calculationHistory => 'Histórico de cálculos';

  @override
  String get cancel => 'Cancelar';

  @override
  String get checkEquivalence => 'Verificar Equivalência';

  @override
  String get chooseDifficulty => 'Escolha a dificuldade';

  @override
  String get clear_all => 'Limpar tudo';

  @override
  String get close => 'Fechar';

  @override
  String get cnfDescription =>
      'AND dos maxtermos: um termo OR para cada linha onde o resultado é 0.';

  @override
  String get cnfTautology =>
      'Não existe FNC — a expressão é uma tautologia (sempre verdadeira).';

  @override
  String get cnfTitle => 'Forma Normal Conjuntiva (FNC)';

  @override
  String get comparisonTable => 'Tabela Comparativa';

  @override
  String get confirmReset => 'Confirmar redefinição';

  @override
  String get confirmResetDesc =>
      'Tem certeza de que deseja redefinir todas as configurações para os padrões?';

  @override
  String get contingency => 'Contingência ⚠️';

  @override
  String get contingency_description =>
      'Uma contingência refere-se a uma proposição ou fórmula que não é nem uma tautologia nem uma contradição. Em outras palavras, é uma expressão que pode ser verdadeira ou falsa, dependendo das circunstâncias ou dos valores de verdade de seus componentes.';

  @override
  String get contradiction => 'Contradição ❌';

  @override
  String get contradiction_description =>
      'Uma contradição é uma proposição ou fórmula lógica que é sempre falsa, independentemente dos valores de verdade de seus componentes. Em outras palavras, é uma expressão que não se mantém sob nenhuma interpretação ou atribuição de valores de verdade às suas variáveis.';

  @override
  String get correctAnswer => 'Correto! 🎉';

  @override
  String get correctAnswers => 'Corretas';

  @override
  String get darkMode => 'Modo escuro';

  @override
  String get descending => 'Descendente';

  @override
  String get dnfContradiction =>
      'Não existe FND — a expressão é uma contradição (sempre falsa).';

  @override
  String get dnfDescription =>
      'OR dos mintermos: um termo AND para cada linha onde o resultado é 1.';

  @override
  String get dnfTitle => 'Forma Normal Disjuntiva (FND)';

  @override
  String get easy => 'Fácil';

  @override
  String get easyDesc => 'Expressões simples com 1-2 variáveis';

  @override
  String get emptyExpression => 'Por favor, insira uma expressão lógica';

  @override
  String get equivalenceChecker => 'Verificador de Equivalência';

  @override
  String get equivalenceError => 'Erro de Avaliação';

  @override
  String get equivalentDescription =>
      'Ambas as expressões produzem os mesmos valores de verdade para todas as combinações possíveis.';

  @override
  String get expression => 'Expressão';

  @override
  String get expressionA => 'Expressão A';

  @override
  String get expressionB => 'Expressão B';

  @override
  String get expressionLibrary => 'Biblioteca de expressões';

  @override
  String get expressionsEquivalent => 'Equivalentes ✅';

  @override
  String get expressionsNotEquivalent => 'Não Equivalentes ❌';

  @override
  String expressionsRemaining(int count) {
    return 'Restam $count expressões a mais';
  }

  @override
  String get favorites => 'Favoritos';

  @override
  String get fileOptions => 'Opções do arquivo';

  @override
  String get fullFeatureAccess => 'Acesso completo a todos os recursos';

  @override
  String get fullLibraryAccess => 'Acesso completo à biblioteca de expressões';

  @override
  String get fullTable => 'Tabela completa';

  @override
  String get getStarted => 'Começar!';

  @override
  String get hard => 'Difícil';

  @override
  String get hardDesc => 'Expressões complexas com 3-4 variáveis';

  @override
  String get history => 'Histórico';

  @override
  String get language => 'Idioma';

  @override
  String get later => 'Mais tarde';

  @override
  String get libraryUnlocked => '🎉 Biblioteca completa desbloqueada!';

  @override
  String get maxterms => 'maxtermos';

  @override
  String get medium => 'Médio';

  @override
  String get mediumDesc => 'Expressões compostas com 2-3 variáveis';

  @override
  String get mintermOrder => 'Ordem dos mintermos';

  @override
  String get minterms => 'mintermos';

  @override
  String get moreExpressions => 'expressões a mais';

  @override
  String get more_info => 'Mais informações';

  @override
  String get next => 'Próximo';

  @override
  String get noAds => 'Sem anúncios';

  @override
  String get noFavorites => 'Sem favoritos';

  @override
  String get noPurchasesFound => 'Nenhuma compra anterior encontrada';

  @override
  String get no_history => 'Sem histórico';

  @override
  String get normalForms => 'Formas Normais';

  @override
  String get normalFormsAdGate =>
      'Assista a um breve vídeo para desbloquear as Formas Normais desta expressão.';

  @override
  String get normalFormsDescription =>
      'Converta a expressão para sua Forma Normal Disjuntiva (FND) e Forma Normal Conjuntiva (FNC) usando a tabela verdade.';

  @override
  String get normalFormsProHint =>
      'Atualize para Pro para ver as Formas Normais instantaneamente sem anúncios.';

  @override
  String get normalFormsTitle => 'Formas Normais';

  @override
  String normalFormsTooManyVars(Object max) {
    return 'Muitas variáveis (máx $max)';
  }

  @override
  String get normalFormsTooManyVarsDesc =>
      'A conversão para formas normais é limitada a expressões com até 5 variáveis para manter a saída legível.';

  @override
  String notEquivalentDescription(Object differing, Object pct, Object total) {
    return 'Diferem em $differing de $total linhas ($pct% coincidem).';
  }

  @override
  String get numberOfPropositions => 'Número de proposições';

  @override
  String get numberOfRows => 'Número de linhas';

  @override
  String rowCountTitle(int rows) {
    return 'Por que há $rows linhas?';
  }

  @override
  String rowCountExplanation(int vars) {
    return 'Cada proposição tem 2 valores possíveis (V ou F). Com $vars proposições há 2 elevado a $vars combinações: uma para cada linha.';
  }

  @override
  String get ok => 'OK';

  @override
  String get onboardingDesc1 =>
      'Use o teclado para inserir qualquer expressão lógica com variáveis e operadores';

  @override
  String get onboardingDesc2 =>
      'Visualize cada passo da resolução e a tabela verdade completa';

  @override
  String get onboardingDesc3 =>
      'Gere PDFs profissionais e compartilhe seus resultados facilmente';

  @override
  String get onboardingTitle1 => 'Escreva sua expressão';

  @override
  String get onboardingTitle2 => 'Solução passo a passo';

  @override
  String get onboardingTitle3 => 'Exporte e compartilhe';

  @override
  String get oneTimePurchase => 'Compra única';

  @override
  String get only_tutorials => 'Mostrar apenas tutoriais';

  @override
  String get openFile => 'Abrir arquivo';

  @override
  String get pdfFilename => 'tabela_verdade';

  @override
  String get playAgain => 'Jogar novamente';

  @override
  String get practiceMode => 'Modo Prática';

  @override
  String get preferences => 'Preferências';

  @override
  String get premiumOperator => 'Operador Premium';

  @override
  String get premiumOperatorMessage =>
      'Este operador avançado requer assistir a um vídeo ou atualizar para Pro para acesso ilimitado.';

  @override
  String get premiumOperatorsAccess => 'Acesso a todos os operadores premium';

  @override
  String get premiumSupport => 'Suporte Premium';

  @override
  String get privacyPolicy => 'Política de privacidade';

  @override
  String get proUpgradeHint =>
      'Atualize para Pro para prática ilimitada com todos os operadores e sem anúncios!';

  @override
  String get propositions => 'Proposições';

  @override
  String get purchaseError => 'Falha na compra. Tente novamente.';

  @override
  String get question => 'Pergunta';

  @override
  String get quizResults => 'Resultados do quiz';

  @override
  String get quizzesPlayed => 'Jogados';

  @override
  String get rateTheApp => 'Avaliar o app';

  @override
  String get ratingDialogMessage =>
      'Sua opinião é muito importante para nós! Se você gostou do Tabelas Verdade, adoraríamos que você nos deixasse uma avaliação de 5 estrelas ⭐';

  @override
  String get ratingDialogTitle => 'Gostando do app?';

  @override
  String get ratingLater => 'Mais tarde';

  @override
  String get ratingNoThanks => 'Não, obrigado';

  @override
  String get ratingRateNow => 'Avaliar agora!';

  @override
  String get remainingExpressions => 'Restam';

  @override
  String get removedFromFavorites => 'Removido dos favoritos';

  @override
  String get resetDefaults => 'Redefinir para os padrões';

  @override
  String get restorePurchases => 'Restaurar compras';

  @override
  String get result => 'Resultado';

  @override
  String get searchHistory => 'Pesquisar histórico...';

  @override
  String get seeResults => 'Ver resultados';

  @override
  String get settings => 'Configurações';

  @override
  String get settingsTitle => 'Configurações';

  @override
  String get settings_mode => 'Modo';

  @override
  String get shareFile => 'Compartilhar arquivo';

  @override
  String get shareFileMessage => 'Estou enviando este arquivo para você.';

  @override
  String get simple_mode => 'Modo simples';

  @override
  String get skip => 'Pular';

  @override
  String get socialProof => 'Confiado por milhares de estudantes';

  @override
  String get steps => 'Passos de resolução';

  @override
  String get supportDeveloper => 'Apoie o desenvolvedor';

  @override
  String get swapExpressions => 'Trocar expressões';

  @override
  String get t_f => 'V/F';

  @override
  String get tautology => 'Tautologia ✅';

  @override
  String get tautology_description =>
      'Uma tautologia é uma proposição ou fórmula lógica que é sempre verdadeira, independentemente dos valores de verdade de seus componentes. Em outras palavras, é uma expressão que se mantém sob qualquer interpretação ou atribuição de valores de verdade às suas variáveis.';

  @override
  String get truthValues => 'Valores de verdade';

  @override
  String get tutorials => 'Tutoriais';

  @override
  String get type => 'Tipo';

  @override
  String get unlimitedPremiumOps => 'Operadores premium ilimitados';

  @override
  String get unlockFullLibrary => 'Desbloqueie a biblioteca completa!';

  @override
  String get unlockLibraryTitle => '🎯 Desbloqueie a biblioteca completa!';

  @override
  String get upgradePro => 'Atualizar para Pro';

  @override
  String get validationMissingOperand => 'Falta um operando';

  @override
  String get validationMissingOperator => 'Falta um operador entre variáveis';

  @override
  String get validationTrailingOp => 'Expressão incompleta';

  @override
  String get validationUnmatched => 'Parênteses não fechados';

  @override
  String get validationValid => 'Pronta para avaliar';

  @override
  String get videoFABLabel => 'Ver vídeo';

  @override
  String get videoFABTooltip => 'Explicação em vídeo';

  @override
  String get videoScreenDescription =>
      'Este vídeo explica passo a passo a resolução desta expressão lógica.';

  @override
  String get videoScreenTitle => 'Explicação em vídeo';

  @override
  String get watchVideoFree => 'Ver Vídeo (Grátis)';

  @override
  String get whatTypeIsThis => 'Que tipo é esta expressão?';

  @override
  String get wrongAnswer => 'Incorreto. Continue tentando!';

  @override
  String get yourStats => 'Suas estatísticas';

  @override
  String get youtubeChannel => 'Canal do YouTube';

  @override
  String get shareExpression => 'Compartilhar expressão';

  @override
  String get instagramFollow => 'Seguir o desenvolvedor';

  @override
  String get argumentValidator => 'Validador de Argumentos';

  @override
  String get premise => 'Premissa';

  @override
  String get addPremise => 'Adicionar premissa';

  @override
  String get removePremise => 'Remover';

  @override
  String get conclusionLabel => 'Conclusão';

  @override
  String get validateArgument => 'Validar argumento';

  @override
  String get validArgument => 'Argumento válido ✅';

  @override
  String get invalidArgument => 'Argumento inválido ❌';

  @override
  String get validArgumentDesc =>
      'Em todas as combinações onde as premissas são verdadeiras, a conclusão também é. O argumento é logicamente válido.';

  @override
  String get invalidArgumentDesc =>
      'Existe pelo menos uma combinação onde todas as premissas são verdadeiras mas a conclusão é falsa.';

  @override
  String get counterexamples => 'Contraexemplos';

  @override
  String get argumentHint => 'Insira uma expressão lógica';

  @override
  String get karnaughTab => 'Karnaugh';

  @override
  String get karnaughTitle => 'Mapa de Karnaugh';

  @override
  String get karnaughDescription =>
      'Agrupe células adjacentes em potências de 2 para obter a expressão booleana mínima da função.';

  @override
  String get karnaughUnsupportedVars => 'Disponível para 2 a 5 variáveis';

  @override
  String get karnaughUnsupportedVarsDesc =>
      'O mapa de Karnaugh é exibido para expressões com 2 a 5 variáveis (sem constantes).';

  @override
  String get karnaughAdGate =>
      'Assista a um vídeo curto para desbloquear o mapa de Karnaugh desta expressão.';

  @override
  String get karnaughSopDescription => 'SOP: agrupa os 1 (soma de produtos)';

  @override
  String get karnaughPosDescription => 'POS: agrupa os 0 (produto de somas)';

  @override
  String get karnaughMinimizedExpression => 'Expressão minimizada';

  @override
  String get karnaughGroupsTitle => 'Grupos';

  @override
  String karnaughGroupCells(int count) {
    return '$count células';
  }

  @override
  String get karnaughConstant =>
      'A função é constante: não há grupos para formar.';

  @override
  String get simplificationTab => 'Simplificar';

  @override
  String get simplificationTitle => 'Simplificação passo a passo';

  @override
  String get simplificationDescription =>
      'Aplica as leis da álgebra proposicional para reduzir a expressão a uma forma mais simples. A comutatividade e a associatividade são aplicadas implicitamente.';

  @override
  String get simplificationAdGate =>
      'Assista a um vídeo curto para desbloquear a simplificação passo a passo desta expressão.';

  @override
  String get simplificationOriginal => 'Expressão original';

  @override
  String get simplificationResult => 'Resultado';

  @override
  String get simplificationAlreadySimple =>
      'A expressão já está na sua forma mais simples.';

  @override
  String simplificationStepCount(int count) {
    return '$count passos';
  }

  @override
  String get lawConditional => 'Lei do condicional';

  @override
  String get lawBiconditional => 'Lei do bicondicional';

  @override
  String get lawConverse => 'Condicional inverso';

  @override
  String get lawXorDefinition => 'Definição de XOR';

  @override
  String get lawNandDefinition => 'Definição de NAND';

  @override
  String get lawNorDefinition => 'Definição de NOR';

  @override
  String get lawNegatedConditional => 'Negação do condicional';

  @override
  String get lawNegatedConverse => 'Negação do condicional inverso';

  @override
  String get lawNegatedBiconditional => 'Negação do bicondicional';

  @override
  String get lawTautologyOperator => 'Operador tautologia';

  @override
  String get lawContradictionOperator => 'Operador contradição';

  @override
  String get lawDoubleNegation => 'Dupla negação';

  @override
  String get lawDeMorgan => 'Lei de De Morgan';

  @override
  String get lawNegationOfConstant => 'Negação de constante';

  @override
  String get lawIdempotence => 'Idempotência';

  @override
  String get lawIdentity => 'Identidade';

  @override
  String get lawDomination => 'Dominação';

  @override
  String get lawComplement => 'Complemento';

  @override
  String get lawAbsorption => 'Absorção';

  @override
  String get lawFactorization => 'Distributiva (fatoração)';

  @override
  String get instagramPromoTitle => 'Siga-me no Instagram!';

  @override
  String get instagramPromoButton => 'Seguir no Instagram';

  @override
  String get instagramPromoLater => 'Talvez mais tarde';

  @override
  String get a11yBackspace => 'Apagar';

  @override
  String get a11yToggleCase => 'Alternar maiúsculas';

  @override
  String get a11yEvaluate => 'Calcular';

  @override
  String a11yKarnaughMap(int count) {
    return 'Mapa de Karnaugh com $count grupos';
  }

  @override
  String a11yKarnaughGroup(int number, String term, int count) {
    return 'Grupo $number: $term, $count células';
  }

  @override
  String get example => 'Exemplo';

  @override
  String get hapticFeedback => 'Vibração ao tocar';

  @override
  String get classifyMode => 'Classificar';

  @override
  String get fillTableMode => 'Completar a tabela';

  @override
  String get practiceType => 'Tipo de prática';

  @override
  String get fillTableInstruction =>
      'Toque no valor de verdade da última coluna em cada linha.';

  @override
  String get verifyAnswers => 'Verificar';

  @override
  String get tablesCompleted => 'Tabelas';

  @override
  String get accuracy => 'Precisão';

  @override
  String cellsCorrectOfTotal(int correct, int total) {
    return '$correct/$total células corretas';
  }

  @override
  String get proKarnaughBenefit => 'Mapas de Karnaugh sem anúncios';

  @override
  String get proSimplificationBenefit => 'Simplificação passo a passo na hora';

  @override
  String get proNormalFormsBenefit => 'Formas normais (FND/FNC) na hora';

  @override
  String get tableToExpression => 'De tabela para expressão';

  @override
  String get tableToExpressionInstruction =>
      'Marque as linhas em que a função vale 1 e obtenha sua expressão mínima.';

  @override
  String get mintermListHint => 'Ex: 0, 1, 4, 5';

  @override
  String get openInCalculator => 'Abrir na calculadora';

  @override
  String get variableCount => 'Variáveis';

  @override
  String get numberSystems => 'Sistemas numéricos';

  @override
  String get nbConvertTab => 'Converter';

  @override
  String get nbOperateTab => 'Operar';

  @override
  String get nbBaseBinary => 'Binário';

  @override
  String get nbBaseOctal => 'Octal';

  @override
  String get nbBaseDecimal => 'Decimal';

  @override
  String get nbBaseHex => 'Hexadecimal';

  @override
  String nbNumberIn(String base) {
    return 'Número em $base';
  }

  @override
  String get nbProcedure => 'Procedimento';

  @override
  String nbToDecimal(String base, String radix) {
    return '$base → decimal (potências de $radix)';
  }

  @override
  String nbFromDecimal(String base, String radix) {
    return 'Decimal → $base (divisões por $radix)';
  }

  @override
  String get nbTwosComplement => 'Complemento de 2';

  @override
  String nbBitsCount(String count) {
    return '$count bits';
  }

  @override
  String nbTwosNegative(String value) {
    return 'Invertem-se os bits de $value e soma-se 1.';
  }

  @override
  String get nbTwosPositive => 'Positivo: o bit de sinal é 0.';

  @override
  String nbTwosOutOfRange(String bits, String min, String max) {
    return 'Não cabe em $bits bits (intervalo de $min a $max).';
  }

  @override
  String get nbFirstNumber => 'Primeiro número';

  @override
  String get nbSecondNumber => 'Segundo número';

  @override
  String get nbShiftPositions => 'Posições (decimal)';

  @override
  String nbRemainder(String value) {
    return 'Resto: $value';
  }

  @override
  String get nbBitwise => 'Bit a bit';

  @override
  String nbCopyValue(String base) {
    return 'Copiar $base';
  }

  @override
  String nbValueCopied(String base) {
    return '$base copiado';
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
    return 'Restos de baixo para cima: $digits';
  }

  @override
  String get nbOpAdd => 'Soma';

  @override
  String get nbOpSubtract => 'Subtração';

  @override
  String get nbOpMultiply => 'Multiplicação';

  @override
  String get nbOpDivide => 'Divisão inteira';

  @override
  String nbOpBitwise(String name) {
    return '$name bit a bit';
  }

  @override
  String get nbOpShiftLeft => 'Deslocar à esquerda';

  @override
  String get nbOpShiftRight => 'Deslocar à direita';

  @override
  String get nbShare => 'Compartilhar';

  @override
  String get nbErrorEmptyNumber => 'Digite um número.';

  @override
  String nbErrorInvalidDigit(String digit) {
    return '“$digit” não é um dígito válido nesta base.';
  }

  @override
  String get nbErrorBitwiseNegative =>
      'Operações bit a bit usam números não negativos.';

  @override
  String get nbErrorDivisionByZero => 'Não é possível dividir por zero.';

  @override
  String get nbErrorShiftTooLarge => 'Deslocamento grande demais.';

  @override
  String get circuitTab => 'Circuito';

  @override
  String get circuitTitle => 'Circuito lógico';

  @override
  String get circuitCommon => 'Comum';

  @override
  String get circuitNandOnly => 'Só NAND';

  @override
  String get circuitNorOnly => 'Só NOR';

  @override
  String get circuitSimplified => 'Simplificado';

  @override
  String get circuitOriginal => 'Original';

  @override
  String get circuitCommonSimplifiedDesc =>
      'Soma de produtos mínima com AND, OR e NOT.';

  @override
  String get circuitCommonOriginalDesc =>
      'Segue a estrutura da expressão como você a escreveu.';

  @override
  String get circuitNandDesc =>
      'Forma NAND–NAND: a soma de produtos mínima com um só tipo de porta.';

  @override
  String get circuitNorDesc =>
      'Forma NOR–NOR: o produto de somas mínimo com um só tipo de porta.';

  @override
  String get circuitNandOriginalDesc =>
      'A expressão original construída só com portas NAND.';

  @override
  String get circuitNorOriginalDesc =>
      'A expressão original construída só com portas NOR.';

  @override
  String get circuitNoMinimal =>
      'A versão simplificada está disponível com 2 a 5 variáveis.';

  @override
  String get circuitZoomHint =>
      'Faça pinça para dar zoom. Toque uma entrada para mudar seu valor.';

  @override
  String get circuitGates => 'Portas';

  @override
  String get circuitGateInputs => 'Entradas das portas';

  @override
  String get circuitOutput => 'Saída';

  @override
  String get circuitSwitches => 'Interruptores';

  @override
  String get circuitAdGate =>
      'Assista a um vídeo curto para desbloquear o circuito lógico desta expressão.';

  @override
  String get simTitle => 'Simulador de circuitos';

  @override
  String get simPartSwitch => 'Chave';

  @override
  String get simPartLed => 'LED';

  @override
  String get simPartConstant => 'Constante';

  @override
  String simPartGate(String name) {
    return 'Porta $name';
  }

  @override
  String simAddPart(String name) {
    return 'Adicionar $name';
  }

  @override
  String get simEmpty =>
      'Adicione chaves, portas e um LED pela barra inferior para começar.';

  @override
  String get simWireHint => 'Toque a entrada à qual deseja conectar o fio.';

  @override
  String get simHowTo => 'Como usar';

  @override
  String get simHowToTitle => 'Como usar o simulador';

  @override
  String get simHowToBody =>
      '• Adicione peças pela barra inferior.\n• Arraste uma peça para movê-la.\n• Toque a saída de uma peça (direita) e depois uma entrada (esquerda) para conectá-las.\n• Toque uma entrada conectada para soltar seu fio.\n• Toque uma chave para mudar seu valor.\n• Mantenha uma peça pressionada para mudar suas entradas ou excluí-la.\n• Faça pinça para dar zoom e arraste o fundo para se mover.\n\nO quadro é salvo automaticamente.';

  @override
  String get simGotIt => 'Entendi';

  @override
  String get simClearBoard => 'Limpar quadro';

  @override
  String get simClearTitle => 'Limpar o quadro?';

  @override
  String get simClearBody => 'Todas as peças serão removidas.';

  @override
  String get simClear => 'Limpar';

  @override
  String get simInputs => 'Entradas';

  @override
  String get simRemoveConnections => 'Remover suas conexões';

  @override
  String get simDeletePart => 'Excluir peça';

  @override
  String get simReplaceTitle => 'Substituir o quadro?';

  @override
  String get simReplaceBody =>
      'O simulador tem um circuito salvo. Se você carregar o novo, ele será perdido.';

  @override
  String get simKeep => 'Manter';

  @override
  String get simReplace => 'Substituir';

  @override
  String get simOpenInSimulator => 'Abrir no simulador';

  @override
  String get ttxCycleHint =>
      'Toque uma célula de saída para alterná-la entre 0, 1 e X. X («tanto faz») só é agrupado se encurtar a expressão.';

  @override
  String get ttxOutputs => 'Saídas';

  @override
  String get ttxAddOutput => 'Adicionar saída';

  @override
  String ttxRemoveOutput(String name) {
    return 'Remover a saída $name';
  }

  @override
  String get ttxAllOutputs => 'Todas as saídas';

  @override
  String get shareImage => 'Compartilhar imagem';

  @override
  String get shareImageError => 'Não foi possível compartilhar a imagem.';

  @override
  String get theoryLogicGate => 'Porta lógica';
}
