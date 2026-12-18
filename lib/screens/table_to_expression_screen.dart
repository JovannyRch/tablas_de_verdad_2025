import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:tablas_de_verdad_2025/class/karnaugh_map.dart';
import 'package:tablas_de_verdad_2025/l10n/app_localizations.dart';
import 'package:tablas_de_verdad_2025/model/settings_model.dart';
import 'package:tablas_de_verdad_2025/utils/analytics.dart';
import 'package:tablas_de_verdad_2025/utils/go_to_solution.dart';
import 'package:tablas_de_verdad_2025/utils/minterm_input.dart';
import 'package:tablas_de_verdad_2025/utils/share_image.dart';
import 'package:tablas_de_verdad_2025/widget/karnaugh_map_view.dart';

/// One output column of the table: the rows where it is 1 and the rows
/// where it doesn't matter (X).
class _Output {
  _Output(this.name);

  final String name;
  final Set<int> ones = {};
  final Set<int> dontCares = {};

  /// 1, 0 or [kKarnaughDontCare]. A row in both sets counts as 1, like the
  /// solver does.
  int valueAt(int row) =>
      ones.contains(row)
          ? 1
          : dontCares.contains(row)
          ? kKarnaughDontCare
          : 0;

  /// 0 → 1 → X → 0.
  void cycle(int row) {
    switch (valueAt(row)) {
      case 0:
        ones.add(row);
        dontCares.remove(row);
      case 1:
        ones.remove(row);
        dontCares.add(row);
      default:
        ones.remove(row);
        dontCares.remove(row);
    }
  }
}

/// Reverse of the calculator: the user states *what the function does* (which
/// rows output 1, 0 or don't care) and gets the minimal expression that does
/// it, for one or several outputs at once.
///
/// The engine is already there — [KarnaughSolver.solve] takes sets of
/// minterms and don't cares, not a `TruthTable` — so this screen is a thin
/// UI over it. Each output is minimized on its own.
class TableToExpressionScreen extends StatefulWidget {
  const TableToExpressionScreen({super.key});

  @override
  State<TableToExpressionScreen> createState() =>
      _TableToExpressionScreenState();
}

class _TableToExpressionScreenState extends State<TableToExpressionScreen> {
  static const _names = ['A', 'B', 'C', 'D', 'E'];
  static const _outputNames = ['F', 'G', 'H', 'K'];

  int _varCount = 3;
  final List<_Output> _outputs = [_Output('F')];
  int _selected = 0;
  KarnaughForm _form = KarnaughForm.sop;

  final _shareKey = GlobalKey();
  final _mintermController = TextEditingController();
  final _dontCareController = TextEditingController();

  /// Guards the two-way sync between the table and the text fields, so
  /// echoing a programmatic edit back doesn't clobber what the user is typing.
  bool _syncingFromField = false;

  List<String> get _variables => _names.take(_varCount).toList();
  int get _rowCount => 1 << _varCount;
  _Output get _current => _outputs[_selected];

  @override
  void initState() {
    super.initState();
    _mintermController.addListener(_onMintermTextChanged);
    _dontCareController.addListener(_onDontCareTextChanged);
  }

  @override
  void dispose() {
    _mintermController.removeListener(_onMintermTextChanged);
    _dontCareController.removeListener(_onDontCareTextChanged);
    _mintermController.dispose();
    _dontCareController.dispose();
    super.dispose();
  }

  void _syncFieldsFromTable() {
    if (_syncingFromField) return;
    _mintermController.text = formatMintermList(_current.ones);
    _dontCareController.text = formatMintermList(_current.dontCares);
  }

  void _onMintermTextChanged() => _readField(_mintermController, _current.ones);

  void _onDontCareTextChanged() =>
      _readField(_dontCareController, _current.dontCares);

  void _readField(TextEditingController controller, Set<int> target) {
    _syncingFromField = true;
    final parsed = parseMintermList(controller.text, rowCount: _rowCount);
    setState(() {
      target
        ..clear()
        ..addAll(parsed);
    });
    _syncingFromField = false;
  }

  void _cycle(int outputIndex, int row) {
    setState(() {
      _selected = outputIndex;
      _outputs[outputIndex].cycle(row);
    });
    _syncFieldsFromTable();
  }

