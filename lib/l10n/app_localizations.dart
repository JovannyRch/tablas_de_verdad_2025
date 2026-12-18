import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ru.dart';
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
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('hi'),
    Locale('it'),
    Locale('ja'),
    Locale('pt'),
    Locale('ru'),
    Locale('zh'),
  ];

  /// No description provided for @about.
  ///
  /// In es, this message translates to:
  /// **'Acerca de'**
  String get about;

  /// No description provided for @adNotAvailable.
  ///
  /// In es, this message translates to:
  /// **'Video no disponible. Intenta más tarde o actualiza a Pro.'**
  String get adNotAvailable;

  /// No description provided for @addedToFavorites.
  ///
  /// In es, this message translates to:
  /// **'Agregado a favoritos'**
  String get addedToFavorites;

  /// No description provided for @advanced_mode.
  ///
  /// In es, this message translates to:
  /// **'Modo avanzado'**
  String get advanced_mode;

  /// No description provided for @all.
  ///
  /// In es, this message translates to:
  /// **'Todos'**
  String get all;

  /// No description provided for @appName.
  ///
  /// In es, this message translates to:
  /// **'Tablas de Verdad'**
  String get appName;

  /// No description provided for @appearance.
  ///
  /// In es, this message translates to:
  /// **'Apariencia'**
  String get appearance;

  /// No description provided for @ascending.
  ///
  /// In es, this message translates to:
  /// **'Ascendente'**
  String get ascending;

  /// No description provided for @becomePro.
  ///
  /// In es, this message translates to:
  /// **'¡Conviértete en Pro!'**
  String get becomePro;

  /// No description provided for @bestStreak.
  ///
  /// In es, this message translates to:
  /// **'Mejor racha'**
  String get bestStreak;

  /// No description provided for @buyPro.
  ///
  /// In es, this message translates to:
  /// **'Adquirir'**
  String get buyPro;

  /// No description provided for @calculationHistory.
  ///
  /// In es, this message translates to:
  /// **'Historial de cálculos'**
  String get calculationHistory;

  /// No description provided for @cancel.
  ///
  /// In es, this message translates to:
  /// **'Cancelar'**
  String get cancel;

  /// No description provided for @checkEquivalence.
  ///
  /// In es, this message translates to:
  /// **'Verificar Equivalencia'**
  String get checkEquivalence;

  /// No description provided for @chooseDifficulty.
  ///
  /// In es, this message translates to:
  /// **'Elige la dificultad'**
  String get chooseDifficulty;

  /// No description provided for @clear_all.
  ///
  /// In es, this message translates to:
  /// **'Borrar todo'**
  String get clear_all;

  /// No description provided for @close.
  ///
  /// In es, this message translates to:
  /// **'Cerrar'**
  String get close;

  /// No description provided for @cnfDescription.
  ///
  /// In es, this message translates to:
  /// **'AND de maxtérminos: un término OR por cada fila donde el resultado es 0.'**
  String get cnfDescription;

  /// No description provided for @cnfTautology.
  ///
  /// In es, this message translates to:
  /// **'No existe FNC — la expresión es una tautología (siempre verdadera).'**
  String get cnfTautology;

  /// No description provided for @cnfTitle.
  ///
  /// In es, this message translates to:
  /// **'Forma Normal Conjuntiva (FNC)'**
  String get cnfTitle;

  /// No description provided for @comparisonTable.
  ///
  /// In es, this message translates to:
  /// **'Tabla Comparativa'**
  String get comparisonTable;

  /// No description provided for @confirmReset.
  ///
  /// In es, this message translates to:
  /// **'Confirmar restablecimiento'**
  String get confirmReset;

  /// No description provided for @confirmResetDesc.
  ///
  /// In es, this message translates to:
  /// **'¿Estás seguro de que quieres restablecer todos los ajustes a sus valores predeterminados?'**
  String get confirmResetDesc;

  /// No description provided for @contingency.
  ///
  /// In es, this message translates to:
  /// **'Contingencia ⚠️'**
  String get contingency;

  /// No description provided for @contingency_description.
  ///
  /// In es, this message translates to:
  /// **'Una contingencia se refiere a una proposición o fórmula que no es ni una tautología ni una contradicción. En otras palabras, es una expresión que puede ser verdadera o falsa, dependiendo de las circunstancias o de los valores de verdad de sus componentes.'**
  String get contingency_description;

  /// No description provided for @contradiction.
  ///
  /// In es, this message translates to:
  /// **'Contradicción ❌'**
  String get contradiction;

  /// No description provided for @contradiction_description.
  ///
  /// In es, this message translates to:
  /// **'Una contradicción es una proposición o fórmula lógica que siempre es falsa, independientemente de los valores de verdad de sus componentes. En otras palabras, es una expresión que no se cumple bajo ninguna interpretación o asignación de valores de verdad a sus variables.'**
  String get contradiction_description;

  /// No description provided for @correctAnswer.
  ///
  /// In es, this message translates to:
  /// **'¡Correcto! 🎉'**
  String get correctAnswer;

  /// No description provided for @correctAnswers.
  ///
  /// In es, this message translates to:
  /// **'Correctas'**
  String get correctAnswers;

  /// No description provided for @darkMode.
  ///
  /// In es, this message translates to:
  /// **'Modo oscuro'**
  String get darkMode;

  /// No description provided for @descending.
  ///
  /// In es, this message translates to:
  /// **'Descendente'**
  String get descending;

  /// No description provided for @dnfContradiction.
  ///
  /// In es, this message translates to:
  /// **'No existe FND — la expresión es una contradicción (siempre falsa).'**
  String get dnfContradiction;

  /// No description provided for @dnfDescription.
  ///
  /// In es, this message translates to:
  /// **'OR de mintérminos: un término AND por cada fila donde el resultado es 1.'**
  String get dnfDescription;

  /// No description provided for @dnfTitle.
  ///
  /// In es, this message translates to:
  /// **'Forma Normal Disyuntiva (FND)'**
  String get dnfTitle;

  /// No description provided for @easy.
  ///
  /// In es, this message translates to:
  /// **'Fácil'**
  String get easy;

  /// No description provided for @easyDesc.
  ///
  /// In es, this message translates to:
  /// **'Expresiones simples con 1-2 variables'**
  String get easyDesc;

  /// No description provided for @emptyExpression.
  ///
  /// In es, this message translates to:
  /// **'Por favor, ingresa una expresión lógica'**
  String get emptyExpression;

  /// No description provided for @equivalenceChecker.
  ///
  /// In es, this message translates to:
  /// **'Verificador de Equivalencia'**
  String get equivalenceChecker;

  /// No description provided for @equivalenceError.
  ///
  /// In es, this message translates to:
  /// **'Error de Evaluación'**
  String get equivalenceError;

  /// No description provided for @equivalentDescription.
  ///
  /// In es, this message translates to:
  /// **'Ambas expresiones producen los mismos valores de verdad para todas las combinaciones posibles.'**
  String get equivalentDescription;

  /// No description provided for @expression.
  ///
  /// In es, this message translates to:
  /// **'Expresión'**
  String get expression;

  /// No description provided for @expressionA.
  ///
  /// In es, this message translates to:
  /// **'Expresión A'**
  String get expressionA;

  /// No description provided for @expressionB.
  ///
  /// In es, this message translates to:
  /// **'Expresión B'**
  String get expressionB;

  /// No description provided for @expressionLibrary.
  ///
  /// In es, this message translates to:
  /// **'Biblioteca de expresiones'**
  String get expressionLibrary;

  /// No description provided for @expressionsEquivalent.
  ///
  /// In es, this message translates to:
  /// **'Equivalentes ✅'**
  String get expressionsEquivalent;

  /// No description provided for @expressionsNotEquivalent.
  ///
  /// In es, this message translates to:
  /// **'No Equivalentes ❌'**
  String get expressionsNotEquivalent;

  /// No description provided for @expressionsRemaining.
  ///
  /// In es, this message translates to:
  /// **'Quedan {count} expresiones más'**
  String expressionsRemaining(int count);

  /// No description provided for @favorites.
  ///
  /// In es, this message translates to:
  /// **'Favoritos'**
  String get favorites;

  /// No description provided for @fileOptions.
  ///
  /// In es, this message translates to:
  /// **'Opciones de archivo'**
  String get fileOptions;

  /// No description provided for @fullFeatureAccess.
  ///
  /// In es, this message translates to:
  /// **'Acceso completo a todas las funciones'**
  String get fullFeatureAccess;

  /// No description provided for @fullLibraryAccess.
  ///
  /// In es, this message translates to:
  /// **'Acceso completo a la biblioteca de expresiones'**
  String get fullLibraryAccess;

  /// No description provided for @fullTable.
  ///
  /// In es, this message translates to:
  /// **'Tabla completa'**
  String get fullTable;

  /// No description provided for @getStarted.
  ///
  /// In es, this message translates to:
  /// **'¡Empezar!'**
  String get getStarted;

  /// No description provided for @hard.
  ///
  /// In es, this message translates to:
  /// **'Difícil'**
  String get hard;

  /// No description provided for @hardDesc.
  ///
  /// In es, this message translates to:
  /// **'Expresiones complejas con 3-4 variables'**
  String get hardDesc;

  /// No description provided for @history.
  ///
  /// In es, this message translates to:
  /// **'Historial'**
  String get history;

  /// No description provided for @language.
  ///
  /// In es, this message translates to:
  /// **'Idioma'**
  String get language;

  /// No description provided for @later.
  ///
  /// In es, this message translates to:
  /// **'Más tarde'**
  String get later;

  /// No description provided for @libraryUnlocked.
  ///
  /// In es, this message translates to:
  /// **'🎉 ¡Biblioteca completa desbloqueada!'**
  String get libraryUnlocked;

  /// No description provided for @maxterms.
  ///
  /// In es, this message translates to:
  /// **'maxtérminos'**
  String get maxterms;

  /// No description provided for @medium.
  ///
  /// In es, this message translates to:
  /// **'Medio'**
  String get medium;

  /// No description provided for @mediumDesc.
  ///
  /// In es, this message translates to:
  /// **'Expresiones compuestas con 2-3 variables'**
  String get mediumDesc;

  /// No description provided for @mintermOrder.
  ///
  /// In es, this message translates to:
  /// **'Orden de minterms'**
  String get mintermOrder;

  /// No description provided for @minterms.
  ///
  /// In es, this message translates to:
  /// **'mintérminos'**
  String get minterms;

  /// No description provided for @moreExpressions.
  ///
  /// In es, this message translates to:
  /// **'expresiones más'**
  String get moreExpressions;

  /// No description provided for @more_info.
  ///
  /// In es, this message translates to:
  /// **'Más información'**
  String get more_info;

  /// No description provided for @next.
  ///
  /// In es, this message translates to:
  /// **'Siguiente'**
  String get next;

  /// No description provided for @noAds.
  ///
  /// In es, this message translates to:
  /// **'Sin anuncios'**
  String get noAds;

  /// No description provided for @noFavorites.
  ///
  /// In es, this message translates to:
  /// **'Sin favoritos'**
  String get noFavorites;

  /// No description provided for @noPurchasesFound.
  ///
  /// In es, this message translates to:
  /// **'No se encontraron compras previas'**
  String get noPurchasesFound;

  /// No description provided for @no_history.
  ///
  /// In es, this message translates to:
  /// **'No hay historial'**
  String get no_history;

  /// No description provided for @normalForms.
  ///
  /// In es, this message translates to:
  /// **'Formas Normales'**
  String get normalForms;

  /// No description provided for @normalFormsAdGate.
  ///
  /// In es, this message translates to:
  /// **'Mira un breve video para desbloquear las Formas Normales de esta expresión.'**
  String get normalFormsAdGate;

  /// No description provided for @normalFormsDescription.
  ///
  /// In es, this message translates to:
  /// **'Convierte la expresión a su Forma Normal Disyuntiva (FND) y Forma Normal Conjuntiva (FNC) usando la tabla de verdad.'**
  String get normalFormsDescription;

  /// No description provided for @normalFormsProHint.
  ///
  /// In es, this message translates to:
  /// **'Actualiza a Pro para ver las Formas Normales al instante sin anuncios.'**
  String get normalFormsProHint;

  /// No description provided for @normalFormsTitle.
  ///
  /// In es, this message translates to:
  /// **'Formas Normales'**
  String get normalFormsTitle;

  /// No description provided for @normalFormsTooManyVars.
  ///
  /// In es, this message translates to:
  /// **'Demasiadas variables (máx {max})'**
  String normalFormsTooManyVars(Object max);

  /// No description provided for @normalFormsTooManyVarsDesc.
  ///
  /// In es, this message translates to:
  /// **'La conversión a formas normales está limitada a expresiones con hasta 5 variables para mantener la salida legible.'**
  String get normalFormsTooManyVarsDesc;

  /// No description provided for @notEquivalentDescription.
  ///
  /// In es, this message translates to:
  /// **'Difieren en {differing} de {total} filas ({pct}% coinciden).'**
  String notEquivalentDescription(Object differing, Object pct, Object total);

  /// No description provided for @numberOfPropositions.
  ///
  /// In es, this message translates to:
  /// **'Cantidad de proposiciones'**
  String get numberOfPropositions;

  /// No description provided for @numberOfRows.
  ///
  /// In es, this message translates to:
  /// **'Cantidad de filas'**
  String get numberOfRows;

  /// No description provided for @rowCountTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Por qué hay {rows} filas?'**
  String rowCountTitle(int rows);

  /// No description provided for @rowCountExplanation.
  ///
  /// In es, this message translates to:
  /// **'Cada proposición tiene 2 valores posibles (V o F). Con {vars} proposiciones hay 2 elevado a {vars} combinaciones: una por cada fila.'**
  String rowCountExplanation(int vars);

  /// No description provided for @ok.
  ///
  /// In es, this message translates to:
  /// **'Aceptar'**
  String get ok;

  /// No description provided for @onboardingDesc1.
  ///
  /// In es, this message translates to:
  /// **'Usa el teclado para ingresar cualquier expresión lógica con variables y operadores'**
  String get onboardingDesc1;

  /// No description provided for @onboardingDesc2.
  ///
  /// In es, this message translates to:
  /// **'Visualiza cada paso de la resolución y la tabla de verdad completa'**
  String get onboardingDesc2;

  /// No description provided for @onboardingDesc3.
  ///
  /// In es, this message translates to:
  /// **'Genera PDFs profesionales y comparte tus resultados fácilmente'**
  String get onboardingDesc3;

  /// No description provided for @onboardingTitle1.
  ///
  /// In es, this message translates to:
  /// **'Escribe tu expresión'**
  String get onboardingTitle1;

  /// No description provided for @onboardingTitle2.
  ///
  /// In es, this message translates to:
  /// **'Solución paso a paso'**
  String get onboardingTitle2;

  /// No description provided for @onboardingTitle3.
  ///
  /// In es, this message translates to:
  /// **'Exporta y comparte'**
  String get onboardingTitle3;

  /// No description provided for @oneTimePurchase.
  ///
  /// In es, this message translates to:
  /// **'Compra única'**
  String get oneTimePurchase;

  /// No description provided for @only_tutorials.
  ///
  /// In es, this message translates to:
  /// **'Solo mostrar tutoriales'**
  String get only_tutorials;

  /// No description provided for @openFile.
  ///
  /// In es, this message translates to:
  /// **'Abrir archivo'**
  String get openFile;

  /// No description provided for @pdfFilename.
  ///
  /// In es, this message translates to:
  /// **'tabla_de_verdad'**
  String get pdfFilename;

  /// No description provided for @playAgain.
  ///
  /// In es, this message translates to:
  /// **'Jugar de nuevo'**
  String get playAgain;

  /// No description provided for @practiceMode.
  ///
  /// In es, this message translates to:
  /// **'Modo Práctica'**
  String get practiceMode;

  /// No description provided for @preferences.
  ///
  /// In es, this message translates to:
  /// **'Preferencias'**
  String get preferences;

  /// No description provided for @premiumOperator.
  ///
  /// In es, this message translates to:
  /// **'Operador Premium'**
  String get premiumOperator;

  /// No description provided for @premiumOperatorMessage.
  ///
  /// In es, this message translates to:
  /// **'Este operador avanzado requiere ver un video o actualizar a Pro para acceso ilimitado.'**
  String get premiumOperatorMessage;

  /// No description provided for @premiumOperatorsAccess.
  ///
  /// In es, this message translates to:
  /// **'Acceso a todos los operadores premium'**
  String get premiumOperatorsAccess;

  /// No description provided for @premiumSupport.
  ///
  /// In es, this message translates to:
  /// **'Soporte Premium'**
  String get premiumSupport;

  /// No description provided for @privacyPolicy.
  ///
  /// In es, this message translates to:
  /// **'Política de privacidad'**
  String get privacyPolicy;

  /// No description provided for @proUpgradeHint.
  ///
  /// In es, this message translates to:
  /// **'¡Mejora a Pro para práctica ilimitada con todos los operadores y sin anuncios!'**
  String get proUpgradeHint;

  /// No description provided for @propositions.
  ///
  /// In es, this message translates to:
  /// **'Proposiciones'**
  String get propositions;

  /// No description provided for @purchaseError.
  ///
  /// In es, this message translates to:
  /// **'Error en la compra. Intenta de nuevo.'**
  String get purchaseError;

  /// No description provided for @question.
  ///
  /// In es, this message translates to:
  /// **'Pregunta'**
  String get question;

  /// No description provided for @quizResults.
  ///
  /// In es, this message translates to:
  /// **'Resultados del quiz'**
  String get quizResults;

  /// No description provided for @quizzesPlayed.
  ///
  /// In es, this message translates to:
  /// **'Jugados'**
  String get quizzesPlayed;

  /// No description provided for @rateTheApp.
  ///
  /// In es, this message translates to:
  /// **'Calificar la app'**
  String get rateTheApp;

  /// No description provided for @ratingDialogMessage.
  ///
  /// In es, this message translates to:
  /// **'¡Tu opinión es muy importante para nosotros! Si te ha gustado Tablas de Verdad, nos encantaría que nos dejaras una calificación de 5 estrellas ⭐'**
  String get ratingDialogMessage;

  /// No description provided for @ratingDialogTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Te gusta la app?'**
  String get ratingDialogTitle;

  /// No description provided for @ratingLater.
  ///
  /// In es, this message translates to:
  /// **'Más tarde'**
  String get ratingLater;

  /// No description provided for @ratingNoThanks.
  ///
  /// In es, this message translates to:
  /// **'No, gracias'**
  String get ratingNoThanks;

  /// No description provided for @ratingRateNow.
  ///
  /// In es, this message translates to:
  /// **'¡Calificar ahora!'**
  String get ratingRateNow;

  /// No description provided for @remainingExpressions.
  ///
  /// In es, this message translates to:
  /// **'Quedan'**
  String get remainingExpressions;

  /// No description provided for @removedFromFavorites.
  ///
  /// In es, this message translates to:
  /// **'Eliminado de favoritos'**
  String get removedFromFavorites;

  /// No description provided for @resetDefaults.
  ///
  /// In es, this message translates to:
  /// **'Restablecer valores predeterminados'**
  String get resetDefaults;

  /// No description provided for @restorePurchases.
  ///
  /// In es, this message translates to:
  /// **'Restaurar compras'**
  String get restorePurchases;

  /// No description provided for @result.
  ///
  /// In es, this message translates to:
  /// **'Resultado'**
  String get result;

  /// No description provided for @searchHistory.
  ///
  /// In es, this message translates to:
  /// **'Buscar en historial...'**
  String get searchHistory;

  /// No description provided for @seeResults.
  ///
  /// In es, this message translates to:
  /// **'Ver resultados'**
  String get seeResults;

  /// No description provided for @settings.
  ///
  /// In es, this message translates to:
  /// **'Configuraciones'**
  String get settings;

  /// No description provided for @settingsTitle.
  ///
  /// In es, this message translates to:
  /// **'Configuraciones'**
  String get settingsTitle;

  /// No description provided for @settings_mode.
  ///
  /// In es, this message translates to:
  /// **'Modo'**
  String get settings_mode;

  /// No description provided for @shareFile.
  ///
  /// In es, this message translates to:
  /// **'Compartir archivo'**
  String get shareFile;

  /// No description provided for @shareFileMessage.
  ///
  /// In es, this message translates to:
  /// **'Te comparto este archivo.'**
  String get shareFileMessage;

  /// No description provided for @simple_mode.
  ///
  /// In es, this message translates to:
  /// **'Modo simple'**
  String get simple_mode;

  /// No description provided for @skip.
  ///
  /// In es, this message translates to:
  /// **'Omitir'**
  String get skip;

  /// No description provided for @socialProof.
  ///
  /// In es, this message translates to:
  /// **'Confiado por miles de estudiantes'**
  String get socialProof;

  /// No description provided for @steps.
  ///
  /// In es, this message translates to:
  /// **'Pasos de resolución'**
  String get steps;

  /// No description provided for @supportDeveloper.
  ///
  /// In es, this message translates to:
  /// **'Apoya al desarrollador'**
  String get supportDeveloper;

  /// No description provided for @swapExpressions.
  ///
  /// In es, this message translates to:
  /// **'Intercambiar expresiones'**
  String get swapExpressions;

  /// No description provided for @t_f.
  ///
  /// In es, this message translates to:
  /// **'V/F'**
  String get t_f;

  /// No description provided for @tautology.
  ///
  /// In es, this message translates to:
  /// **'Tautología ✅'**
  String get tautology;

  /// No description provided for @tautology_description.
  ///
  /// In es, this message translates to:
  /// **'Una tautología es una proposición o fórmula lógica que siempre es verdadera, independientemente de los valores de verdad de sus componentes. En otras palabras, es una expresión que se cumple bajo cualquier interpretación o asignación de valores de verdad a sus variables.'**
  String get tautology_description;

  /// No description provided for @truthValues.
  ///
  /// In es, this message translates to:
  /// **'Valores de verdad'**
  String get truthValues;

  /// No description provided for @tutorials.
  ///
  /// In es, this message translates to:
  /// **'Tutoriales'**
  String get tutorials;

  /// No description provided for @type.
  ///
  /// In es, this message translates to:
  /// **'Tipo'**
  String get type;

  /// No description provided for @unlimitedPremiumOps.
  ///
  /// In es, this message translates to:
  /// **'Operadores premium ilimitados'**
  String get unlimitedPremiumOps;

  /// No description provided for @unlockFullLibrary.
  ///
  /// In es, this message translates to:
  /// **'¡Desbloquea la biblioteca completa!'**
  String get unlockFullLibrary;

  /// No description provided for @unlockLibraryTitle.
  ///
  /// In es, this message translates to:
  /// **'🎯 ¡Desbloquea la biblioteca completa!'**
  String get unlockLibraryTitle;

  /// No description provided for @upgradePro.
  ///
  /// In es, this message translates to:
  /// **'Actualizar a Pro'**
  String get upgradePro;

  /// No description provided for @validationMissingOperand.
  ///
  /// In es, this message translates to:
  /// **'Falta un operando'**
  String get validationMissingOperand;

  /// No description provided for @validationMissingOperator.
  ///
  /// In es, this message translates to:
  /// **'Falta un operador entre variables'**
  String get validationMissingOperator;

  /// No description provided for @validationTrailingOp.
  ///
  /// In es, this message translates to:
  /// **'Expresión incompleta'**
  String get validationTrailingOp;

  /// No description provided for @validationUnmatched.
  ///
  /// In es, this message translates to:
  /// **'Paréntesis sin cerrar'**
  String get validationUnmatched;

  /// No description provided for @validationValid.
  ///
  /// In es, this message translates to:
  /// **'Lista para evaluar'**
  String get validationValid;

  /// No description provided for @videoFABLabel.
  ///
  /// In es, this message translates to:
  /// **'Ver video'**
  String get videoFABLabel;

  /// No description provided for @videoFABTooltip.
  ///
  /// In es, this message translates to:
  /// **'Explicación en video'**
  String get videoFABTooltip;

  /// No description provided for @videoScreenDescription.
  ///
  /// In es, this message translates to:
  /// **'Este video explica paso a paso la resolución de esta expresión lógica.'**
  String get videoScreenDescription;

  /// No description provided for @videoScreenTitle.
  ///
  /// In es, this message translates to:
  /// **'Explicación en video'**
  String get videoScreenTitle;

  /// No description provided for @watchVideoFree.
  ///
  /// In es, this message translates to:
  /// **'Ver Video (Gratis)'**
  String get watchVideoFree;

  /// No description provided for @whatTypeIsThis.
  ///
  /// In es, this message translates to:
  /// **'¿Qué tipo de expresión es?'**
  String get whatTypeIsThis;

  /// No description provided for @wrongAnswer.
  ///
  /// In es, this message translates to:
  /// **'Incorrecto. ¡Sigue intentando!'**
  String get wrongAnswer;

  /// No description provided for @yourStats.
  ///
  /// In es, this message translates to:
  /// **'Tus estadísticas'**
  String get yourStats;

  /// No description provided for @youtubeChannel.
  ///
  /// In es, this message translates to:
  /// **'Canal de YouTube'**
  String get youtubeChannel;

  /// No description provided for @shareExpression.
  ///
  /// In es, this message translates to:
  /// **'Compartir expresión'**
  String get shareExpression;

  /// No description provided for @instagramFollow.
  ///
  /// In es, this message translates to:
  /// **'Seguir al desarrollador'**
  String get instagramFollow;

  /// No description provided for @argumentValidator.
  ///
  /// In es, this message translates to:
  /// **'Validador de Argumentos'**
  String get argumentValidator;

  /// No description provided for @premise.
  ///
  /// In es, this message translates to:
  /// **'Premisa'**
  String get premise;

  /// No description provided for @addPremise.
  ///
  /// In es, this message translates to:
  /// **'Agregar premisa'**
  String get addPremise;

  /// No description provided for @removePremise.
  ///
  /// In es, this message translates to:
  /// **'Eliminar'**
  String get removePremise;

  /// No description provided for @conclusionLabel.
  ///
  /// In es, this message translates to:
  /// **'Conclusión'**
  String get conclusionLabel;

  /// No description provided for @validateArgument.
  ///
  /// In es, this message translates to:
  /// **'Validar argumento'**
  String get validateArgument;

  /// No description provided for @validArgument.
  ///
  /// In es, this message translates to:
  /// **'Argumento válido ✅'**
  String get validArgument;

  /// No description provided for @invalidArgument.
  ///
  /// In es, this message translates to:
  /// **'Argumento inválido ❌'**
  String get invalidArgument;

  /// No description provided for @validArgumentDesc.
  ///
  /// In es, this message translates to:
  /// **'En todas las combinaciones donde las premisas son verdaderas, la conclusión también lo es. El argumento es lógicamente válido.'**
  String get validArgumentDesc;

  /// No description provided for @invalidArgumentDesc.
  ///
  /// In es, this message translates to:
  /// **'Existe al menos una combinación donde todas las premisas son verdaderas pero la conclusión es falsa.'**
  String get invalidArgumentDesc;

  /// No description provided for @counterexamples.
  ///
  /// In es, this message translates to:
  /// **'Contraejemplos'**
  String get counterexamples;

  /// No description provided for @argumentHint.
  ///
  /// In es, this message translates to:
  /// **'Ingresa una expresión lógica'**
  String get argumentHint;

  /// No description provided for @karnaughTab.
  ///
  /// In es, this message translates to:
  /// **'Karnaugh'**
  String get karnaughTab;

  /// No description provided for @karnaughTitle.
  ///
  /// In es, this message translates to:
  /// **'Mapa de Karnaugh'**
  String get karnaughTitle;

  /// No description provided for @karnaughDescription.
  ///
  /// In es, this message translates to:
  /// **'Agrupa celdas adyacentes en potencias de 2 para obtener la expresión booleana mínima de la función.'**
  String get karnaughDescription;

  /// No description provided for @karnaughUnsupportedVars.
  ///
  /// In es, this message translates to:
  /// **'Disponible para 2 a 5 variables'**
  String get karnaughUnsupportedVars;

  /// No description provided for @karnaughUnsupportedVarsDesc.
  ///
  /// In es, this message translates to:
  /// **'El mapa de Karnaugh se muestra para expresiones de 2 a 5 variables (sin constantes).'**
  String get karnaughUnsupportedVarsDesc;

  /// No description provided for @karnaughAdGate.
  ///
  /// In es, this message translates to:
  /// **'Mira un breve video para desbloquear el mapa de Karnaugh de esta expresión.'**
  String get karnaughAdGate;

  /// No description provided for @karnaughSopDescription.
  ///
  /// In es, this message translates to:
  /// **'SOP: agrupa los 1 (suma de productos)'**
  String get karnaughSopDescription;

  /// No description provided for @karnaughPosDescription.
  ///
  /// In es, this message translates to:
  /// **'POS: agrupa los 0 (producto de sumas)'**
  String get karnaughPosDescription;

  /// No description provided for @karnaughMinimizedExpression.
  ///
  /// In es, this message translates to:
  /// **'Expresión minimizada'**
  String get karnaughMinimizedExpression;

  /// No description provided for @karnaughGroupsTitle.
  ///
  /// In es, this message translates to:
  /// **'Grupos'**
  String get karnaughGroupsTitle;

  /// No description provided for @karnaughGroupCells.
  ///
  /// In es, this message translates to:
  /// **'{count} celdas'**
  String karnaughGroupCells(int count);

  /// No description provided for @karnaughConstant.
  ///
  /// In es, this message translates to:
  /// **'La función es constante: no hay grupos que formar.'**
  String get karnaughConstant;

  /// No description provided for @simplificationTab.
  ///
  /// In es, this message translates to:
  /// **'Simplificar'**
  String get simplificationTab;

  /// No description provided for @simplificationTitle.
  ///
  /// In es, this message translates to:
  /// **'Simplificación paso a paso'**
  String get simplificationTitle;

  /// No description provided for @simplificationDescription.
  ///
  /// In es, this message translates to:
  /// **'Aplica las leyes del álgebra proposicional para reducir la expresión a una forma más simple. La conmutatividad y la asociatividad se aplican implícitamente.'**
  String get simplificationDescription;

  /// No description provided for @simplificationAdGate.
  ///
  /// In es, this message translates to:
  /// **'Mira un breve video para desbloquear la simplificación paso a paso de esta expresión.'**
  String get simplificationAdGate;

  /// No description provided for @simplificationOriginal.
  ///
  /// In es, this message translates to:
  /// **'Expresión original'**
  String get simplificationOriginal;

  /// No description provided for @simplificationResult.
  ///
  /// In es, this message translates to:
  /// **'Resultado'**
  String get simplificationResult;

  /// No description provided for @simplificationAlreadySimple.
  ///
  /// In es, this message translates to:
  /// **'La expresión ya está en su forma más simple.'**
  String get simplificationAlreadySimple;

  /// No description provided for @simplificationStepCount.
  ///
  /// In es, this message translates to:
  /// **'{count} pasos'**
  String simplificationStepCount(int count);

  /// No description provided for @lawConditional.
  ///
  /// In es, this message translates to:
  /// **'Ley del condicional'**
  String get lawConditional;

  /// No description provided for @lawBiconditional.
  ///
  /// In es, this message translates to:
  /// **'Ley del bicondicional'**
  String get lawBiconditional;

  /// No description provided for @lawConverse.
  ///
  /// In es, this message translates to:
  /// **'Condicional inverso'**
  String get lawConverse;

  /// No description provided for @lawXorDefinition.
  ///
  /// In es, this message translates to:
  /// **'Definición de XOR'**
  String get lawXorDefinition;

  /// No description provided for @lawNandDefinition.
  ///
  /// In es, this message translates to:
  /// **'Definición de NAND'**
  String get lawNandDefinition;

  /// No description provided for @lawNorDefinition.
  ///
  /// In es, this message translates to:
  /// **'Definición de NOR'**
  String get lawNorDefinition;

  /// No description provided for @lawNegatedConditional.
  ///
  /// In es, this message translates to:
  /// **'Negación del condicional'**
  String get lawNegatedConditional;

  /// No description provided for @lawNegatedConverse.
  ///
  /// In es, this message translates to:
  /// **'Negación del condicional inverso'**
  String get lawNegatedConverse;

  /// No description provided for @lawNegatedBiconditional.
  ///
  /// In es, this message translates to:
  /// **'Negación del bicondicional'**
  String get lawNegatedBiconditional;

  /// No description provided for @lawTautologyOperator.
  ///
  /// In es, this message translates to:
  /// **'Operador tautología'**
  String get lawTautologyOperator;

  /// No description provided for @lawContradictionOperator.
  ///
  /// In es, this message translates to:
  /// **'Operador contradicción'**
  String get lawContradictionOperator;

  /// No description provided for @lawDoubleNegation.
  ///
  /// In es, this message translates to:
  /// **'Doble negación'**
  String get lawDoubleNegation;

  /// No description provided for @lawDeMorgan.
  ///
  /// In es, this message translates to:
  /// **'Leyes de De Morgan'**
  String get lawDeMorgan;

  /// No description provided for @lawNegationOfConstant.
  ///
  /// In es, this message translates to:
  /// **'Negación de constante'**
  String get lawNegationOfConstant;

  /// No description provided for @lawIdempotence.
  ///
  /// In es, this message translates to:
  /// **'Idempotencia'**
  String get lawIdempotence;

  /// No description provided for @lawIdentity.
  ///
  /// In es, this message translates to:
  /// **'Identidad'**
  String get lawIdentity;

  /// No description provided for @lawDomination.
  ///
  /// In es, this message translates to:
  /// **'Dominación'**
  String get lawDomination;

  /// No description provided for @lawComplement.
  ///
  /// In es, this message translates to:
  /// **'Complemento'**
  String get lawComplement;

  /// No description provided for @lawAbsorption.
  ///
  /// In es, this message translates to:
  /// **'Absorción'**
  String get lawAbsorption;

  /// No description provided for @lawFactorization.
  ///
  /// In es, this message translates to:
  /// **'Distributiva (factorización)'**
  String get lawFactorization;

  /// No description provided for @instagramPromoTitle.
  ///
  /// In es, this message translates to:
  /// **'¡Sígueme en Instagram!'**
  String get instagramPromoTitle;

  /// No description provided for @instagramPromoButton.
  ///
  /// In es, this message translates to:
  /// **'Seguir en Instagram'**
  String get instagramPromoButton;

  /// No description provided for @instagramPromoLater.
  ///
  /// In es, this message translates to:
  /// **'Quizás más tarde'**
  String get instagramPromoLater;

  /// No description provided for @a11yBackspace.
  ///
  /// In es, this message translates to:
  /// **'Borrar'**
  String get a11yBackspace;

  /// No description provided for @a11yToggleCase.
  ///
  /// In es, this message translates to:
  /// **'Mayúsculas o minúsculas'**
  String get a11yToggleCase;

  /// No description provided for @a11yEvaluate.
  ///
  /// In es, this message translates to:
  /// **'Calcular'**
  String get a11yEvaluate;

  /// No description provided for @a11yKarnaughMap.
  ///
  /// In es, this message translates to:
  /// **'Mapa de Karnaugh con {count} grupos'**
  String a11yKarnaughMap(int count);

  /// No description provided for @a11yKarnaughGroup.
  ///
  /// In es, this message translates to:
  /// **'Grupo {number}: {term}, {count} celdas'**
  String a11yKarnaughGroup(int number, String term, int count);

  /// No description provided for @example.
  ///
  /// In es, this message translates to:
  /// **'Ejemplo'**
  String get example;

  /// No description provided for @hapticFeedback.
  ///
  /// In es, this message translates to:
  /// **'Vibración al pulsar'**
  String get hapticFeedback;

  /// No description provided for @classifyMode.
  ///
  /// In es, this message translates to:
  /// **'Clasificar'**
  String get classifyMode;

  /// No description provided for @fillTableMode.
  ///
  /// In es, this message translates to:
  /// **'Completar la tabla'**
  String get fillTableMode;

  /// No description provided for @practiceType.
  ///
  /// In es, this message translates to:
  /// **'Tipo de práctica'**
  String get practiceType;

  /// No description provided for @fillTableInstruction.
  ///
  /// In es, this message translates to:
  /// **'Toca el valor de verdad de la última columna en cada fila.'**
  String get fillTableInstruction;

  /// No description provided for @verifyAnswers.
  ///
  /// In es, this message translates to:
  /// **'Verificar'**
  String get verifyAnswers;

  /// No description provided for @tablesCompleted.
  ///
  /// In es, this message translates to:
  /// **'Tablas'**
  String get tablesCompleted;

  /// No description provided for @accuracy.
  ///
  /// In es, this message translates to:
  /// **'Precisión'**
  String get accuracy;

  /// No description provided for @cellsCorrectOfTotal.
  ///
  /// In es, this message translates to:
  /// **'{correct}/{total} celdas correctas'**
  String cellsCorrectOfTotal(int correct, int total);

  /// No description provided for @proKarnaughBenefit.
  ///
  /// In es, this message translates to:
  /// **'Mapas de Karnaugh sin anuncios'**
  String get proKarnaughBenefit;

  /// No description provided for @proSimplificationBenefit.
  ///
  /// In es, this message translates to:
  /// **'Simplificación paso a paso al instante'**
  String get proSimplificationBenefit;

  /// No description provided for @proNormalFormsBenefit.
  ///
  /// In es, this message translates to:
  /// **'Formas normales (FND/FNC) sin esperas'**
  String get proNormalFormsBenefit;

  /// No description provided for @tableToExpression.
  ///
  /// In es, this message translates to:
  /// **'De tabla a expresión'**
  String get tableToExpression;

  /// No description provided for @tableToExpressionInstruction.
  ///
  /// In es, this message translates to:
  /// **'Marca en qué filas la función vale 1 y obtén su expresión mínima.'**
  String get tableToExpressionInstruction;

  /// No description provided for @mintermListHint.
  ///
  /// In es, this message translates to:
  /// **'Ej: 0, 1, 4, 5'**
  String get mintermListHint;

  /// No description provided for @openInCalculator.
  ///
  /// In es, this message translates to:
  /// **'Abrir en la calculadora'**
  String get openInCalculator;

  /// No description provided for @variableCount.
  ///
  /// In es, this message translates to:
  /// **'Variables'**
  String get variableCount;

  /// No description provided for @numberSystems.
  ///
  /// In es, this message translates to:
  /// **'Sistemas numéricos'**
  String get numberSystems;

  /// No description provided for @nbConvertTab.
  ///
  /// In es, this message translates to:
  /// **'Convertir'**
  String get nbConvertTab;

  /// No description provided for @nbOperateTab.
  ///
  /// In es, this message translates to:
  /// **'Operar'**
  String get nbOperateTab;

  /// No description provided for @nbBaseBinary.
  ///
  /// In es, this message translates to:
  /// **'Binario'**
  String get nbBaseBinary;

  /// No description provided for @nbBaseOctal.
  ///
  /// In es, this message translates to:
  /// **'Octal'**
  String get nbBaseOctal;

  /// No description provided for @nbBaseDecimal.
  ///
  /// In es, this message translates to:
  /// **'Decimal'**
  String get nbBaseDecimal;

  /// No description provided for @nbBaseHex.
  ///
  /// In es, this message translates to:
  /// **'Hexadecimal'**
  String get nbBaseHex;

  /// No description provided for @nbNumberIn.
  ///
  /// In es, this message translates to:
  /// **'Número en {base}'**
  String nbNumberIn(String base);

  /// No description provided for @nbProcedure.
  ///
  /// In es, this message translates to:
  /// **'Procedimiento'**
  String get nbProcedure;

  /// No description provided for @nbToDecimal.
  ///
  /// In es, this message translates to:
  /// **'{base} → decimal (potencias de {radix})'**
  String nbToDecimal(String base, String radix);

  /// No description provided for @nbFromDecimal.
  ///
  /// In es, this message translates to:
  /// **'Decimal → {base} (divisiones entre {radix})'**
  String nbFromDecimal(String base, String radix);

  /// No description provided for @nbTwosComplement.
  ///
  /// In es, this message translates to:
  /// **'Complemento a 2'**
  String get nbTwosComplement;

  /// No description provided for @nbBitsCount.
  ///
  /// In es, this message translates to:
  /// **'{count} bits'**
  String nbBitsCount(String count);

  /// No description provided for @nbTwosNegative.
  ///
  /// In es, this message translates to:
  /// **'Se invierten los bits de {value} y se suma 1.'**
  String nbTwosNegative(String value);

  /// No description provided for @nbTwosPositive.
  ///
  /// In es, this message translates to:
  /// **'Positivo: el bit de signo es 0.'**
  String get nbTwosPositive;

  /// No description provided for @nbTwosOutOfRange.
  ///
  /// In es, this message translates to:
  /// **'No cabe en {bits} bits (rango {min} a {max}).'**
  String nbTwosOutOfRange(String bits, String min, String max);

  /// No description provided for @nbFirstNumber.
  ///
  /// In es, this message translates to:
  /// **'Primer número'**
  String get nbFirstNumber;

  /// No description provided for @nbSecondNumber.
  ///
  /// In es, this message translates to:
  /// **'Segundo número'**
  String get nbSecondNumber;

  /// No description provided for @nbShiftPositions.
  ///
  /// In es, this message translates to:
  /// **'Posiciones (decimal)'**
  String get nbShiftPositions;

  /// No description provided for @nbRemainder.
  ///
  /// In es, this message translates to:
  /// **'Residuo: {value}'**
  String nbRemainder(String value);

  /// No description provided for @nbBitwise.
  ///
  /// In es, this message translates to:
  /// **'Bit a bit'**
  String get nbBitwise;

  /// No description provided for @nbCopyValue.
  ///
  /// In es, this message translates to:
  /// **'Copiar {base}'**
  String nbCopyValue(String base);

  /// No description provided for @nbValueCopied.
  ///
  /// In es, this message translates to:
  /// **'{base} copiado'**
  String nbValueCopied(String base);

  /// No description provided for @nbDivisionLine.
  ///
  /// In es, this message translates to:
  /// **'{dividend} ÷ {radix} = {quotient}   residuo {remainder}'**
  String nbDivisionLine(
    String dividend,
    String radix,
    String quotient,
    String remainder,
  );

  /// No description provided for @nbRemaindersUp.
  ///
  /// In es, this message translates to:
  /// **'Residuos de abajo hacia arriba: {digits}'**
  String nbRemaindersUp(String digits);

  /// No description provided for @nbOpAdd.
  ///
  /// In es, this message translates to:
  /// **'Suma'**
  String get nbOpAdd;

  /// No description provided for @nbOpSubtract.
  ///
  /// In es, this message translates to:
  /// **'Resta'**
  String get nbOpSubtract;

  /// No description provided for @nbOpMultiply.
  ///
  /// In es, this message translates to:
  /// **'Multiplicación'**
  String get nbOpMultiply;

  /// No description provided for @nbOpDivide.
  ///
  /// In es, this message translates to:
  /// **'División entera'**
  String get nbOpDivide;

  /// No description provided for @nbOpBitwise.
  ///
  /// In es, this message translates to:
  /// **'{name} bit a bit'**
  String nbOpBitwise(String name);

  /// No description provided for @nbOpShiftLeft.
  ///
  /// In es, this message translates to:
  /// **'Desplazar a la izquierda'**
  String get nbOpShiftLeft;

  /// No description provided for @nbOpShiftRight.
  ///
  /// In es, this message translates to:
  /// **'Desplazar a la derecha'**
  String get nbOpShiftRight;

  /// No description provided for @nbShare.
  ///
  /// In es, this message translates to:
  /// **'Compartir'**
  String get nbShare;

  /// No description provided for @nbErrorEmptyNumber.
  ///
  /// In es, this message translates to:
  /// **'Escribe un número.'**
  String get nbErrorEmptyNumber;

  /// No description provided for @nbErrorInvalidDigit.
  ///
  /// In es, this message translates to:
  /// **'“{digit}” no es un dígito válido en esta base.'**
  String nbErrorInvalidDigit(String digit);

  /// No description provided for @nbErrorBitwiseNegative.
  ///
  /// In es, this message translates to:
  /// **'Las operaciones bit a bit usan números no negativos.'**
  String get nbErrorBitwiseNegative;

  /// No description provided for @nbErrorDivisionByZero.
  ///
  /// In es, this message translates to:
  /// **'No se puede dividir entre cero.'**
  String get nbErrorDivisionByZero;

  /// No description provided for @nbErrorShiftTooLarge.
  ///
  /// In es, this message translates to:
  /// **'Desplazamiento demasiado grande.'**
  String get nbErrorShiftTooLarge;

  /// No description provided for @circuitTab.
  ///
  /// In es, this message translates to:
  /// **'Circuito'**
  String get circuitTab;

  /// No description provided for @circuitTitle.
  ///
  /// In es, this message translates to:
  /// **'Circuito lógico'**
  String get circuitTitle;

  /// No description provided for @circuitCommon.
  ///
  /// In es, this message translates to:
  /// **'Común'**
  String get circuitCommon;

  /// No description provided for @circuitNandOnly.
  ///
  /// In es, this message translates to:
  /// **'Solo NAND'**
  String get circuitNandOnly;

  /// No description provided for @circuitNorOnly.
  ///
  /// In es, this message translates to:
  /// **'Solo NOR'**
  String get circuitNorOnly;

  /// No description provided for @circuitSimplified.
  ///
  /// In es, this message translates to:
  /// **'Simplificado'**
  String get circuitSimplified;

  /// No description provided for @circuitOriginal.
  ///
  /// In es, this message translates to:
  /// **'Original'**
  String get circuitOriginal;

  /// No description provided for @circuitCommonSimplifiedDesc.
  ///
  /// In es, this message translates to:
  /// **'Suma de productos mínima con AND, OR y NOT.'**
  String get circuitCommonSimplifiedDesc;

  /// No description provided for @circuitCommonOriginalDesc.
  ///
  /// In es, this message translates to:
  /// **'Sigue la estructura de la expresión tal como la escribiste.'**
  String get circuitCommonOriginalDesc;

  /// No description provided for @circuitNandDesc.
  ///
  /// In es, this message translates to:
  /// **'Forma NAND–NAND: la suma de productos mínima con una sola clase de compuerta.'**
  String get circuitNandDesc;

  /// No description provided for @circuitNorDesc.
  ///
  /// In es, this message translates to:
  /// **'Forma NOR–NOR: el producto de sumas mínimo con una sola clase de compuerta.'**
  String get circuitNorDesc;

  /// No description provided for @circuitNandOriginalDesc.
  ///
  /// In es, this message translates to:
  /// **'La expresión original construida solo con compuertas NAND.'**
  String get circuitNandOriginalDesc;

  /// No description provided for @circuitNorOriginalDesc.
  ///
  /// In es, this message translates to:
  /// **'La expresión original construida solo con compuertas NOR.'**
  String get circuitNorOriginalDesc;

  /// No description provided for @circuitNoMinimal.
  ///
  /// In es, this message translates to:
  /// **'La versión simplificada está disponible con 2 a 5 variables.'**
  String get circuitNoMinimal;

  /// No description provided for @circuitZoomHint.
  ///
  /// In es, this message translates to:
  /// **'Pellizca para hacer zoom. Toca una entrada para cambiar su valor.'**
  String get circuitZoomHint;

  /// No description provided for @circuitGates.
  ///
  /// In es, this message translates to:
  /// **'Compuertas'**
  String get circuitGates;

  /// No description provided for @circuitGateInputs.
  ///
  /// In es, this message translates to:
  /// **'Entradas de compuertas'**
  String get circuitGateInputs;

  /// No description provided for @circuitOutput.
  ///
  /// In es, this message translates to:
  /// **'Salida'**
  String get circuitOutput;

  /// No description provided for @circuitSwitches.
  ///
  /// In es, this message translates to:
  /// **'Interruptores'**
  String get circuitSwitches;

  /// No description provided for @circuitAdGate.
  ///
  /// In es, this message translates to:
  /// **'Mira un breve video para desbloquear el circuito lógico de esta expresión.'**
  String get circuitAdGate;

  /// No description provided for @simTitle.
  ///
  /// In es, this message translates to:
  /// **'Simulador de circuitos'**
  String get simTitle;

  /// No description provided for @simPartSwitch.
  ///
  /// In es, this message translates to:
  /// **'Interruptor'**
  String get simPartSwitch;

  /// No description provided for @simPartLed.
  ///
  /// In es, this message translates to:
  /// **'LED'**
  String get simPartLed;

  /// No description provided for @simPartConstant.
  ///
  /// In es, this message translates to:
  /// **'Constante'**
  String get simPartConstant;

  /// No description provided for @simPartGate.
  ///
  /// In es, this message translates to:
  /// **'Compuerta {name}'**
  String simPartGate(String name);

  /// No description provided for @simAddPart.
  ///
  /// In es, this message translates to:
  /// **'Agregar {name}'**
  String simAddPart(String name);

  /// No description provided for @simEmpty.
  ///
  /// In es, this message translates to:
  /// **'Agrega interruptores, compuertas y un LED desde la barra inferior para empezar.'**
  String get simEmpty;

  /// No description provided for @simWireHint.
  ///
  /// In es, this message translates to:
  /// **'Toca la entrada a la que quieres conectar el cable.'**
  String get simWireHint;

  /// No description provided for @simHowTo.
  ///
  /// In es, this message translates to:
  /// **'Cómo usarlo'**
  String get simHowTo;

  /// No description provided for @simHowToTitle.
  ///
  /// In es, this message translates to:
  /// **'Cómo usar el simulador'**
  String get simHowToTitle;

  /// No description provided for @simHowToBody.
  ///
  /// In es, this message translates to:
  /// **'• Agrega piezas desde la barra inferior.\n• Arrastra una pieza para moverla.\n• Toca la salida de una pieza (derecha) y luego una entrada (izquierda) para conectarlas.\n• Toca una entrada conectada para soltar su cable.\n• Toca un interruptor para cambiar su valor.\n• Mantén presionada una pieza para cambiar sus entradas o eliminarla.\n• Pellizca para hacer zoom y arrastra el fondo para moverte.\n\nEl tablero se guarda automáticamente.'**
  String get simHowToBody;

  /// No description provided for @simGotIt.
  ///
  /// In es, this message translates to:
  /// **'Entendido'**
  String get simGotIt;

  /// No description provided for @simClearBoard.
  ///
  /// In es, this message translates to:
  /// **'Vaciar tablero'**
  String get simClearBoard;

  /// No description provided for @simClearTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Vaciar el tablero?'**
  String get simClearTitle;

  /// No description provided for @simClearBody.
  ///
  /// In es, this message translates to:
  /// **'Se quitarán todas las piezas.'**
  String get simClearBody;

  /// No description provided for @simClear.
  ///
  /// In es, this message translates to:
  /// **'Vaciar'**
  String get simClear;

  /// No description provided for @simInputs.
  ///
  /// In es, this message translates to:
  /// **'Entradas'**
  String get simInputs;

  /// No description provided for @simRemoveConnections.
  ///
  /// In es, this message translates to:
  /// **'Quitar sus conexiones'**
  String get simRemoveConnections;

  /// No description provided for @simDeletePart.
  ///
  /// In es, this message translates to:
  /// **'Eliminar pieza'**
  String get simDeletePart;

  /// No description provided for @simReplaceTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Reemplazar el tablero?'**
  String get simReplaceTitle;

  /// No description provided for @simReplaceBody.
  ///
  /// In es, this message translates to:
  /// **'El simulador tiene un circuito guardado. Si cargas el nuevo, se perderá.'**
  String get simReplaceBody;

  /// No description provided for @simKeep.
  ///
  /// In es, this message translates to:
  /// **'Conservar'**
  String get simKeep;

  /// No description provided for @simReplace.
  ///
  /// In es, this message translates to:
  /// **'Reemplazar'**
  String get simReplace;

  /// No description provided for @simOpenInSimulator.
  ///
  /// In es, this message translates to:
  /// **'Abrir en el simulador'**
  String get simOpenInSimulator;

  /// No description provided for @ttxCycleHint.
  ///
  /// In es, this message translates to:
  /// **'Toca una celda de salida para cambiarla entre 0, 1 y X. X («no importa») se agrupa solo si acorta la expresión.'**
  String get ttxCycleHint;

  /// No description provided for @ttxOutputs.
  ///
  /// In es, this message translates to:
  /// **'Salidas'**
  String get ttxOutputs;

  /// No description provided for @ttxAddOutput.
  ///
  /// In es, this message translates to:
  /// **'Agregar salida'**
  String get ttxAddOutput;

  /// No description provided for @ttxRemoveOutput.
  ///
  /// In es, this message translates to:
  /// **'Quitar la salida {name}'**
  String ttxRemoveOutput(String name);

  /// No description provided for @ttxAllOutputs.
  ///
  /// In es, this message translates to:
  /// **'Todas las salidas'**
  String get ttxAllOutputs;

  /// No description provided for @shareImage.
  ///
  /// In es, this message translates to:
  /// **'Compartir imagen'**
  String get shareImage;

  /// No description provided for @shareImageError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo compartir la imagen.'**
  String get shareImageError;

  /// No description provided for @theoryLogicGate.
  ///
  /// In es, this message translates to:
  /// **'Compuerta lógica'**
  String get theoryLogicGate;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'de',
    'en',
    'es',
    'fr',
    'hi',
    'it',
    'ja',
    'pt',
    'ru',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'hi':
      return AppLocalizationsHi();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'pt':
      return AppLocalizationsPt();
    case 'ru':
      return AppLocalizationsRu();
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
