import 'package:flutter/material.dart';
import 'package:tablas_de_verdad_2025/class/circuit.dart';
import 'package:tablas_de_verdad_2025/class/truth_table.dart';
import 'package:tablas_de_verdad_2025/const/colors.dart';
import 'package:tablas_de_verdad_2025/l10n/app_localizations.dart';
import 'package:tablas_de_verdad_2025/screens/simulator_screen.dart';
import 'package:tablas_de_verdad_2025/utils/analytics.dart';
import 'package:tablas_de_verdad_2025/utils/share_image.dart';
import 'package:tablas_de_verdad_2025/widget/circuit_view.dart';

/// Logic circuit of an evaluated expression: standard, NAND-only or
/// NOR-only, drawn with zoom and simulated by tapping the input switches.
///
/// Content of the result screen's Circuit tab (the ad gate lives there).
class CircuitPanel extends StatefulWidget {
  const CircuitPanel({super.key, required this.truthTable});

  final TruthTable truthTable;

  @override
  State<CircuitPanel> createState() => _CircuitPanelState();
}

class _CircuitPanelState extends State<CircuitPanel> {
  late final CircuitSources _sources;
  CircuitKind _kind = CircuitKind.common;
  bool _simplified = true;
  late Map<String, bool> _inputs;
  late CircuitLayout _layout;

  @override
  void initState() {
    super.initState();
    final table = widget.truthTable;
    _sources = CircuitSources.fromPostfix(
      postfix: table.postfix,
      tableVariables: table.variables,
      minterms: {
        for (final row in table.table)
          if (row.result == '1') row.index,
      },
    );
    _simplified = _sources.hasMinimal;
    _inputs = {for (final name in _sources.variables) name: false};
    _rebuild();
  }

  void _rebuild() {
    _layout = CircuitLayout(_sources.build(_kind, simplified: _simplified));
  }

  void _toggle(String name) =>
      setState(() => _inputs[name] = !(_inputs[name] ?? false));

  String _description(AppLocalizations t) => switch (_kind) {
    CircuitKind.common =>
      _simplified ? t.circuitCommonSimplifiedDesc : t.circuitCommonOriginalDesc,
    CircuitKind.nandOnly =>
      _sources.hasMinimal ? t.circuitNandDesc : t.circuitNandOriginalDesc,
    CircuitKind.norOnly =>
      _sources.hasMinimal ? t.circuitNorDesc : t.circuitNorOriginalDesc,
  };

