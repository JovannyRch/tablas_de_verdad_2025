import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:tablas_de_verdad_2025/class/operator.dart';
import 'package:tablas_de_verdad_2025/const/calculator.dart';
import 'package:tablas_de_verdad_2025/l10n/app_localizations.dart';
import 'package:tablas_de_verdad_2025/model/operator_theory.dart';
import 'package:tablas_de_verdad_2025/model/settings_model.dart';
import 'package:tablas_de_verdad_2025/widget/theory_card.dart';
import 'package:provider/provider.dart';

enum KeyKind { operand, operator, action }

/// Segment for the keypad in advanced mode
enum _KeypadSegment { variables, operators }

/// Maps operator symbols → Operator instances for tooltip lookups
final Map<String, Operator> _operatorBySymbol = {
  '~': Operators.NOT,
  '¬': Operators.NOT2,
  '!': Operators.NOT3,
  '∧': Operators.AND,
  '&': Operators.AND2,
  '∨': Operators.OR,
  '|': Operators.OR2,
  '+': Operators.OR3,
  '·': Operators.AND3,
  "'": Operators.NOT4,
  '⇒': Operators.CODICIONAL,
  '⇔': Operators.BICODICIONAL,
  '￩': Operators.ANTICODICIONAL,
  '⊕': Operators.XOR,
  '⊻': Operators.XOR2,
  '↓': Operators.NOR,
  '⊼': Operators.NAND,
  '⇍': Operators.NOT_CONDITIONAL_INVERSE,
  '⇏': Operators.NOT_CONDITIONAL,
  '⇎': Operators.NOT_BICONDITIONAL,
  '┹': Operators.CONTRADICTION,
  '┲': Operators.TAUTOLOGY,
};

String? _shortOperatorName(String symbol, String locale) => _wrapLongWord(
  _operatorBySymbol[symbol]?.getLocalizedName(locale).split('/').first,
);

String? _wrapLongWord(String? label) {
  if (label == null || label.contains(' ') || label.length <= 10) return label;
  final split = (label.length / 2).ceil();
  return '${label.substring(0, split)}\u200B${label.substring(split)}';
}

class TruthKeypad extends StatefulWidget {
  final void Function(String) onTap;
  final VoidCallback onBackspace;
  final VoidCallback onClear;
  final VoidCallback onToggleAa;
  final VoidCallback onEvaluate;
  final Case calculatorCase;
  final bool hideActionButtons;

  const TruthKeypad({
    super.key,
    required this.onTap,
    required this.onBackspace,
    required this.onClear,
    required this.onToggleAa,
    required this.onEvaluate,
    required this.calculatorCase,
    this.hideActionButtons = false,
  });

  @override
  State<TruthKeypad> createState() => _TruthKeypadState();
}

/// Height below which the keypad is hidden instead of overflowing: padding,
/// the variables row, its gap, one 44dp operator row and bottom padding.
const double _minKeypadHeight = 10 + 64 + 8 + 44 + 8;

class _TruthKeypadState extends State<TruthKeypad> {
  _KeypadSegment _segment = _KeypadSegment.variables;

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<Settings>();
    final t = AppLocalizations.of(context);
    final locale = t?.localeName ?? 'en';
    final isAdvanced = settings.keypadMode != KeypadMode.simple;

    final letters = isAdvanced ? kLettersAdvanced : kLettersSimple;
    final operators = isAdvanced ? kOperatorsAdvanced : kOperatorsSimple;

    // Spoken label for an operator key: its localized name, plus a "premium"
    // hint when the operator is gated. Returns null for unknown symbols, in
    // which case the glyph itself is read.
    String? opSemantic(String o) {
      final name = _operatorBySymbol[o]?.getLocalizedName(locale);
      if (name == null) return null;
      final premium = !settings.isProVersion && kPremiumOperators.contains(o);
      return (premium && t != null) ? '$name, ${t.premiumOperator}' : name;
    }

    if (!isAdvanced) {
      return _buildSimpleKeypad(context, settings, t, locale, opSemantic);
    }

