import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tablas_de_verdad_2025/class/circuit.dart';
import 'package:tablas_de_verdad_2025/class/operator.dart';
import 'package:tablas_de_verdad_2025/class/truth_table.dart';
import 'package:tablas_de_verdad_2025/const/colors.dart';
import 'package:tablas_de_verdad_2025/l10n/app_localizations.dart';
import 'package:tablas_de_verdad_2025/model/operator_theory.dart';
import 'package:tablas_de_verdad_2025/model/settings_model.dart';
import 'package:tablas_de_verdad_2025/screens/simulator_screen.dart';
import 'package:tablas_de_verdad_2025/screens/table_to_expression_screen.dart';
import 'package:tablas_de_verdad_2025/service/purchase_service.dart';
import 'package:tablas_de_verdad_2025/utils/share_image.dart';
import 'package:tablas_de_verdad_2025/widget/circuit_panel.dart';
import 'package:tablas_de_verdad_2025/widget/theory_card.dart';

const _pngMagic = [0x89, 0x50, 0x4E, 0x47];

/// Stands in for the store: real async work in these tests would otherwise
/// reach the billing plugin, which has no platform side here.
class _NoStore extends Fake implements PurchaseService {}

Widget _app(Widget home) => ChangeNotifierProvider<Settings>(
  create: (_) => Settings(purchaseService: _NoStore()),
  child: MaterialApp(
    locale: const Locale('en'),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    theme: buildLightTheme(kSeedColor),
    home: home,
  ),
);

void _bigSurface(WidgetTester tester) {
  tester.view.physicalSize = const Size(1200, 3600);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}

void main() {
  late List<ImagePayload> shared;

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    shared = [];
    ImageSharing.handler = (payload) async => shared.add(payload);
  });

  /// Taps [button] and waits for the PNG to be built (real async work).
  Future<ImagePayload> shareVia(WidgetTester tester, Finder button) async {
    await tester.ensureVisible(button);
    await tester.pumpAndSettle();
    await tester.runAsync(() async {
      await tester.tap(button);
      for (var i = 0; i < 50 && shared.isEmpty; i++) {
        await Future<void>.delayed(const Duration(milliseconds: 20));
      }
    });
    await tester.pump();
    expect(shared, hasLength(1));
    expect(shared.single.png.take(4), _pngMagic);
    return shared.single;
  }

  testWidgets('the circuit tab shares a PNG with its expression', (
    tester,
  ) async {
    _bigSurface(tester);
    final table = TruthTable('p∧q', 'en')..makeAll();
    await tester.pumpWidget(
      _app(
        Scaffold(
          body: SingleChildScrollView(child: CircuitPanel(truthTable: table)),
        ),
      ),
    );
    await tester.pumpAndSettle();

    final payload = await shareVia(
      tester,
      find.widgetWithText(OutlinedButton, 'Share image'),
    );
    expect(payload.fileName, 'circuit.png');
    expect(payload.text, 'f = p ∧ q');
  });

  testWidgets('the simulator shares its board', (tester) async {
    final circuit = Circuit.single(GateType.and);
    await tester.pumpWidget(_app(SimulatorScreen(circuit: circuit)));
    await tester.pumpAndSettle();

    final payload = await shareVia(tester, find.byTooltip('Share image'));
    expect(payload.fileName, 'simulator.png');
  });

  testWidgets('the share button is off on an empty board', (tester) async {
    await tester.pumpWidget(_app(const SimulatorScreen()));
    await tester.pumpAndSettle();
    final button = tester.widget<IconButton>(
      find.widgetWithIcon(IconButton, Icons.share_rounded),
    );
    expect(button.onPressed, isNull);
  });

  testWidgets('table to expression shares the map', (tester) async {
    _bigSurface(tester);
    await tester.pumpWidget(_app(const TableToExpressionScreen()));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('ttx-minterms')), '0,1,4,5');
    await tester.pumpAndSettle();

    final payload = await shareVia(
      tester,
      find.widgetWithText(OutlinedButton, 'Share image'),
    );
    expect(payload.fileName, 'karnaugh.png');
    expect(payload.text, 'F = ¬B');
  });

  testWidgets('a failed share shows a message instead of crashing', (
    tester,
  ) async {
    ImageSharing.handler = (_) async => throw Exception('no share target');
    final circuit = Circuit.single(GateType.or);
    await tester.pumpWidget(_app(SimulatorScreen(circuit: circuit)));
    await tester.pumpAndSettle();
    await tester.runAsync(() async {
      await tester.tap(find.byTooltip('Share image'));
      await Future<void>.delayed(const Duration(milliseconds: 500));
    });
    await tester.pump();
    expect(find.text("Couldn't share the image."), findsOneWidget);
  });

  group('logic gates in theory cards', () {
    Future<void> pumpCard(WidgetTester tester, Operator op) async {
      final theory = OperatorTheory.forOperator(op, 'en')!;
      await tester.pumpWidget(
        _app(
          Scaffold(body: TheoryCard(theory: theory, operatorName: op.enName)),
        ),
      );
      await tester.pumpAndSettle();
    }

    testWidgets('AND shows its gate', (tester) async {
      await pumpCard(tester, Operators.AND);
      expect(find.text('LOGIC GATE'), findsOneWidget);
      expect(find.text('AND'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('the biconditional is an XNOR gate', (tester) async {
      await pumpCard(tester, Operators.BICODICIONAL);
      expect(find.text('XNOR'), findsOneWidget);
    });

    testWidgets('implication has no single gate', (tester) async {
      await pumpCard(tester, Operators.CODICIONAL);
      expect(find.text('LOGIC GATE'), findsNothing);
    });

    test('operator → gate mapping', () {
      expect(gateForOperator('¬'), GateType.not);
      expect(gateForOperator('⊼'), GateType.nand);
      expect(gateForOperator('↓'), GateType.nor);
      expect(gateForOperator('⇎'), GateType.xor);
      expect(gateForOperator('⇒'), isNull);
    });
  });

  test('Circuit.single wires one gate to its inputs', () {
    final not = Circuit.single(GateType.not);
    expect(not.inputs.map((g) => g.label), ['p']);
    expect(not.gateCount, 1);
    final nand = Circuit.single(GateType.nand);
    expect(nand.inputs.map((g) => g.label), ['p', 'q']);
    expect(nand.simulate({'p': true, 'q': true})[nand.output.id], isFalse);
  });
}