  /// The circuit as drawn now (inputs included) with its expression.
  Future<void> _share(
    AppLocalizations t,
    ColorScheme cs,
    String expression,
    List<bool> values,
  ) {
    final layout = _layout;
    final palette = CircuitPalette.of(cs);
    return ImageSharing.share(
      context,
      what: 'circuit',
      fileName: 'circuit.png',
      text: expression,
      image:
          () => renderCard(
            colors: CardColors.of(cs),
            lines: [
              CardLine(t.circuitTitle, size: 13, muted: true),
              CardLine(expression, size: 18, bold: true),
              CardLine(_description(t), size: 13, muted: true),
            ],
            contentSize: layout.size,
            content:
                (canvas, size) =>
                    CircuitPainter(layout, values, palette).paint(canvas, size),
            footer: t.appName,
          ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final circuit = _layout.circuit;
    final values = circuit.simulate(_inputs);
    final output = values[circuit.output.id];
    final source = _sources.sourceFor(_kind, simplified: _simplified);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SegmentedButton<CircuitKind>(
          showSelectedIcon: false,
          segments: [
            ButtonSegment(
              value: CircuitKind.common,
              label: Text(t.circuitCommon),
            ),
            ButtonSegment(
              value: CircuitKind.nandOnly,
              label: Text(t.circuitNandOnly),
            ),
            ButtonSegment(
              value: CircuitKind.norOnly,
              label: Text(t.circuitNorOnly),
            ),
          ],
          selected: {_kind},
          onSelectionChanged:
              (selection) => setState(() {
                _kind = selection.single;
                _rebuild();
              }),
        ),
        if (_kind == CircuitKind.common) ...[
          const SizedBox(height: 12),
          if (_sources.hasMinimal)
            Wrap(
              spacing: 8,
              children: [
                ChoiceChip(
                  label: Text(t.circuitSimplified),
                  selected: _simplified,
                  onSelected:
                      (_) => setState(() {
                        _simplified = true;
                        _rebuild();
                      }),
                ),
                ChoiceChip(
                  label: Text(t.circuitOriginal),
                  selected: !_simplified,
                  onSelected:
                      (_) => setState(() {
                        _simplified = false;
                        _rebuild();
                      }),
                ),
              ],
            )
          else
            Text(
              t.circuitNoMinimal,
              style: theme.textTheme.bodySmall?.copyWith(
                color: cs.onSurfaceVariant,
              ),
            ),
        ],
        const SizedBox(height: 16),
        SelectableText(
          'f = ${showGateExpr(source)}',
          style: const TextStyle(
            fontFamily: 'DejaVuSans',
            fontSize: 17,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          _description(t),
          style: theme.textTheme.bodyMedium?.copyWith(
            color: cs.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 16),
        LayoutBuilder(
          builder:
              (context, constraints) => Container(
                height: CircuitCanvas.heightFor(_layout, constraints.maxWidth),
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  color: cs.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: cs.outlineVariant),
                ),
                child: CircuitCanvas(
                  key: ValueKey(_layout),
                  layout: _layout,
                  values: values,
                  onToggle: _toggle,
                ),
              ),
        ),
        const SizedBox(height: 8),
        Text(
          t.circuitZoomHint,
          style: theme.textTheme.bodySmall?.copyWith(
            color: cs.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            _Stat(label: t.circuitGates, value: '${circuit.gateCount}'),
            const SizedBox(width: 8),
            _Stat(label: t.circuitGateInputs, value: '${circuit.gateInputs}'),
            const SizedBox(width: 8),
            _Stat(
              label: t.circuitOutput,
              value: output ? '1' : '0',
              on: output,
            ),
          ],
        ),
        const SizedBox(height: 12),
        OutlinedButton.icon(
          onPressed: () => _share(t, cs, 'f = ${showGateExpr(source)}', values),
          icon: const Icon(Icons.image_outlined),
          label: Text(t.shareImage),
        ),
        const SizedBox(height: 8),
        OutlinedButton.icon(
          onPressed: () {
            Analytics.instance.logEvent('simulator_open_from_circuit');
            Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder:
                    (_) => SimulatorScreen(
                      circuit: circuit,
                      positions: _layout.gatePositions,
                    ),
              ),
            );
          },
          icon: const Icon(Icons.developer_board_outlined),
          label: Text(t.simOpenInSimulator),
        ),
        if (_sources.variables.isNotEmpty) ...[
          const SizedBox(height: 20),
          Text(t.circuitSwitches, style: theme.textTheme.titleSmall),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final name in _sources.variables)
                FilterChip(
                  label: Text(
                    '$name = ${_inputs[name]! ? 1 : 0}',
                    style: const TextStyle(fontFamily: 'DejaVuSans'),
                  ),
                  selected: _inputs[name]!,
                  onSelected: (_) => _toggle(name),
                ),
            ],
          ),
        ],
      ],
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.label, required this.value, this.on = false});

  final String label;
  final String value;
  final bool on;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final success = successColor(cs);
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: on ? success.withValues(alpha: 0.14) : cs.surfaceContainerLow,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: on ? success.withValues(alpha: 0.4) : cs.outlineVariant,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              value,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: on ? success : cs.onSurface,
              ),
            ),
            Text(
              label,
              maxLines: 2,
              style: TextStyle(fontSize: 12, color: cs.onSurfaceVariant),
            ),
          ],
        ),
      ),
    );
  }
}
