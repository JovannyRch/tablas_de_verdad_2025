import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tablas_de_verdad_2025/l10n/app_localizations.dart';
import 'package:tablas_de_verdad_2025/screens/number_systems_screen.dart';

Widget _app(Locale locale) => MaterialApp(
  locale: locale,
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  home: const NumberSystemsScreen(),
);

void main() {
  testWidgets('converts the typed number into every base', (tester) async {
    await tester.pumpWidget(_app(const Locale('es')));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField).first, '255');
    await tester.pump();

    expect(find.text('1111 1111'), findsOneWidget);
    expect(find.text('377'), findsOneWidget);
    expect(find.text('FF'), findsOneWidget);
    expect(find.text('Procedimiento'), findsOneWidget);
  });

  testWidgets('shows a localized error for division by zero', (tester) async {
    await tester.pumpWidget(_app(const Locale('es')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Operar'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('÷'));
    await tester.enterText(find.byType(TextField).at(1), '0');
    await tester.pump();

    expect(find.text('No se puede dividir entre cero.'), findsOneWidget);
  });

  testWidgets('bitwise AND shows the bit-by-bit layout', (tester) async {
    await tester.pumpWidget(_app(const Locale('ja')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('演算'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('AND'));
    await tester.pump();
    await tester.scrollUntilVisible(
      find.text('ビットごと'),
      200,
      scrollable: find.byType(Scrollable).last,
    );

    expect(find.text('ビットごと'), findsOneWidget);
    // 1100 AND 1010 = 1000
    expect(find.textContaining('1000'), findsWidgets);
    expect(tester.takeException(), isNull);
  });
}
