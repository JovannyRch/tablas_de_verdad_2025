import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tablas_de_verdad_2025/l10n/app_localizations.dart';
import 'package:tablas_de_verdad_2025/model/settings_model.dart';
import 'package:tablas_de_verdad_2025/screens/table_to_expression_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tablas_de_verdad_2025/class/karnaugh_map.dart';
import 'package:tablas_de_verdad_2025/class/truth_table.dart';
import 'package:tablas_de_verdad_2025/utils/minterm_input.dart';

/// Evaluates [expression] over the full [vars] space and returns the row
/// indices where it is 1, using the same MSB-first indexing `KarnaughSolver`
/// uses for minterms.
///
/// A minimized expression drops the variables it doesn't need (`Σm(0,1,4,5)`
/// over A,B,C is just `¬B`), which would otherwise build a smaller table with
/// different row indices. Conjoining a tautology per missing variable pins the
/// table back to the full space without changing what the expression means.
Set<int> _mintermsOf(String expression, List<String> vars) {
  var expr = expression;
  for (final v in vars) {
    if (!expr.contains(v)) expr = '($expr) ∧ ($v ∨ ¬$v)';
  }
  final tt = TruthTable(expr, 'en');
  expect(tt.makeAll(), isTrue, reason: tt.errorMessage);
  expect(tt.variables, vars, reason: 'expected the full variable space');
  return {
    for (final row in tt.table)
      if (row.result == '1') row.index,
  };
}