  void _select(int index) {
    if (index == _selected) return;
    setState(() => _selected = index);
    _syncFieldsFromTable();
  }

  void _addOutput() {
    final used = {for (final o in _outputs) o.name};
    final name = _outputNames.firstWhere((n) => !used.contains(n));
    setState(() {
      _outputs.add(_Output(name));
      _selected = _outputs.length - 1;
    });
    _syncFieldsFromTable();
  }

  void _removeOutput(int index) {
    if (_outputs.length == 1) return;
    setState(() {
      _outputs.removeAt(index);
      if (_selected >= _outputs.length) _selected = _outputs.length - 1;
    });
    _syncFieldsFromTable();
  }

  void _setVarCount(int n) {
    setState(() {
      _varCount = n;
      // Indices into the old row space would silently point at a different
      // row now.
      for (final output in _outputs) {
        for (final set in [output.ones, output.dontCares]) {
          final kept = clampMinterms(set, rowCount: 1 << n);
          set
            ..clear()
            ..addAll(kept);
        }
      }
    });
    _syncFieldsFromTable();
  }

  void _clear() {
    setState(() {
      _current.ones.clear();
      _current.dontCares.clear();
    });
    _syncFieldsFromTable();
  }

  KarnaughResult _solve(_Output output, KarnaughForm form) =>
      KarnaughSolver.solve(
        variables: _variables,
        minterms: output.ones,
        dontCares: output.dontCares,
        form: form,
      );

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final settings = context.watch<Settings>();
    final isDark = settings.isDarkMode(context);
    final cs = Theme.of(context).colorScheme;

    final result = _solve(_current, _form);

