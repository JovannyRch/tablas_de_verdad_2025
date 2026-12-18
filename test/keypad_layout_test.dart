import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tablas_de_verdad_2025/const/calculator.dart';
import 'package:tablas_de_verdad_2025/l10n/app_localizations.dart';
import 'package:tablas_de_verdad_2025/model/settings_model.dart';
import 'package:tablas_de_verdad_2025/service/purchase_service.dart';
import 'package:tablas_de_verdad_2025/widget/keypad.dart';

class _NoStore extends Fake implements PurchaseService {}

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  Future<void> pumpKeypad(WidgetTester tester, double height) async {
    await tester.pumpWidget(
      ChangeNotifierProvider<Settings>(
        create: (_) => Settings(purchaseService: _NoStore()),
        child: MaterialApp(
          locale: const Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: Align(
              alignment: Alignment.topCenter,
              child: SizedBox(
                width: 400,
                height: height,
                child: TruthKeypad(
                  onTap: (_) {},
                  onBackspace: () {},
                  onClear: () {},
                  onToggleAa: () {},
                  onEvaluate: () {},
                  calculatorCase: Case.lower,
                ),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pump();
  }

  // Heights a squeezed keypad goes through while the system keyboard slides
  // up: none may overflow.
  for (final height in [420.0, 260.0, 200.0, 150.0, 120.0, 80.0, 60.0]) {
    testWidgets('no overflow at ${height.toInt()}dp', (tester) async {
      await pumpKeypad(tester, height);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('a squeezed keypad hides its keys but keeps Calculate', (
    tester,
  ) async {
    await pumpKeypad(tester, 120);
    expect(find.byIcon(Icons.backspace_outlined), findsNothing);
    expect(find.byIcon(Icons.calculate_outlined), findsOneWidget);

    await pumpKeypad(tester, 420);
    expect(find.byIcon(Icons.backspace_outlined), findsOneWidget);
  });
}
