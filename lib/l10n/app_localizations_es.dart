// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get about => 'Acerca de';

  @override
  String get adNotAvailable =>
      'Video no disponible. Intenta más tarde o actualiza a Pro.';

  @override
  String get addedToFavorites => 'Agregado a favoritos';

  @override
  String get advanced_mode => 'Modo avanzado';

  @override
  String get all => 'Todos';

  @override
  String get appName => 'Tablas de Verdad';

  @override
  String get appearance => 'Apariencia';

  @override
  String get ascending => 'Ascendente';

  @override
  String get becomePro => '¡Conviértete en Pro!';

  @override
  String get bestStreak => 'Mejor racha';

  @override
  String get buyPro => 'Adquirir';

  @override
  String get calculationHistory => 'Historial de cálculos';

  @override
  String get cancel => 'Cancelar';

  @override
  String get checkEquivalence => 'Verificar Equivalencia';

  @override
  String get chooseDifficulty => 'Elige la dificultad';

  @override
  String get clear_all => 'Borrar todo';

  @override
  String get close => 'Cerrar';

  @override
  String get cnfDescription =>
      'AND de maxtérminos: un término OR por cada fila donde el resultado es 0.';

  @override
  String get cnfTautology =>
      'No existe FNC — la expresión es una tautología (siempre verdadera).';

  @override
  String get cnfTitle => 'Forma Normal Conjuntiva (FNC)';

  @override
  String get comparisonTable => 'Tabla Comparativa';

  @override
  String get confirmReset => 'Confirmar restablecimiento';

  @override
  String get confirmResetDesc =>
      '¿Estás seguro de que quieres restablecer todos los ajustes a sus valores predeterminados?';

  @override
  String get contingency => 'Contingencia ⚠️';

  @override
  String get contingency_description =>
      'Una contingencia se refiere a una proposición o fórmula que no es ni una tautología ni una contradicción. En otras palabras, es una expresión que puede ser verdadera o falsa, dependiendo de las circunstancias o de los valores de verdad de sus componentes.';

  @override
  String get contradiction => 'Contradicción ❌';

  @override
  String get contradiction_description =>
      'Una contradicción es una proposición o fórmula lógica que siempre es falsa, independientemente de los valores de verdad de sus componentes. En otras palabras, es una expresión que no se cumple bajo ninguna interpretación o asignación de valores de verdad a sus variables.';

  @override
  String get correctAnswer => '¡Correcto! 🎉';

  @override
  String get correctAnswers => 'Correctas';

  @override
  String get darkMode => 'Modo oscuro';

  @override
  String get descending => 'Descendente';

  @override
  String get dnfContradiction =>
      'No existe FND — la expresión es una contradicción (siempre falsa).';

  @override
  String get dnfDescription =>
      'OR de mintérminos: un término AND por cada fila donde el resultado es 1.';

  @override
  String get dnfTitle => 'Forma Normal Disyuntiva (FND)';

  @override
  String get easy => 'Fácil';

  @override
  String get easyDesc => 'Expresiones simples con 1-2 variables';

  @override
  String get emptyExpression => 'Por favor, ingresa una expresión lógica';

  @override
  String get equivalenceChecker => 'Verificador de Equivalencia';

  @override
  String get equivalenceError => 'Error de Evaluación';

  @override
  String get equivalentDescription =>
      'Ambas expresiones producen los mismos valores de verdad para todas las combinaciones posibles.';

  @override
  String get expression => 'Expresión';

  @override
  String get expressionA => 'Expresión A';

  @override
  String get expressionB => 'Expresión B';

  @override
  String get expressionLibrary => 'Biblioteca de expresiones';

  @override
  String get expressionsEquivalent => 'Equivalentes ✅';

  @override
  String get expressionsNotEquivalent => 'No Equivalentes ❌';

  @override
  String expressionsRemaining(int count) {
    return 'Quedan $count expresiones más';
  }

  @override
  String get favorites => 'Favoritos';

  @override
  String get fileOptions => 'Opciones de archivo';

  @override
  String get fullFeatureAccess => 'Acceso completo a todas las funciones';

  @override
  String get fullLibraryAccess =>
      'Acceso completo a la biblioteca de expresiones';

  @override
  String get fullTable => 'Tabla completa';

  @override
  String get getStarted => '¡Empezar!';

  @override
  String get hard => 'Difícil';

  @override
  String get hardDesc => 'Expresiones complejas con 3-4 variables';

  @override
  String get history => 'Historial';

  @override
  String get language => 'Idioma';

  @override
  String get later => 'Más tarde';

  @override
  String get libraryUnlocked => '🎉 ¡Biblioteca completa desbloqueada!';

  @override
  String get maxterms => 'maxtérminos';

  @override
  String get medium => 'Medio';

  @override
  String get mediumDesc => 'Expresiones compuestas con 2-3 variables';

  @override
  String get mintermOrder => 'Orden de minterms';

  @override
  String get minterms => 'mintérminos';

  @override
  String get moreExpressions => 'expresiones más';

  @override
  String get more_info => 'Más información';

  @override
  String get next => 'Siguiente';

  @override
  String get noAds => 'Sin anuncios';

  @override
  String get noFavorites => 'Sin favoritos';

  @override
  String get noPurchasesFound => 'No se encontraron compras previas';

  @override
  String get no_history => 'No hay historial';

  @override
  String get normalForms => 'Formas Normales';

  @override
  String get normalFormsAdGate =>
      'Mira un breve video para desbloquear las Formas Normales de esta expresión.';

  @override
  String get normalFormsDescription =>
      'Convierte la expresión a su Forma Normal Disyuntiva (FND) y Forma Normal Conjuntiva (FNC) usando la tabla de verdad.';

  @override
  String get normalFormsProHint =>
      'Actualiza a Pro para ver las Formas Normales al instante sin anuncios.';

  @override
  String get normalFormsTitle => 'Formas Normales';

  @override
  String normalFormsTooManyVars(Object max) {
    return 'Demasiadas variables (máx $max)';
  }

  @override
  String get normalFormsTooManyVarsDesc =>
      'La conversión a formas normales está limitada a expresiones con hasta 5 variables para mantener la salida legible.';

  @override
  String notEquivalentDescription(Object differing, Object pct, Object total) {
    return 'Difieren en $differing de $total filas ($pct% coinciden).';
  }

  @override
  String get numberOfPropositions => 'Cantidad de proposiciones';

  @override
  String get numberOfRows => 'Cantidad de filas';

  @override
  String rowCountTitle(int rows) {
    return '¿Por qué hay $rows filas?';
  }

  @override
  String rowCountExplanation(int vars) {
    return 'Cada proposición tiene 2 valores posibles (V o F). Con $vars proposiciones hay 2 elevado a $vars combinaciones: una por cada fila.';
  }

  @override
  String get ok => 'Aceptar';

  @override
  String get onboardingDesc1 =>
      'Usa el teclado para ingresar cualquier expresión lógica con variables y operadores';

  @override
  String get onboardingDesc2 =>
      'Visualiza cada paso de la resolución y la tabla de verdad completa';

  @override
  String get onboardingDesc3 =>
      'Genera PDFs profesionales y comparte tus resultados fácilmente';

  @override
  String get onboardingTitle1 => 'Escribe tu expresión';

  @override
  String get onboardingTitle2 => 'Solución paso a paso';

  @override
  String get onboardingTitle3 => 'Exporta y comparte';

  @override
  String get oneTimePurchase => 'Compra única';

  @override
  String get only_tutorials => 'Solo mostrar tutoriales';

  @override
  String get openFile => 'Abrir archivo';

  @override
  String get pdfFilename => 'tabla_de_verdad';

  @override
  String get playAgain => 'Jugar de nuevo';

  @override
  String get practiceMode => 'Modo Práctica';

  @override
  String get preferences => 'Preferencias';

  @override
  String get premiumOperator => 'Operador Premium';

  @override
  String get premiumOperatorMessage =>
      'Este operador avanzado requiere ver un video o actualizar a Pro para acceso ilimitado.';

  @override
  String get premiumOperatorsAccess => 'Acceso a todos los operadores premium';

  @override
  String get premiumSupport => 'Soporte Premium';

  @override
  String get privacyPolicy => 'Política de privacidad';

  @override
  String get proUpgradeHint =>
      '¡Mejora a Pro para práctica ilimitada con todos los operadores y sin anuncios!';

  @override
  String get propositions => 'Proposiciones';

  @override
  String get purchaseError => 'Error en la compra. Intenta de nuevo.';

  @override
  String get question => 'Pregunta';

  @override
  String get quizResults => 'Resultados del quiz';

  @override
  String get quizzesPlayed => 'Jugados';

  @override
  String get rateTheApp => 'Calificar la app';

  @override
  String get ratingDialogMessage =>
      '¡Tu opinión es muy importante para nosotros! Si te ha gustado Tablas de Verdad, nos encantaría que nos dejaras una calificación de 5 estrellas ⭐';

  @override
  String get ratingDialogTitle => '¿Te gusta la app?';

  @override
  String get ratingLater => 'Más tarde';

  @override
  String get ratingNoThanks => 'No, gracias';

  @override
  String get ratingRateNow => '¡Calificar ahora!';

  @override
  String get remainingExpressions => 'Quedan';

  @override
  String get removedFromFavorites => 'Eliminado de favoritos';

  @override
  String get resetDefaults => 'Restablecer valores predeterminados';

  @override
  String get restorePurchases => 'Restaurar compras';

  @override
  String get result => 'Resultado';

  @override
  String get searchHistory => 'Buscar en historial...';

  @override
  String get seeResults => 'Ver resultados';

  @override
  String get settings => 'Configuraciones';

  @override
  String get settingsTitle => 'Configuraciones';

  @override
  String get settings_mode => 'Modo';

  @override
  String get shareFile => 'Compartir archivo';

  @override
  String get shareFileMessage => 'Te comparto este archivo.';

  @override
  String get simple_mode => 'Modo simple';

  @override
  String get skip => 'Omitir';

  @override
  String get socialProof => 'Confiado por miles de estudiantes';

  @override
  String get steps => 'Pasos de resolución';

  @override
  String get supportDeveloper => 'Apoya al desarrollador';

  @override
  String get swapExpressions => 'Intercambiar expresiones';

  @override
  String get t_f => 'V/F';

  @override
  String get tautology => 'Tautología ✅';

  @override
  String get tautology_description =>
      'Una tautología es una proposición o fórmula lógica que siempre es verdadera, independientemente de los valores de verdad de sus componentes. En otras palabras, es una expresión que se cumple bajo cualquier interpretación o asignación de valores de verdad a sus variables.';

  @override
  String get truthValues => 'Valores de verdad';

  @override
  String get tutorials => 'Tutoriales';

  @override
  String get type => 'Tipo';

  @override
  String get unlimitedPremiumOps => 'Operadores premium ilimitados';

  @override
  String get unlockFullLibrary => '¡Desbloquea la biblioteca completa!';

  @override
  String get unlockLibraryTitle => '🎯 ¡Desbloquea la biblioteca completa!';

  @override
  String get upgradePro => 'Actualizar a Pro';

  @override
  String get validationMissingOperand => 'Falta un operando';

  @override
  String get validationMissingOperator => 'Falta un operador entre variables';

  @override
  String get validationTrailingOp => 'Expresión incompleta';

  @override
  String get validationUnmatched => 'Paréntesis sin cerrar';

  @override
  String get validationValid => 'Lista para evaluar';

  @override
  String get videoFABLabel => 'Ver video';

  @override
  String get videoFABTooltip => 'Explicación en video';

  @override
  String get videoScreenDescription =>
      'Este video explica paso a paso la resolución de esta expresión lógica.';

  @override
  String get videoScreenTitle => 'Explicación en video';

  @override
  String get watchVideoFree => 'Ver Video (Gratis)';

  @override
  String get whatTypeIsThis => '¿Qué tipo de expresión es?';

  @override
  String get wrongAnswer => 'Incorrecto. ¡Sigue intentando!';

  @override
  String get yourStats => 'Tus estadísticas';

  @override
  String get youtubeChannel => 'Canal de YouTube';

  @override
  String get shareExpression => 'Compartir expresión';

  @override
  String get instagramFollow => 'Seguir al desarrollador';

  @override
  String get argumentValidator => 'Validador de Argumentos';

  @override
  String get premise => 'Premisa';

  @override
  String get addPremise => 'Agregar premisa';

  @override
  String get removePremise => 'Eliminar';

  @override
  String get conclusionLabel => 'Conclusión';

  @override
  String get validateArgument => 'Validar argumento';

  @override
  String get validArgument => 'Argumento válido ✅';

  @override
  String get invalidArgument => 'Argumento inválido ❌';

  @override
  String get validArgumentDesc =>
      'En todas las combinaciones donde las premisas son verdaderas, la conclusión también lo es. El argumento es lógicamente válido.';

  @override
  String get invalidArgumentDesc =>
      'Existe al menos una combinación donde todas las premisas son verdaderas pero la conclusión es falsa.';

  @override
  String get counterexamples => 'Contraejemplos';

  @override
  String get argumentHint => 'Ingresa una expresión lógica';

  @override
  String get karnaughTab => 'Karnaugh';

  @override
  String get karnaughTitle => 'Mapa de Karnaugh';

  @override
  String get karnaughDescription =>
      'Agrupa celdas adyacentes en potencias de 2 para obtener la expresión booleana mínima de la función.';

  @override
  String get karnaughUnsupportedVars => 'Disponible para 2 a 5 variables';

  @override
  String get karnaughUnsupportedVarsDesc =>
      'El mapa de Karnaugh se muestra para expresiones de 2 a 5 variables (sin constantes).';

  @override
  String get karnaughAdGate =>
      'Mira un breve video para desbloquear el mapa de Karnaugh de esta expresión.';

  @override
  String get karnaughSopDescription => 'SOP: agrupa los 1 (suma de productos)';

  @override
  String get karnaughPosDescription => 'POS: agrupa los 0 (producto de sumas)';

  @override
  String get karnaughMinimizedExpression => 'Expresión minimizada';

  @override
  String get karnaughGroupsTitle => 'Grupos';

  @override
  String karnaughGroupCells(int count) {
    return '$count celdas';
  }

  @override
  String get karnaughConstant =>
      'La función es constante: no hay grupos que formar.';

  @override
  String get simplificationTab => 'Simplificar';

  @override
  String get simplificationTitle => 'Simplificación paso a paso';

  @override
  String get simplificationDescription =>
      'Aplica las leyes del álgebra proposicional para reducir la expresión a una forma más simple. La conmutatividad y la asociatividad se aplican implícitamente.';

  @override
  String get simplificationAdGate =>
      'Mira un breve video para desbloquear la simplificación paso a paso de esta expresión.';

  @override
  String get simplificationOriginal => 'Expresión original';

  @override
  String get simplificationResult => 'Resultado';

  @override
  String get simplificationAlreadySimple =>
      'La expresión ya está en su forma más simple.';

  @override
  String simplificationStepCount(int count) {
    return '$count pasos';
  }

  @override
  String get lawConditional => 'Ley del condicional';

  @override
  String get lawBiconditional => 'Ley del bicondicional';

  @override
  String get lawConverse => 'Condicional inverso';

  @override
  String get lawXorDefinition => 'Definición de XOR';

  @override
  String get lawNandDefinition => 'Definición de NAND';

  @override
  String get lawNorDefinition => 'Definición de NOR';

  @override
  String get lawNegatedConditional => 'Negación del condicional';

  @override
  String get lawNegatedConverse => 'Negación del condicional inverso';

  @override
  String get lawNegatedBiconditional => 'Negación del bicondicional';

  @override
  String get lawTautologyOperator => 'Operador tautología';

  @override
  String get lawContradictionOperator => 'Operador contradicción';

  @override
  String get lawDoubleNegation => 'Doble negación';

  @override
  String get lawDeMorgan => 'Leyes de De Morgan';

  @override
  String get lawNegationOfConstant => 'Negación de constante';

  @override
  String get lawIdempotence => 'Idempotencia';

  @override
  String get lawIdentity => 'Identidad';

  @override
  String get lawDomination => 'Dominación';

  @override
  String get lawComplement => 'Complemento';

  @override
  String get lawAbsorption => 'Absorción';

  @override
  String get lawFactorization => 'Distributiva (factorización)';

  @override
  String get instagramPromoTitle => '¡Sígueme en Instagram!';

  @override
  String get instagramPromoButton => 'Seguir en Instagram';

  @override
  String get instagramPromoLater => 'Quizás más tarde';

  @override
  String get a11yBackspace => 'Borrar';

  @override
  String get a11yToggleCase => 'Mayúsculas o minúsculas';

  @override
  String get a11yEvaluate => 'Calcular';

  @override
  String a11yKarnaughMap(int count) {
    return 'Mapa de Karnaugh con $count grupos';
  }

  @override
  String a11yKarnaughGroup(int number, String term, int count) {
    return 'Grupo $number: $term, $count celdas';
  }

  @override
  String get example => 'Ejemplo';

  @override
  String get hapticFeedback => 'Vibración al pulsar';

  @override
  String get classifyMode => 'Clasificar';

  @override
  String get fillTableMode => 'Completar la tabla';

  @override
  String get practiceType => 'Tipo de práctica';

  @override
  String get fillTableInstruction =>
      'Toca el valor de verdad de la última columna en cada fila.';

  @override
  String get verifyAnswers => 'Verificar';

  @override
  String get tablesCompleted => 'Tablas';

  @override
  String get accuracy => 'Precisión';

  @override
  String cellsCorrectOfTotal(int correct, int total) {
    return '$correct/$total celdas correctas';
  }

  @override
  String get proKarnaughBenefit => 'Mapas de Karnaugh sin anuncios';

  @override
  String get proSimplificationBenefit =>
      'Simplificación paso a paso al instante';

  @override
  String get proNormalFormsBenefit => 'Formas normales (FND/FNC) sin esperas';

  @override
  String get tableToExpression => 'De tabla a expresión';

  @override
  String get tableToExpressionInstruction =>
      'Marca en qué filas la función vale 1 y obtén su expresión mínima.';

  @override
  String get mintermListHint => 'Ej: 0, 1, 4, 5';

  @override
  String get openInCalculator => 'Abrir en la calculadora';

  @override
  String get variableCount => 'Variables';

  @override
  String get numberSystems => 'Sistemas numéricos';

  @override
  String get nbConvertTab => 'Convertir';

  @override
  String get nbOperateTab => 'Operar';

  @override
  String get nbBaseBinary => 'Binario';

  @override
  String get nbBaseOctal => 'Octal';

  @override
  String get nbBaseDecimal => 'Decimal';

  @override
  String get nbBaseHex => 'Hexadecimal';

  @override
  String nbNumberIn(String base) {
    return 'Número en $base';
  }

  @override
  String get nbProcedure => 'Procedimiento';

  @override
  String nbToDecimal(String base, String radix) {
    return '$base → decimal (potencias de $radix)';
  }

  @override
  String nbFromDecimal(String base, String radix) {
    return 'Decimal → $base (divisiones entre $radix)';
  }

  @override
  String get nbTwosComplement => 'Complemento a 2';

  @override
  String nbBitsCount(String count) {
    return '$count bits';
  }

  @override
  String nbTwosNegative(String value) {
    return 'Se invierten los bits de $value y se suma 1.';
  }

  @override
  String get nbTwosPositive => 'Positivo: el bit de signo es 0.';

  @override
  String nbTwosOutOfRange(String bits, String min, String max) {
    return 'No cabe en $bits bits (rango $min a $max).';
  }

  @override
  String get nbFirstNumber => 'Primer número';

  @override
  String get nbSecondNumber => 'Segundo número';

  @override
  String get nbShiftPositions => 'Posiciones (decimal)';

  @override
  String nbRemainder(String value) {
    return 'Residuo: $value';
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
    return '$dividend ÷ $radix = $quotient   residuo $remainder';
  }

  @override
  String nbRemaindersUp(String digits) {
    return 'Residuos de abajo hacia arriba: $digits';
  }

  @override
  String get nbOpAdd => 'Suma';

  @override
  String get nbOpSubtract => 'Resta';

  @override
  String get nbOpMultiply => 'Multiplicación';

  @override
  String get nbOpDivide => 'División entera';

  @override
  String nbOpBitwise(String name) {
    return '$name bit a bit';
  }

  @override
  String get nbOpShiftLeft => 'Desplazar a la izquierda';

  @override
  String get nbOpShiftRight => 'Desplazar a la derecha';

  @override
  String get nbShare => 'Compartir';

  @override
  String get nbErrorEmptyNumber => 'Escribe un número.';

  @override
  String nbErrorInvalidDigit(String digit) {
    return '“$digit” no es un dígito válido en esta base.';
  }

  @override
  String get nbErrorBitwiseNegative =>
      'Las operaciones bit a bit usan números no negativos.';

  @override
  String get nbErrorDivisionByZero => 'No se puede dividir entre cero.';

  @override
  String get nbErrorShiftTooLarge => 'Desplazamiento demasiado grande.';

  @override
  String get circuitTab => 'Circuito';

  @override
  String get circuitTitle => 'Circuito lógico';

  @override
  String get circuitCommon => 'Común';

  @override
  String get circuitNandOnly => 'Solo NAND';

  @override
  String get circuitNorOnly => 'Solo NOR';

  @override
  String get circuitSimplified => 'Simplificado';

  @override
  String get circuitOriginal => 'Original';

  @override
  String get circuitCommonSimplifiedDesc =>
      'Suma de productos mínima con AND, OR y NOT.';

  @override
  String get circuitCommonOriginalDesc =>
      'Sigue la estructura de la expresión tal como la escribiste.';

  @override
  String get circuitNandDesc =>
      'Forma NAND–NAND: la suma de productos mínima con una sola clase de compuerta.';

  @override
  String get circuitNorDesc =>
      'Forma NOR–NOR: el producto de sumas mínimo con una sola clase de compuerta.';

  @override
  String get circuitNandOriginalDesc =>
      'La expresión original construida solo con compuertas NAND.';

  @override
  String get circuitNorOriginalDesc =>
      'La expresión original construida solo con compuertas NOR.';

  @override
  String get circuitNoMinimal =>
      'La versión simplificada está disponible con 2 a 5 variables.';

  @override
  String get circuitZoomHint =>
      'Pellizca para hacer zoom. Toca una entrada para cambiar su valor.';

  @override
  String get circuitGates => 'Compuertas';

  @override
  String get circuitGateInputs => 'Entradas de compuertas';

  @override
  String get circuitOutput => 'Salida';

  @override
  String get circuitSwitches => 'Interruptores';

  @override
  String get circuitAdGate =>
      'Mira un breve video para desbloquear el circuito lógico de esta expresión.';

  @override
  String get simTitle => 'Simulador de circuitos';

  @override
  String get simPartSwitch => 'Interruptor';

  @override
  String get simPartLed => 'LED';

  @override
  String get simPartConstant => 'Constante';

  @override
  String simPartGate(String name) {
    return 'Compuerta $name';
  }

  @override
  String simAddPart(String name) {
    return 'Agregar $name';
  }

  @override
  String get simEmpty =>
      'Agrega interruptores, compuertas y un LED desde la barra inferior para empezar.';

  @override
  String get simWireHint =>
      'Toca la entrada a la que quieres conectar el cable.';

  @override
  String get simHowTo => 'Cómo usarlo';

  @override
  String get simHowToTitle => 'Cómo usar el simulador';

  @override
  String get simHowToBody =>
      '• Agrega piezas desde la barra inferior.\n• Arrastra una pieza para moverla.\n• Toca la salida de una pieza (derecha) y luego una entrada (izquierda) para conectarlas.\n• Toca una entrada conectada para soltar su cable.\n• Toca un interruptor para cambiar su valor.\n• Mantén presionada una pieza para cambiar sus entradas o eliminarla.\n• Pellizca para hacer zoom y arrastra el fondo para moverte.\n\nEl tablero se guarda automáticamente.';

  @override
  String get simGotIt => 'Entendido';

  @override
  String get simClearBoard => 'Vaciar tablero';

  @override
  String get simClearTitle => '¿Vaciar el tablero?';

  @override
  String get simClearBody => 'Se quitarán todas las piezas.';

  @override
  String get simClear => 'Vaciar';

  @override
  String get simInputs => 'Entradas';

  @override
  String get simRemoveConnections => 'Quitar sus conexiones';

  @override
  String get simDeletePart => 'Eliminar pieza';

  @override
  String get simReplaceTitle => '¿Reemplazar el tablero?';

  @override
  String get simReplaceBody =>
      'El simulador tiene un circuito guardado. Si cargas el nuevo, se perderá.';

  @override
  String get simKeep => 'Conservar';

  @override
  String get simReplace => 'Reemplazar';

  @override
  String get simOpenInSimulator => 'Abrir en el simulador';

  @override
  String get ttxCycleHint =>
      'Toca una celda de salida para cambiarla entre 0, 1 y X. X («no importa») se agrupa solo si acorta la expresión.';

  @override
  String get ttxOutputs => 'Salidas';

  @override
  String get ttxAddOutput => 'Agregar salida';

  @override
  String ttxRemoveOutput(String name) {
    return 'Quitar la salida $name';
  }

  @override
  String get ttxAllOutputs => 'Todas las salidas';

  @override
  String get shareImage => 'Compartir imagen';

  @override
  String get shareImageError => 'No se pudo compartir la imagen.';

  @override
  String get theoryLogicGate => 'Compuerta lógica';
}