void main() {
  group('parseMintermList', () {
    test('parses a plain comma-separated list', () {
      expect(parseMintermList('0, 1, 4, 5', rowCount: 8), {0, 1, 4, 5});
    });

    test('ignores Σm(...) decoration and any separator', () {
      expect(parseMintermList('Σm(0,1,4,5)', rowCount: 8), {0, 1, 4, 5});
      expect(parseMintermList('m0 m1 m4', rowCount: 8), {0, 1, 4});
      expect(parseMintermList('0;1;4', rowCount: 8), {0, 1, 4});
    });

    test('drops indices past the last row', () {
      // 3 variables = rows 0..7, so 8 and 12 address nothing.
      expect(parseMintermList('0, 8, 12', rowCount: 8), {0});
    });

    test('deduplicates repeats', () {
      expect(parseMintermList('1,1,1', rowCount: 4), {1});
    });

    test('returns empty for text with no digits', () {
      expect(parseMintermList('', rowCount: 4), isEmpty);
      expect(parseMintermList('Σm()', rowCount: 4), isEmpty);
    });
  });

  group('formatMintermList', () {
    test('sorts and comma-separates', () {
      expect(formatMintermList({4, 0, 1}), '0, 1, 4');
    });

    test('round-trips through the parser', () {
      const original = {0, 3, 5, 6};
      expect(
        parseMintermList(formatMintermList(original), rowCount: 8),
        original,
      );
    });
  });

  group('clampMinterms', () {
    test('keeps only rows that still exist after shrinking', () {
      // 3 vars → 2 vars: rows 4..7 disappear.
      expect(clampMinterms({0, 2, 5, 7}, rowCount: 4), {0, 2});
    });

    test('leaves everything when growing', () {
      expect(clampMinterms({0, 2}, rowCount: 16), {0, 2});
    });
  });

  group('table → expression round trip', () {
    /// The screen's contract: whatever rows the user marks, the minimized
    /// expression must be 1 on exactly those rows and no others.
    void expectRoundTrip(List<String> vars, Set<int> minterms) {
      for (final form in KarnaughForm.values) {
        final result = KarnaughSolver.solve(
          variables: vars,
          minterms: minterms,
          form: form,
        );
        expect(
          _mintermsOf(result.expression, vars),
          minterms,
          reason:
              '${form.name} of $minterms over $vars gave "${result.expression}"',
        );
      }
    }

    test('2 variables', () {
      expectRoundTrip(['A', 'B'], {2, 3});
      expectRoundTrip(['A', 'B'], {1});
    });

    test('3 variables', () {
      expectRoundTrip(['A', 'B', 'C'], {0, 1, 4, 5});
      expectRoundTrip(['A', 'B', 'C'], {1, 3, 5, 7});
      expectRoundTrip(['A', 'B', 'C'], {2, 6});
    });

    test('4 variables, including wrap-around groups', () {
      expectRoundTrip(['A', 'B', 'C', 'D'], {0, 2, 8, 10});
      expectRoundTrip(['A', 'B', 'C', 'D'], {0, 1, 2, 3, 4, 5, 6, 7});
      expectRoundTrip(['A', 'B', 'C', 'D'], {5, 7, 13, 15});
    });

    test('a single isolated minterm', () {
      expectRoundTrip(['A', 'B', 'C'], {5});
    });

    test('constant functions are reported as constant', () {
      final allZero = KarnaughSolver.solve(
        variables: ['A', 'B'],
        minterms: const {},
        form: KarnaughForm.sop,
      );
      expect(allZero.isConstant, isTrue);
      expect(allZero.expression, '0');

      final allOne = KarnaughSolver.solve(
        variables: ['A', 'B'],
        minterms: const {0, 1, 2, 3},
        form: KarnaughForm.sop,
      );
      expect(allOne.isConstant, isTrue);
      expect(allOne.expression, '1');
    });
  });

  group('TableToExpressionScreen', () {
    Future<void> pumpScreen(WidgetTester tester) async {
      SharedPreferences.setMockInitialValues({});
      // The screen is a ListView: on the default 800×600 test surface the
      // result section is below the fold and never gets built. Give it room
      // so the assertions can see the whole page.
      tester.view.physicalSize = const Size(1200, 3000);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      await tester.pumpWidget(
        ChangeNotifierProvider<Settings>(
          create: (_) => Settings(),
          child: const MaterialApp(
            locale: Locale('en'),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: TableToExpressionScreen(),
          ),
        ),
      );
      await tester.pumpAndSettle();
    }

    testWidgets('starts at 3 variables with an all-zero function', (
      tester,
    ) async {
      await pumpScreen(tester);

      // 3 variable headers + F
      expect(find.text('A'), findsOneWidget);
      expect(find.text('C'), findsOneWidget);
      expect(find.text('D'), findsNothing);
      // F: the output chip and the table header.
      expect(find.text('F'), findsNWidgets(2));

      // Nothing marked yet → the function is constant 0.
      expect(find.text('Open in calculator'), findsOneWidget);
      final button = tester.widget<FilledButton>(find.byType(FilledButton));
      expect(button.onPressed, isNull, reason: 'constant → nothing to open');
    });

    testWidgets('typing a minterm list updates the minimized expression', (
      tester,
    ) async {
      await pumpScreen(tester);

      await tester.enterText(find.byKey(const Key('ttx-minterms')), '0,1,4,5');
      await tester.pumpAndSettle();

      // Rows 0,1,4,5 over A,B,C is exactly ¬B.
      expect(find.text('¬B'), findsOneWidget);
      final button = tester.widget<FilledButton>(find.byType(FilledButton));
      expect(button.onPressed, isNotNull);
    });

    testWidgets('shrinking the variable count drops unreachable minterms', (
      tester,
    ) async {
      await pumpScreen(tester);

      await tester.enterText(find.byKey(const Key('ttx-minterms')), '0,2,5,7');
      await tester.pumpAndSettle();

      // 3 vars → 2 vars: rows 4..7 no longer exist. Target the segmented
      // button specifically — '2' also appears as a minterm index in the map.
      await tester.tap(
        find.descendant(
          of: find.byType(SegmentedButton<int>),
          matching: find.text('2'),
        ),
      );
      await tester.pumpAndSettle();

      expect(
        tester
            .widget<TextField>(find.byKey(const Key('ttx-minterms')))
            .controller!
            .text,
        '0, 2',
      );
    });

    testWidgets("don't cares shorten the expression", (tester) async {
      await pumpScreen(tester);
      // Σm(7) alone is A∧B∧C; with d(3,5,6) it collapses further.
      await tester.enterText(find.byKey(const Key('ttx-minterms')), '7');
      await tester.pumpAndSettle();
      expect(find.text('(A ∧ B ∧ C)'), findsOneWidget);

      await tester.enterText(find.byKey(const Key('ttx-dontcares')), '3,5,6');
      await tester.pumpAndSettle();
      // 7 pairs up with one of 3/5/6: two literals instead of three.
      final card = tester.widget<SelectableText>(
        find.byType(SelectableText).first,
      );
      expect(['(B ∧ C)', '(A ∧ C)', '(A ∧ B)'], contains(card.data));
      expect(find.text('X'), findsWidgets);
    });

    testWidgets('tapping a row cycles 0 → 1 → X → 0', (tester) async {
      await pumpScreen(tester);
      final field = find.byKey(const Key('ttx-minterms'));
      final dcField = find.byKey(const Key('ttx-dontcares'));
      String text(Finder f) => tester.widget<TextField>(f).controller!.text;

      final row0 = find.byKey(const Key('ttx-row-0'));
      await tester.tap(row0);
      await tester.pumpAndSettle();
      expect(text(field), '0');
      expect(text(dcField), '');

      await tester.tap(row0);
      await tester.pumpAndSettle();
      expect(text(field), '');
      expect(text(dcField), '0');

      await tester.tap(row0);
      await tester.pumpAndSettle();
      expect(text(field), '');
      expect(text(dcField), '');
    });

    testWidgets('several outputs are minimized separately', (tester) async {
      await pumpScreen(tester);
      await tester.enterText(find.byKey(const Key('ttx-minterms')), '0,1,4,5');
      await tester.pumpAndSettle();

      await tester.tap(find.byTooltip('Add output'));
      await tester.pumpAndSettle();
      // G is selected and starts empty.
      expect(
        tester
            .widget<TextField>(find.byKey(const Key('ttx-minterms')))
            .controller!
            .text,
        '',
      );
      await tester.enterText(find.byKey(const Key('ttx-minterms')), '1,3,5,7');
      await tester.pumpAndSettle();

      expect(find.text('All outputs'), findsOneWidget);
      expect(find.text('F = ¬B'), findsOneWidget);
      expect(find.text('G = C'), findsOneWidget);

      // Back to F: its list comes back into the field.
      await tester.tap(find.widgetWithText(InputChip, 'F'));
      await tester.pumpAndSettle();
      expect(
        tester
            .widget<TextField>(find.byKey(const Key('ttx-minterms')))
            .controller!
            .text,
        '0, 1, 4, 5',
      );

      // Removing G leaves a single output again.
      await tester.tap(find.byTooltip('Remove output G'));
      await tester.pumpAndSettle();
      expect(find.text('All outputs'), findsNothing);
    });

    testWidgets('5 variables draw two maps', (tester) async {
      await pumpScreen(tester);
      await tester.tap(
        find.descendant(
          of: find.byType(SegmentedButton<int>),
          matching: find.text('5'),
        ),
      );
      await tester.pumpAndSettle();
      await tester.enterText(find.byKey(const Key('ttx-minterms')), '0,16');
      await tester.pumpAndSettle();

      expect(find.text('E'), findsOneWidget);
      expect(find.text('A = 0'), findsOneWidget);
      expect(find.text('A = 1'), findsOneWidget);
      expect(find.text('(¬B ∧ ¬C ∧ ¬D ∧ ¬E)'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });
}
