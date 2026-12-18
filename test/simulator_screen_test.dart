import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tablas_de_verdad_2025/class/circuit.dart';
import 'package:tablas_de_verdad_2025/class/truth_table.dart';
import 'package:tablas_de_verdad_2025/const/colors.dart';
import 'package:tablas_de_verdad_2025/l10n/app_localizations.dart';
import 'package:tablas_de_verdad_2025/screens/simulator_screen.dart';
import 'package:tablas_de_verdad_2025/widget/circuit_view.dart';

Widget _app(Widget home, {ThemeMode mode = ThemeMode.light}) => MaterialApp(
  locale: const Locale('en'),
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  theme: buildLightTheme(kSeedColor),
  darkTheme: buildDarkTheme(kSeedColor),
  themeMode: mode,
  home: home,
);

Circuit _circuitFor(String expression) {
  final table = TruthTable(expression, 'en')..makeAll();
  return CircuitSources.fromPostfix(
    postfix: table.postfix,
    tableVariables: table.variables,
    minterms: {
      for (final row in table.table)
        if (row.result == '1') row.index,
    },
  ).build(CircuitKind.common, simplified: false);
}

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  final board = find.byWidgetPredicate(
    (w) =>
        w is CustomPaint && w.painter.runtimeType.toString() == '_BoardPainter',
  );
  dynamic painter(WidgetTester tester) =>
      tester.widget<CustomPaint>(board).painter;

  testWidgets('loads a circuit and the switch turns the LED off', (
    tester,
  ) async {
    final circuit = _circuitFor('¬p');
    final layout = CircuitLayout(circuit);
    await tester.pumpWidget(
      _app(SimulatorScreen(circuit: circuit, positions: layout.gatePositions)),
    );
    await tester.pumpAndSettle();

    final parts = painter(tester).board.parts as List;
    expect(parts.length, 3); // switch, NOT, LED
    final led = parts.last;
    expect((painter(tester).values as Map)[led.id], isTrue);

    // Center of switch p, in screen coordinates (board starts at 24, 24).
    final origin = tester.getTopLeft(board);
    final world = layout.gatePositions[0]! + const Offset(20, 17);
    await tester.tapAt(origin + const Offset(24, 24) + world);
    await tester.pumpAndSettle();
    expect((painter(tester).values as Map)[led.id], isFalse);
  });

  testWidgets('the palette adds parts and the board can be cleared', (
    tester,
  ) async {
    await tester.pumpWidget(_app(const SimulatorScreen()));
    await tester.pumpAndSettle();
    expect(find.textContaining('Add switches'), findsOneWidget);

    await tester.tap(find.text('Switch'));
    await tester.tap(find.text('LED'));
    await tester.pump();
    expect((painter(tester).board.parts as List).length, 2);

    await tester.tap(find.byTooltip('Clear board'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Clear'));
    await tester.pumpAndSettle();
    expect((painter(tester).board.parts as List), isEmpty);
  });

  testWidgets('the board survives reopening', (tester) async {
    await tester.pumpWidget(_app(const SimulatorScreen()));
    await tester.pumpAndSettle();
    await tester.tap(find.text('AND'));
    await tester.pump();

    await tester.pumpWidget(const SizedBox());
    await tester.pumpWidget(_app(const SimulatorScreen()));
    await tester.pumpAndSettle();
    expect((painter(tester).board.parts as List).length, 1);
  });

  testWidgets('renders in dark mode', (tester) async {
    final circuit = _circuitFor('p∧q');
    await tester.pumpWidget(
      _app(
        SimulatorScreen(
          circuit: circuit,
          positions: CircuitLayout(circuit).gatePositions,
        ),
        mode: ThemeMode.dark,
      ),
    );
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect((painter(tester).board.parts as List).length, 4); // p, q, AND, LED
  });
}