    late final List<_Key> currentButtons;
    if (_segment == _KeypadSegment.variables) {
      currentButtons =
          letters
              .map(
                (c) => _Key(
                  label:
                      widget.calculatorCase == Case.lower ? c : c.toUpperCase(),
                  kind: KeyKind.operand,
                  onTap: () => widget.onTap(c),
                  hapticsEnabled: settings.hapticsEnabled,
                ),
              )
              .toList();
    } else {
      currentButtons =
          operators
              .map(
                (o) => _Key(
                  label: o,
                  secondaryLabel: _shortOperatorName(o, locale),
                  kind: KeyKind.operator,
                  onTap: () => widget.onTap(o),
                  isPremium:
                      !settings.isProVersion && kPremiumOperators.contains(o),
                  tooltip: _operatorBySymbol[o]?.getLocalizedName(locale),
                  semanticLabel: opSemantic(o),
                  hapticsEnabled: settings.hapticsEnabled,
                  onLongPress: () => _showOperatorTheory(context, o),
                ),
              )
              .toList();
    }

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 4, 12, 0),
          child: _buildSegmentSelector(context),
        ),
        // Button grid
        Expanded(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return GridView.count(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                crossAxisCount: 4,
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
                childAspectRatio: 1.1,
                physics: const ClampingScrollPhysics(),
                children: currentButtons,
              );
            },
          ),
        ),
        // Action row
        if (!widget.hideActionButtons)
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  height: 48,
                  child: Row(
                    children: [
                      Expanded(
                        child: _Key(
                          label: 'AC',
                          kind: KeyKind.action,
                          onTap: widget.onClear,
                          semanticLabel: t?.clear_all,
                          hapticsEnabled: settings.hapticsEnabled,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: _Key(
                          label: '',
                          icon: Icons.backspace_outlined,
                          kind: KeyKind.action,
                          onTap: widget.onBackspace,
                          semanticLabel: t?.a11yBackspace,
                          hapticsEnabled: settings.hapticsEnabled,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: _Key(
                          label: 'Aa',
                          kind: KeyKind.action,
                          onTap: widget.onToggleAa,
                          semanticLabel: t?.a11yToggleCase,
                          hapticsEnabled: settings.hapticsEnabled,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: () {
                      if (settings.hapticsEnabled) {
                        HapticFeedback.mediumImpact();
                      }
                      widget.onEvaluate();
                    },
                    icon: const Icon(Icons.calculate_outlined),
                    label: Text(t?.a11yEvaluate ?? '='),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }

  Widget _buildSimpleKeypad(
    BuildContext context,
    Settings settings,
    AppLocalizations? t,
    String locale,
    String? Function(String) opSemantic,
  ) {
    List<Widget> variablesSized(double width) =>
        kLettersSimple
            .map(
              (letter) => SizedBox(
                width: width,
                child: _Key(
                  label:
                      widget.calculatorCase == Case.lower
                          ? letter
                          : letter.toUpperCase(),
                  kind: KeyKind.operand,
                  onTap: () => widget.onTap(letter),
                  hapticsEnabled: settings.hapticsEnabled,
                ),
              ),
            )
            .toList();
    const beginnerOperators = [
      ('¬', '¬'),
      ('∧', '∧'),
      ('∨', '∨'),
      ('⇒', '⇒'),
      ('⇔', '⇔'),
      ('⊕', '⊕'),
      ('┲', '┲'),
      ('┹', '┹'),
      ('( )', '()'),
    ];
    final operators =
        beginnerOperators
            .map(
              (entry) => _Key(
                label: entry.$1,
                secondaryLabel: _shortOperatorName(entry.$2, locale),
                kind: KeyKind.operator,
                onTap: () => widget.onTap(entry.$2),
                isPremium:
                    !settings.isProVersion &&
                    kPremiumOperators.contains(entry.$2),
                tooltip: _operatorBySymbol[entry.$2]?.getLocalizedName(locale),
                semanticLabel:
                    entry.$2 == '()'
                        ? t?.validationUnmatched ?? entry.$1
                        : opSemantic(entry.$2),
                hapticsEnabled: settings.hapticsEnabled,
                onLongPress: () => _showOperatorTheory(context, entry.$2),
              ),
            )
            .toList();

    final keys = Padding(
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 8),
      child: Row(
        children: [
          Expanded(
            child: Column(
              children: [
                SizedBox(
                  height: 64,
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      // Show 4½ keys: a half key at the edge reads as
                      // "this row scrolls", a thin sliver reads as a bug.
                      final width = ((constraints.maxWidth - 4 * 8) / 4.5)
                          .clamp(48.0, 96.0);
                      final variables = variablesSized(width);
                      return ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: variables.length,
                        separatorBuilder:
                            (context, index) => const SizedBox(width: 8),
                        itemBuilder: (context, index) => variables[index],
                      );
                    },
                  ),
                ),
                const SizedBox(height: 8),
                Expanded(
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      // All three rows must be visible: a row hidden under
                      // the Calculate button looks broken. 44dp keeps
                      // the minimum touch target.
                      final fittedHeight = (constraints.maxHeight - 16) / 3;
                      final extent = fittedHeight.clamp(44.0, 144.0);
                      return GridView.count(
                        crossAxisCount: 3,
                        mainAxisSpacing: 8,
                        crossAxisSpacing: 8,
                        mainAxisExtent: extent,
                        physics:
                            fittedHeight >= 44
                                ? const NeverScrollableScrollPhysics()
                                : const ClampingScrollPhysics(),
                        children: operators,
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          SizedBox(
            width: 64,
            child: Column(
              children: [
                Expanded(
                  child: _Key(
                    label: 'Aa',
                    icon: Icons.text_fields_rounded,
                    kind: KeyKind.action,
                    onTap: widget.onToggleAa,
                    semanticLabel: t?.a11yToggleCase,
                    hapticsEnabled: settings.hapticsEnabled,
                  ),
                ),
                const SizedBox(height: 8),
                Expanded(
                  child: _Key(
                    label: '',
                    icon: Icons.backspace_outlined,
                    kind: KeyKind.action,
                    onTap: widget.onBackspace,
                    semanticLabel: t?.a11yBackspace,
                    hapticsEnabled: settings.hapticsEnabled,
                  ),
                ),
                const SizedBox(height: 8),
                Expanded(
                  child: _Key(
                    label: '',
                    icon: Icons.delete_outline_rounded,
                    kind: KeyKind.action,
                    onTap: widget.onClear,
                    semanticLabel: t?.clear_all,
                    hapticsEnabled: settings.hapticsEnabled,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );

    return Column(
      children: [
        Expanded(
          child: LayoutBuilder(
            builder: (context, box) {
              // Squeezed (system keyboard sliding up, route transitions):
              // a clipped keypad flashes overflow stripes, so hide it until
              // the variables row plus one operator row fit again.
              if (box.maxHeight < _minKeypadHeight) {
                return const SizedBox.shrink();
              }
              return keys;
            },
          ),
        ),
        if (!widget.hideActionButtons)
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
            child: SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: () {
                  if (settings.hapticsEnabled) {
                    HapticFeedback.mediumImpact();
                  }
                  widget.onEvaluate();
                },
                icon: const Icon(Icons.calculate_outlined),
                label: Text(t?.a11yEvaluate ?? '='),
              ),
            ),
          ),
      ],
    );
  }

  /// Long-press on an operator: show its name, mini truth table and an
  /// example in a dialog. No-op for symbols without theory (parentheses, etc.).
  void _showOperatorTheory(BuildContext context, String symbol) {
    final op = _operatorBySymbol[symbol];
    if (op == null) return;
    final locale = AppLocalizations.of(context)?.localeName ?? 'en';
    final theory = OperatorTheory.forOperator(op, locale);
    if (theory == null) return;

    if (context.read<Settings>().hapticsEnabled) {
      HapticFeedback.selectionClick();
    }

    showDialog<void>(
      context: context,
      builder: (ctx) {
        return Dialog(
          insetPadding: const EdgeInsets.symmetric(
            horizontal: 28,
            vertical: 24,
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: SingleChildScrollView(
              child: TheoryCard(
                theory: theory,
                operatorName: op.getLocalizedName(locale),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildSegmentSelector(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: SegmentedButton<_KeypadSegment>(
        showSelectedIcon: false,
        segments: const [
          ButtonSegment(value: _KeypadSegment.variables, label: Text('abc')),
          ButtonSegment(value: _KeypadSegment.operators, label: Text('∧ ∨ ⇒')),
        ],
        selected: {_segment},
        onSelectionChanged: (value) => setState(() => _segment = value.first),
      ),
    );
  }
}

class _Key extends StatelessWidget {
  final String label;
  final IconData? icon;
  final String? secondaryLabel;
  final KeyKind kind;
  final VoidCallback onTap;
  final bool isPremium;
  final String? tooltip;

  /// Spoken label for screen readers. Falls back to [label] when null, which
  /// is fine for letters/digits but unhelpful for symbol glyphs (operators)
  /// and action icons (⌫, =), so those pass an explicit, localized label.
  final String? semanticLabel;

  /// Optional long-press handler (operators use it to show their theory).
  final VoidCallback? onLongPress;

  /// When false, key presses produce no haptic feedback.
  final bool hapticsEnabled;

  const _Key({
    required this.label,
    required this.kind,
    required this.onTap,
    this.icon,
    this.secondaryLabel,
    this.isPremium = false,
    this.tooltip,
    this.semanticLabel,
    this.onLongPress,
    this.hapticsEnabled = true,
  });

  /// Tactile feedback differentiated by key role: a subtle selection click for
  /// input keys, a light tap for editing actions, and a firmer medium impact to
  /// confirm evaluation.
  void _fireHaptic() {
    if (!hapticsEnabled) return;
    if (kind == KeyKind.action) {
      HapticFeedback.lightImpact();
    } else {
      HapticFeedback.selectionClick();
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    Color bg;
    Color fg;
    double fontSize = 20;

    switch (kind) {
      case KeyKind.operand:
        bg = scheme.surface;
        fg = scheme.onSurface;
      case KeyKind.operator:
        bg = scheme.surfaceContainerHighest;
        fg = scheme.onSurface;
        fontSize = 22;
      case KeyKind.action:
        bg = scheme.surfaceContainer;
        fg = scheme.onSurfaceVariant;
    }

    Widget button = Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          _fireHaptic();
          onTap();
        },
        onLongPress: onLongPress,
        borderRadius: BorderRadius.circular(12),
        child: Ink(
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: scheme.outlineVariant),
          ),
          child: Stack(
            children: [
              LayoutBuilder(
                builder: (context, keyBox) {
                  // Operator names need ~64dp for up to three lines; shorter
                  // keys get one scaled line instead.
                  final compactLabel = keyBox.maxHeight < 64;
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (icon != null)
                            Icon(icon, size: 22, color: fg)
                          else
                            Text(
                              label,
                              semanticsLabel: semanticLabel,
                              style: TextStyle(
                                fontSize: fontSize,
                                fontWeight: FontWeight.w600,
                                color: fg,
                                fontFamily: 'DejaVuSans',
                              ),
                            ),
                          // Icon + caption needs ~40dp; short keys keep
                          // only the icon.
                          if (icon != null &&
                              label.isNotEmpty &&
                              keyBox.maxHeight >= 44) ...[
                            const SizedBox(height: 2),
                            Text(
                              label,
                              style: TextStyle(fontSize: 11, color: fg),
                            ),
                          ],
                          if (secondaryLabel != null) ...[
                            const SizedBox(height: 2),
                            Flexible(
                              child: LayoutBuilder(
                                builder: (context, constraints) {
                                  final text = Text(
                                    secondaryLabel!,
                                    maxLines: compactLabel ? 1 : 3,
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontSize: 10.5,
                                      height: 1.1,
                                      color: scheme.onSurfaceVariant,
                                    ),
                                  );
                                  // Short keys: one line, scaled down to fit
                                  // rather than cut mid-word.
                                  return compactLabel
                                      ? FittedBox(
                                        fit: BoxFit.scaleDown,
                                        child: text,
                                      )
                                      : text;
                                },
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  );
                },
              ),
              // Premium badge
              if (isPremium)
                Positioned(
                  top: 2,
                  right: 2,
                  child: Icon(Icons.diamond, size: 8, color: scheme.primary),
                ),
            ],
          ),
        ),
      ),
    );

    button = Semantics(
      button: true,
      label: semanticLabel ?? label,
      child: ExcludeSemantics(child: button),
    );

    // Wrap with Tooltip for operators that have a name
    if (tooltip != null && tooltip!.isNotEmpty) {
      button = Tooltip(message: tooltip!, preferBelow: false, child: button);
    }

    return button;
  }
}
