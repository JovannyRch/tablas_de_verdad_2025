// ignore_for_file: invalid_use_of_visible_for_testing_member
// Renders the real app screens for the Play Store screenshots.
//
//   flutter test tool/store_screenshots/capture_test.dart
//
// Writes raw 1080×2340 PNGs to build/store_screenshots/raw/<lang>/<shot>.png;
// tool/store_screenshots/compose.mjs then frames them into the store images.
// Lives outside test/ so the normal suite never runs it.
import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tablas_de_verdad_2025/class/step_proccess.dart';
import 'package:tablas_de_verdad_2025/class/truth_table.dart';
import 'package:tablas_de_verdad_2025/const/colors.dart';
import 'package:tablas_de_verdad_2025/l10n/app_localizations.dart';
import 'package:tablas_de_verdad_2025/model/settings_model.dart';
import 'package:tablas_de_verdad_2025/model/quiz_model.dart';
import 'package:tablas_de_verdad_2025/screens/number_systems_screen.dart';
import 'package:tablas_de_verdad_2025/screens/quiz_screen.dart';
import 'package:tablas_de_verdad_2025/screens/simulator_screen.dart';
import 'package:tablas_de_verdad_2025/screens/table_to_expression_screen.dart';
import 'package:tablas_de_verdad_2025/screens/truth_table_result_screen.dart';
import 'package:tablas_de_verdad_2025/service/purchase_service.dart';
import 'package:tablas_de_verdad_2025/utils/utils.dart';

/// Pixel size of a 6.4" 1080p phone.
const _physical = Size(1080, 2340);
const _dpr = 2.625;
const _statusBar = 24.0; // dp, drawn by compose.mjs, not by the app

final _langs =
    (Platform.environment['SHOT_LANGS'] ?? 'es')
        .split(',')
        .map((s) => s.trim())
        .where((s) => s.isNotEmpty)
        .toList();

class _NoStore extends Fake implements PurchaseService {}

/// Fonts the phone would supply. flutter_tester has no system fallback, so
/// symbols, CJK, Devanagari and emoji get their own families and every theme
/// style lists them in [_fallback]. CJK + emoji are open Noto fonts that
/// fetch_fonts.sh downloads into ~/.cache/tablas_store_fonts.
const _fallback = [
  'DejaVuSans',
  'NotoSansDevanagari',
  'NotoSansJP',
  'NotoSansSC',
  'NotoColorEmoji',
];

Future<void> _loadFonts() async {
  final env = Platform.environment;
  final material = '${env['FLUTTER_ROOT']}/bin/cache/artifacts/material_fonts';
  final cache = '${env['HOME']}/.cache/tablas_store_fonts';
  final pub =
      '${env['PUB_CACHE'] ?? '${env['HOME']}/.pub-cache'}/hosted/pub.dev';
  final fontAwesome =
      Directory(pub)
          .listSync()
          .whereType<Directory>()
          .lastWhere((d) => d.path.contains('font_awesome_flutter-'))
          .path;

  Future<void> load(String family, List<String> paths) async {
    final loader = FontLoader(family);
    for (final p in paths) {
      final file = File(p);
      if (!file.existsSync()) {
        throw StateError('missing font $p (run fetch_fonts.sh)');
      }
      loader.addFont(
        Future.value(ByteData.sublistView(file.readAsBytesSync())),
      );
    }
    await loader.load();
  }

  final roboto = [
    '$material/Roboto-Regular.ttf',
    '$material/Roboto-Medium.ttf',
    '$material/Roboto-Bold.ttf',
  ];
  await load('NotoSans', ['assets/fonts/NotoSans-Regular.ttf']);
  await load('DejaVuSans', ['assets/fonts/DejaVuSans.ttf']);
  // Not assets/fonts/NotoSansDevanagari-Regular.ttf: that file is an HTML page.
  await load('NotoSansDevanagari', ['$cache/NotoSansDevanagariVar.ttf']);
  await load('NotoSansJP', ['$cache/NotoSansJP.ttf']);
  await load('NotoSansSC', ['$cache/NotoSansSC.ttf']);
  await load('NotoColorEmoji', ['$cache/NotoColorEmoji.ttf']);
  await load('Roboto', roboto);
  // Canvas text with no family falls to the test default font (boxes);
  // on a phone it would be Roboto.
  await load('FlutterTest', roboto);
  await load('Ahem', roboto);
  // Android has no "Courier" and draws it with the default sans plus symbol
  // fallback. Some of those texts don't inherit [_fallback], so here it is
  // DejaVu Sans, which has both the letters and ¬ ∧ ∨ ⇒.
  await load('Courier', ['assets/fonts/DejaVuSans.ttf']);
  await load('monospace', ['/System/Library/Fonts/Menlo.ttc']);
  await load('MaterialIcons', ['$material/MaterialIcons-Regular.otf']);
  for (final (family, file) in [
    ('FontAwesomeBrands', 'fa-brands-400.ttf'),
    ('FontAwesomeSolid', 'fa-solid-900.ttf'),
    ('FontAwesomeRegular', 'fa-regular-400.ttf'),
  ]) {
    await load('packages/font_awesome_flutter/$family', [
      '$fontAwesome/lib/fonts/$file',
    ]);
  }
}

