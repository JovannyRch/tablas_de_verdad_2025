import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tablas_de_verdad_2025/class/truth_table.dart';
import 'package:tablas_de_verdad_2025/const/colors.dart';
import 'package:tablas_de_verdad_2025/l10n/app_localizations.dart';
import 'package:tablas_de_verdad_2025/widget/circuit_panel.dart';

Future<void> _pump(
  WidgetTester tester,
  String expression, {
  ThemeMode mode = ThemeMode.light,
}) async {
  tester.view.physicalSize = const Size(1080, 2400);
  tester.view.devicePixelRatio = 2.5;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  final table = TruthTable(expression, 'en');
  expect(table.makeAll(), isTrue);
  await tester.pumpWidget(
    MaterialApp(
      locale: const Locale('en'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      theme: buildLightTheme(kSeedColor),
      darkTheme: buildDarkTheme(kSeedColor),
      themeMode: mode,
      home: Scaffold(
        body: SingleChildScrollView(child: CircuitPanel(truthTable: table)),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

/// The value shown in the "Output" stat tile.
String _output(WidgetTester tester) {
  final tile = find.ancestor(
    of: find.text('Output'),
    matching: find.byType(Column),
  );
  final texts = tester.widgetList<Text>(
    find.descendant(of: tile.first, matching: find.byType(Text)),
  );
  return texts.first.data!;
}

void main() {
  for (final mode in [ThemeMode.light, ThemeMode.dark]) {
    testWidgets('draws the simplified circuit in ${mode.name} mode', (
      tester,
    ) async {
      await _pump(tester, '(p∧q)∨(p∧¬q)', mode: mode);
      expect(tester.takeException(), isNull);
      // (p∧q)∨(p∧¬q) simplifies to p.
      expect(find.text('f = p'), findsOneWidget);
      expect(find.text('Simplified'), findsOneWidget);
    });
  }

  testWidgets('switches drive the output', (tester) async {
    await _pump(tester, 'p∧q');
    expect(_output(tester), '0');

    await tester.tap(find.text('p = 0'));
    await tester.pump();
    expect(_output(tester), '0');

    await tester.tap(find.text('q = 0'));
    await tester.pump();
    expect(find.text('p = 1'), findsOneWidget);
    expect(find.text('q = 1'), findsOneWidget);
    expect(_output(tester), '1');
  });

  testWidgets('switches to NAND-only and NOR-only', (tester) async {
    await _pump(tester, 'p⇒q');

    await tester.tap(find.text('NAND only'));
    await tester.pumpAndSettle();
    expect(find.textContaining('NAND–NAND'), findsOneWidget);
    expect(find.text('Simplified'), findsNothing);

    await tester.tap(find.text('NOR only'));
    await tester.pumpAndSettle();
    expect(find.textContaining('NOR–NOR'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('six variables fall back to the original expression', (
    tester,
  ) async {
    await _pump(tester, 'p∧q∧r∧s∧t∧u');
    expect(
      find.text('The simplified version is available with 2 to 5 variables.'),
      findsOneWidget,
    );
    expect(find.text('Simplified'), findsNothing);
    expect(tester.takeException(), isNull);
  });
}
