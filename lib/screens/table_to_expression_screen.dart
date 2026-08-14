import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:tablas_de_verdad_2025/class/karnaugh_map.dart';
import 'package:tablas_de_verdad_2025/l10n/app_localizations.dart';
import 'package:tablas_de_verdad_2025/model/settings_model.dart';
import 'package:tablas_de_verdad_2025/utils/analytics.dart';
import 'package:tablas_de_verdad_2025/utils/go_to_solution.dart';
import 'package:tablas_de_verdad_2025/utils/minterm_input.dart';
import 'package:tablas_de_verdad_2025/widget/karnaugh_map_view.dart';

/// Reverse of the calculator: the user states *what the function does* (which
/// rows output 1) and gets the minimal expression that does it.
///
/// The engine is already there — [KarnaughSolver.solve] takes a set of
/// minterms, not a `TruthTable` — so this screen is a thin UI over it.
class TableToExpressionScreen extends StatefulWidget {
  const TableToExpressionScreen({super.key});

  @override
  State<TableToExpressionScreen> createState() =>
      _TableToExpressionScreenState();
}

class _TableToExpressionScreenState extends State<TableToExpressionScreen> {
  static const _names = ['A', 'B', 'C', 'D'];

  int _varCount = 3;
  final Set<int> _minterms = {};
  KarnaughForm _form = KarnaughForm.sop;

  final _mintermController = TextEditingController();

  /// Guards the two-way sync between the table and the Σm text field, so
  /// echoing a programmatic edit back doesn't clobber what the user is typing.
  bool _syncingFromField = false;

  List<String> get _variables => _names.take(_varCount).toList();
  int get _rowCount => 1 << _varCount;

  @override
  void initState() {
    super.initState();
    _mintermController.addListener(_onMintermTextChanged);
  }

  @override
  void dispose() {
    _mintermController.removeListener(_onMintermTextChanged);
    _mintermController.dispose();
    super.dispose();
  }

  void _syncFieldFromTable() {
    if (_syncingFromField) return;
    _mintermController.text = formatMintermList(_minterms);
  }

  void _onMintermTextChanged() {
    _syncingFromField = true;
    final parsed = parseMintermList(
      _mintermController.text,
      rowCount: _rowCount,
    );
    setState(() {
      _minterms
        ..clear()
        ..addAll(parsed);
    });
    _syncingFromField = false;
  }

  void _toggleRow(int index) {
    setState(() {
      if (!_minterms.remove(index)) _minterms.add(index);
    });
    _syncFieldFromTable();
  }

  void _setVarCount(int n) {
    setState(() {
      _varCount = n;
      // Minterms are indices into the old row space; anything out of range
      // would silently point at a different row now.
      final kept = clampMinterms(_minterms, rowCount: 1 << n);
      _minterms
        ..clear()
        ..addAll(kept);
    });
    _syncFieldFromTable();
  }

  void _clear() {
    setState(_minterms.clear);
    _syncFieldFromTable();
  }

  KarnaughResult _solve(KarnaughForm form) => KarnaughSolver.solve(
    variables: _variables,
    minterms: _minterms,
    form: form,
  );

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final settings = context.watch<Settings>();
    final isDark = settings.isDarkMode(context);
    final cs = Theme.of(context).colorScheme;

    final result = _solve(_form);