ThemeData _theme(String lang) {
  final base = buildLightTheme(kSeedColor);
  // Han glyphs differ between Japanese and Chinese: prefer the right one.
  final fallback = [
    for (final f in _fallback)
      if (lang == 'zh' && f == 'NotoSansJP')
        'NotoSansSC'
      else if (lang == 'zh' && f == 'NotoSansSC')
        'NotoSansJP'
      else
        f,
  ];
  return base.copyWith(
    appBarTheme: base.appBarTheme.copyWith(
      titleTextStyle: base.appBarTheme.titleTextStyle?.copyWith(
        fontFamilyFallback: fallback,
      ),
    ),
    textTheme: base.textTheme.apply(fontFamilyFallback: fallback),
    primaryTextTheme: base.primaryTextTheme.apply(fontFamilyFallback: fallback),
  );
}

TruthTableResultScreen _resultFor(String expression, String lang) {
  final table = TruthTable(expression, lang);
  if (!table.makeAll()) throw StateError(table.errorMessage);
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

final _boundary = GlobalKey();

Future<void> _pumpApp(WidgetTester tester, String lang, Widget home) async {
  final settings = Settings(purchaseService: _NoStore())..isProVersion = true;
  await tester.pumpWidget(
    RepaintBoundary(
      key: _boundary,
      child: ChangeNotifierProvider<Settings>.value(
        value: settings,
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          locale: Locale(lang),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          theme: _theme(lang),
          home: home,
        ),
      ),
    ),
  );
  await _settle(tester);
}