    return Scaffold(
      appBar: AppBar(title: Text(t.tableToExpression), centerTitle: true),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
        children: [
          Text(
            t.tableToExpressionInstruction,
            style: TextStyle(fontSize: 14, color: cs.onSurfaceVariant),
          ),
          const SizedBox(height: 4),
          Text(
            t.ttxCycleHint,
            style: TextStyle(fontSize: 13, color: cs.onSurfaceVariant),
          ),
          const SizedBox(height: 16),
          _buildVariableSelector(t),
          const SizedBox(height: 12),
          _buildOutputSelector(t, cs),
          const SizedBox(height: 12),
          _buildFields(t),
          const SizedBox(height: 20),
          _buildTable(cs),
          const SizedBox(height: 24),
          _buildFormSelector(),
          const SizedBox(height: 16),
          _buildResult(t, result, isDark, cs),
          if (_outputs.length > 1) ...[
            const SizedBox(height: 20),
            _buildAllOutputs(t, cs),
          ],
        ],
      ),
    );
  }

  Widget _buildVariableSelector(AppLocalizations t) {
    return Row(
      children: [
        Text(
          t.variableCount,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        const Spacer(),
        SegmentedButton<int>(
          showSelectedIcon: false,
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

  Widget _buildOutputSelector(AppLocalizations t, ColorScheme cs) {
    return Row(
      children: [
        Text(t.ttxOutputs, style: const TextStyle(fontWeight: FontWeight.w600)),
        const SizedBox(width: 12),
        Expanded(
          child: Wrap(
            spacing: 8,
            runSpacing: 4,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              for (int i = 0; i < _outputs.length; i++)
                InputChip(
                  label: Text(_outputs[i].name),
                  selected: i == _selected,
                  showCheckmark: false,
                  onSelected: (_) => _select(i),
                  onDeleted:
                      _outputs.length > 1 ? () => _removeOutput(i) : null,
                  deleteButtonTooltipMessage: t.ttxRemoveOutput(
                    _outputs[i].name,
                  ),
                ),
              if (_outputs.length < _outputNames.length)
                IconButton.outlined(
                  tooltip: t.ttxAddOutput,
                  icon: const Icon(Icons.add_rounded, size: 20),
                  onPressed: _addOutput,
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildFields(AppLocalizations t) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: TextField(
            key: const Key('ttx-minterms'),
            controller: _mintermController,
            keyboardType: TextInputType.number,
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r'[0-9,\s]')),
            ],
            decoration: InputDecoration(
              labelText: 'Σm · ${_current.name}',
              hintText: t.mintermListHint,
              border: const OutlineInputBorder(),
              isDense: true,
              suffixIcon: IconButton(
                icon: const Icon(Icons.backspace_outlined, size: 20),
                tooltip: t.clear_all,
                onPressed: _clear,
              ),
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: TextField(
            key: const Key('ttx-dontcares'),
            controller: _dontCareController,
            keyboardType: TextInputType.number,
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r'[0-9,\s]')),
            ],
            decoration: InputDecoration(
              labelText: 'd (X)',
              hintText: t.mintermListHint,
              border: const OutlineInputBorder(),
              isDense: true,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTable(ColorScheme cs) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: cs.outline),
        borderRadius: BorderRadius.circular(12),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          Container(
            color: cs.outlineVariant,
            child: Row(
              children: [
                for (final v in _variables)
                  Expanded(child: _cell(v, bold: true)),
                for (int o = 0; o < _outputs.length; o++)
                  Expanded(
                    child: InkWell(
                      onTap: () => _select(o),
                      child: _cell(
                        _outputs[o].name,
                        bold: true,
                        color: o == _selected ? cs.primary : null,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          for (int i = 0; i < _rowCount; i++) _buildRow(i, cs),
        ],
      ),
    );
  }

  Widget _buildRow(int index, ColorScheme cs) {
    final bits = index.toRadixString(2).padLeft(_varCount, '0');

    return InkWell(
      key: Key('ttx-row-$index'),
      // Tapping the row cycles the selected output.
      onTap: () => _cycle(_selected, index),
      child: Container(
        decoration: BoxDecoration(
          border: Border(top: BorderSide(color: cs.outline)),
        ),
        child: Row(
          children: [
            for (final b in bits.split('')) Expanded(child: _cell(b)),
            for (int o = 0; o < _outputs.length; o++)
              Expanded(child: _outputCell(o, index, cs)),
          ],
        ),
      ),
    );
  }

  Widget _outputCell(int output, int row, ColorScheme cs) {
    final value = _outputs[output].valueAt(row);
    final background = switch (value) {
      1 => cs.primary.withValues(alpha: 0.16),
      kKarnaughDontCare => cs.surfaceContainerHighest,
      _ => Colors.transparent,
    };
    final cell = Container(
      color: background,
      child: _cell(
        value == kKarnaughDontCare ? 'X' : '$value',
        bold: true,
        color: switch (value) {
          1 => cs.primary,
          kKarnaughDontCare => cs.onSurfaceVariant,
          _ => null,
        },
      ),
    );
    // With one output the whole row is the target; with several, each
    // output cell toggles its own column.
    if (_outputs.length == 1) return cell;
    return InkWell(onTap: () => _cycle(output, row), child: cell);
  }

  Widget _cell(String text, {bool bold = false, Color? color}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: TextStyle(
          fontSize: 15,
          fontWeight: bold ? FontWeight.w700 : FontWeight.w400,
          color: color ?? Theme.of(context).colorScheme.onSurface,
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
          style: TextStyle(fontSize: 13, color: cs.onSurfaceVariant),
        ),
        const SizedBox(height: 12),
        // Expression + map, captured together for sharing.
        RepaintBoundary(
          key: _shareKey,
          child: ColoredBox(
            color: cs.surface,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: cs.primaryContainer.withValues(
                      alpha: isDark ? 0.25 : 0.5,
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${t.karnaughMinimizedExpression} · ${_current.name}',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: cs.onSurfaceVariant,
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
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        OutlinedButton.icon(
          onPressed:
              () => ImageSharing.share(
                context,
                what: 'table_to_expression',
                fileName: 'karnaugh.png',
                text: '${_current.name} = ${result.expression}',
                image: () => captureBoundary(_shareKey),
              ),
          icon: const Icon(Icons.image_outlined),
          label: Text(t.shareImage),
        ),
        const SizedBox(height: 12),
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

  /// Every output's minimal expression in the chosen form, one per line.
  Widget _buildAllOutputs(AppLocalizations t, ColorScheme cs) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cs.surfaceContainerLow,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: cs.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            t.ttxAllOutputs,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: cs.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 8),
          for (final output in _outputs)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 3),
              child: SelectableText(
                '${output.name} = ${_solve(output, _form).expression}',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