    return Scaffold(
      appBar: AppBar(title: Text(t.tableToExpression), centerTitle: true),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
        children: [
          Text(
            t.tableToExpressionInstruction,
            style: TextStyle(
              fontSize: 14,
              color: isDark ? Colors.white70 : Colors.black54,
            ),
          ),
          const SizedBox(height: 16),
          _buildVariableSelector(t, cs),
          const SizedBox(height: 16),
          _buildMintermField(t),
          const SizedBox(height: 20),
          _buildTable(isDark, cs),
          const SizedBox(height: 24),
          _buildFormSelector(),
          const SizedBox(height: 16),
          _buildResult(t, result, isDark, cs),
        ],
      ),
    );
  }

  Widget _buildVariableSelector(AppLocalizations t, ColorScheme cs) {
    return Row(
      children: [
        Text(
          t.variableCount,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        const Spacer(),
        SegmentedButton<int>(
          segments: [
            for (int n = kMinKarnaughVariables; n <= kMaxKarnaughVariables; n++)
              ButtonSegment(value: n, label: Text('$n')),
          ],
          selected: {_varCount},
          onSelectionChanged: (s) => _setVarCount(s.first),
        ),
      ],
    );
  }

  Widget _buildMintermField(AppLocalizations t) {
    return TextField(
      controller: _mintermController,
      keyboardType: TextInputType.number,
      inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9,\s]'))],
      decoration: InputDecoration(
        labelText: 'Σm',
        hintText: t.mintermListHint,
        border: const OutlineInputBorder(),
        isDense: true,
        suffixIcon: IconButton(
          icon: const Icon(Icons.backspace_outlined, size: 20),
          tooltip: t.clear_all,
          onPressed: _clear,
        ),
      ),
    );
  }

  Widget _buildTable(bool isDark, ColorScheme cs) {
    final border = isDark ? Colors.white24 : Colors.black12;
    final headerBg = isDark ? Colors.white10 : Colors.black.withValues(
      alpha: 0.04,
    );

    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: border),
        borderRadius: BorderRadius.circular(12),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          Container(
            color: headerBg,
            child: Row(
              children: [
                for (final v in _variables)
                  Expanded(child: _cell(v, bold: true, isDark: isDark)),
                Expanded(child: _cell('F', bold: true, isDark: isDark)),
              ],
            ),
          ),
          for (int i = 0; i < _rowCount; i++)
            _buildRow(i, border, isDark, cs),
        ],
      ),
    );
  }

  Widget _buildRow(int index, Color border, bool isDark, ColorScheme cs) {
    final bits = index.toRadixString(2).padLeft(_varCount, '0');
    final isOne = _minterms.contains(index);

    return InkWell(
      onTap: () => _toggleRow(index),
      child: Container(
        decoration: BoxDecoration(
          border: Border(top: BorderSide(color: border)),
        ),
        child: Row(
          children: [
            for (final b in bits.split(''))
              Expanded(child: _cell(b, isDark: isDark)),
            Expanded(
              child: Container(
                color:
                    isOne
                        ? cs.primary.withValues(alpha: 0.16)
                        : Colors.transparent,
                child: _cell(
                  isOne ? '1' : '0',
                  bold: true,
                  isDark: isDark,
                  color: isOne ? cs.primary : null,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _cell(
    String text, {
    bool bold = false,
    required bool isDark,
    Color? color,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: TextStyle(
          fontSize: 15,
          fontWeight: bold ? FontWeight.w700 : FontWeight.w400,
          color: color ?? (isDark ? Colors.white70 : Colors.black87),
        ),
      ),
    );
  }

  Widget _buildFormSelector() {
    return SegmentedButton<KarnaughForm>(
      segments: const [
        ButtonSegment(value: KarnaughForm.sop, label: Text('SOP')),
        ButtonSegment(value: KarnaughForm.pos, label: Text('POS')),
      ],
      selected: {_form},
      onSelectionChanged: (s) => setState(() => _form = s.first),
    );
  }

  Widget _buildResult(
    AppLocalizations t,
    KarnaughResult result,
    bool isDark,
    ColorScheme cs,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          _form == KarnaughForm.sop
              ? t.karnaughSopDescription
              : t.karnaughPosDescription,
          style: TextStyle(
            fontSize: 13,
            color: isDark ? Colors.white60 : Colors.black54,
          ),
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: cs.primaryContainer.withValues(alpha: isDark ? 0.25 : 0.5),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                t.karnaughMinimizedExpression,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: isDark ? Colors.white60 : Colors.black54,
                ),
              ),
              const SizedBox(height: 6),
              SelectableText(
                result.expression,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        KarnaughMapView(result: result, isDark: isDark),
        const SizedBox(height: 20),
        FilledButton.icon(
          onPressed:
              result.isConstant
                  ? null
                  : () {
                    Analytics.instance.logEvent('table_to_expression_open');
                    goToResult(context, result.expression, t);
                  },
          icon: const Icon(Icons.calculate_outlined),
          label: Text(t.openInCalculator),
        ),
      ],
    );
  }
}