Future<void> _settle(WidgetTester tester) async {
  await tester.runAsync(
    () => Future<void>.delayed(const Duration(milliseconds: 50)),
  );
  for (var i = 0; i < 20; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

/// Result-screen tabs: 0 steps, 1 table, 2 simplification, 3 normal forms,
/// 4 Karnaugh, 5 circuit. The tab bar scrolls, so select by controller.
Future<void> _openTab(WidgetTester tester, int index) async {
  final bar = tester.widget<TabBar>(find.byType(TabBar).first);
  bar.controller!.animateTo(index, duration: Duration.zero);
  await _settle(tester);
}

/// Hides the caret and focus ring of a field the shot just typed into.
Future<void> _unfocus(WidgetTester tester) async {
  FocusManager.instance.primaryFocus?.unfocus();
  await _settle(tester);
}

/// Scrolls the visible tab/page content up by [dy] logical pixels.
Future<void> _scroll(WidgetTester tester, double dy) async {
  await tester.dragFrom(const Offset(200, 760), Offset(0, -dy));
  await _settle(tester);
}

Future<void> _save(WidgetTester tester, String lang, String name) async {
  final boundary =
      _boundary.currentContext!.findRenderObject()! as RenderRepaintBoundary;
  await tester.runAsync(() async {
    final image = await boundary.toImage(pixelRatio: _dpr);
    final data = await image.toByteData(format: ui.ImageByteFormat.png);
    final file = File('build/store_screenshots/raw/$lang/$name.png');
    file.parent.createSync(recursive: true);
    file.writeAsBytesSync(data!.buffer.asUint8List());
  });
}

void main() {
  setUpAll(_loadFonts);

  setUp(() {
    SharedPreferences.setMockInitialValues({
      'has_rated': true,
    }); // no rating dialog
  });

  void shot(
    String name,
    Future<void> Function(WidgetTester, String, AppLocalizations) body,
  ) {
    for (final lang in _langs) {
      testWidgets('$name [$lang]', (tester) async {
        tester.view.physicalSize = _physical;
        tester.view.devicePixelRatio = _dpr;
        tester.view.padding = const FakeViewPadding(top: _statusBar * _dpr);
        tester.view.viewPadding = const FakeViewPadding(top: _statusBar * _dpr);
        addTearDown(tester.view.reset);
        final t = lookupAppLocalizations(Locale(lang));
        await body(tester, lang, t);
        await _save(tester, lang, name);
      });
    }
  }

  // Hypothetical syllogism: a tautology with a readable 8-row table.
  // Tautology with a table that fits the width: 3 variables, 8 rows.
  shot('1_table', (tester, lang, t) async {
    await _pumpApp(tester, lang, _resultFor('(p∧q)⇒(p∨r)', lang));
    await _openTab(tester, 1);
    await _scroll(tester, 400);
  });

  shot('2_circuit', (tester, lang, t) async {
    await _pumpApp(tester, lang, _resultFor('(p∧q)∨(¬p∧r)', lang));
    await _openTab(tester, 5);
  });

  // Full adder built by hand: p=1, q=0, r=1 → sum off, carry on.
  shot('3_simulator', (tester, lang, t) async {
    Map<String, Object?> part(
      int id,
      String type,
      double x,
      double y, {
      String l = '',
      bool on = false,
      List<int?> s = const [],
    }) => {'id': id, 't': type, 'x': x, 'y': y, 'l': l, 'on': on, 's': s};
    final board = [
      part(0, 'input', 0, 40, l: 'p', on: true),
      part(1, 'input', 0, 190, l: 'q'),
      part(2, 'input', 0, 420, l: 'r', on: true),
      part(3, 'xor', 95, 80, s: [0, 1]),
      part(4, 'and', 95, 560, s: [0, 1]),
      part(5, 'xor', 185, 230, s: [3, 2]),
      part(6, 'and', 185, 400, s: [3, 2]),
      part(7, 'or', 270, 480, s: [6, 4]),
      part(8, 'output', 335, 233, l: 'f', s: [5]),
      part(9, 'output', 335, 483, l: 'g', s: [7]),
    ];
    SharedPreferences.setMockInitialValues({
      'has_rated': true,
      'simulator.v1': jsonEncode(board),
    });
    await _pumpApp(tester, lang, const SimulatorScreen());
  });

  shot('4_karnaugh', (tester, lang, t) async {
    await _pumpApp(tester, lang, _resultFor('(p∧¬r)∨(q∧s)∨(¬q∧¬s)', lang));
    await _openTab(tester, 4);
    await _scroll(tester, 200);
  });

  shot('5_simplify', (tester, lang, t) async {
    await _pumpApp(tester, lang, _resultFor('(p∧q)∨(p∧¬q)∨(¬p∧q)', lang));
    await _openTab(tester, 2);
  });

  shot('6_table_to_expression', (tester, lang, t) async {
    await _pumpApp(tester, lang, const TableToExpressionScreen());
    await tester.enterText(find.byKey(const Key('ttx-minterms')), '0, 2, 4, 5');
    await tester.enterText(find.byKey(const Key('ttx-dontcares')), '6, 7');
    await _unfocus(tester);
    await _scroll(tester, 330);
  });

  shot('7_number_systems', (tester, lang, t) async {
    await _pumpApp(tester, lang, const NumberSystemsScreen());
    await tester.enterText(find.byType(TextField).first, '2025');
    await _unfocus(tester);
  });

  // A medium quiz question answered right, with its feedback showing.
  shot('8_quiz', (tester, lang, t) async {
    await _pumpApp(
      tester,
      lang,
      const QuizScreen(difficulty: QuizDifficulty.medium),
    );
    // The question is the one Text on screen that parses as an expression.
    TruthTable? question;
    for (final text in tester.widgetList<Text>(find.byType(Text))) {
      final data = text.data;
      if (data == null || data.length < 3) continue;
      final table = TruthTable(data, lang);
      if (table.makeAll()) {
        question = table;
        break;
      }
    }
    final answer = switch (question!.tipo) {
      TruthTableType.tautology => t.tautology,
      TruthTableType.contradiction => t.contradiction,
      _ => t.contingency,
    };
    await tester.tap(find.text(answer).first);
    await _settle(tester);
  });
}
