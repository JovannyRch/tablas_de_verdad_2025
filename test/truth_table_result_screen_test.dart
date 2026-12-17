import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tablas_de_verdad_2025/class/step_proccess.dart';
import 'package:tablas_de_verdad_2025/class/truth_table.dart';
import 'package:tablas_de_verdad_2025/const/colors.dart';
import 'package:tablas_de_verdad_2025/l10n/app_localizations.dart';
import 'package:tablas_de_verdad_2025/model/settings_model.dart';
import 'package:tablas_de_verdad_2025/screens/truth_table_result_screen.dart';
import 'package:tablas_de_verdad_2025/utils/utils.dart';

/// Builds the screen the same way `goToResult()` does.
TruthTableResultScreen _screenFor(String expression) {
  final table = TruthTable(expression, 'en');
  expect(table.makeAll(), isTrue, reason: table.errorMessage);
  final steps =
      table.steps.map((step) {
        final keys = getColumnsKeys(step);
        return TruthTableStep(
          title: StepProcess.displayOperand(step.variable1),
          headers: [...keys, 'Result'],
          rows: getRows(table, keys, step),
          stepProcess: step,
        );
      }).toList();
  return TruthTableResultScreen(
    steps: steps,
    truthTable: table,
    expression: table.initialInfix,
  );
}

void main() {
  // Regression: the result banner cast theme colors to MaterialColor and
  // crashed on every result once the screen moved to theme roles.
  for (final brightness in Brightness.values) {
    for (final expression in ['p∨¬p', 'p∧¬p', 'p∧q']) {
      testWidgets('opens $expression in ${brightness.name} mode', (
        tester,
      ) async {
        SharedPreferences.setMockInitialValues({});
        await tester.pumpWidget(
          ChangeNotifierProvider<Settings>(
            create: (_) => Settings(),
            child: MaterialApp(
              locale: const Locale('en'),
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              theme: buildLightTheme(kSeedColor),
              darkTheme: buildDarkTheme(kSeedColor),
              themeMode:
                  brightness == Brightness.dark
                      ? ThemeMode.dark
                      : ThemeMode.light,
              home: _screenFor(expression),
            ),
          ),
        );
        await tester.pump(const Duration(milliseconds: 500));

        expect(tester.takeException(), isNull);
        expect(find.byType(TruthTableResultScreen), findsOneWidget);
      });
    }
  }
}
