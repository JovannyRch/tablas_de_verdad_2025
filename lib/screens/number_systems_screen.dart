import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';
import 'package:tablas_de_verdad_2025/l10n/app_localizations.dart';
import 'package:tablas_de_verdad_2025/utils/number_base.dart';

/// Number-system calculator: convert between bin/oct/dec/hex with the
/// procedure shown (positional expansion, successive divisions, two's
/// complement), and operate (arithmetic and bitwise) in any base.
///
/// Thin UI over `utils/number_base.dart`; ported from the sibling app BoolLab.
class NumberSystemsScreen extends StatelessWidget {
  const NumberSystemsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text(t.numberSystems),
          centerTitle: true,
          bottom: TabBar(
            tabs: [Tab(text: t.nbConvertTab), Tab(text: t.nbOperateTab)],
          ),
        ),
        body: const TabBarView(children: [_ConvertTab(), _OperateTab()]),
      ),
    );
  }
}

String _baseName(AppLocalizations t, NumberBase base) => switch (base) {
  NumberBase.binary => t.nbBaseBinary,
  NumberBase.octal => t.nbBaseOctal,
  NumberBase.decimal => t.nbBaseDecimal,
  NumberBase.hex => t.nbBaseHex,
};

String _operationName(AppLocalizations t, BaseOperation operation) =>
    switch (operation) {
      BaseOperation.add => t.nbOpAdd,
      BaseOperation.subtract => t.nbOpSubtract,
      BaseOperation.multiply => t.nbOpMultiply,
      BaseOperation.divide => t.nbOpDivide,
      BaseOperation.shiftLeft => t.nbOpShiftLeft,
      BaseOperation.shiftRight => t.nbOpShiftRight,
      _ => t.nbOpBitwise(operation.symbol),
    };

String _errorText(AppLocalizations t, FormatException error) {
  if (error is! NumberBaseException) return error.message;
  return switch (error.code) {
    NumberBaseErrorCode.emptyNumber => t.nbErrorEmptyNumber,
    NumberBaseErrorCode.invalidDigit => t.nbErrorInvalidDigit(error.detail),
    NumberBaseErrorCode.bitwiseNegative => t.nbErrorBitwiseNegative,
    NumberBaseErrorCode.divisionByZero => t.nbErrorDivisionByZero,
    NumberBaseErrorCode.shiftTooLarge => t.nbErrorShiftTooLarge,
  };
}

Widget _baseSelector(NumberBase selected, ValueChanged<NumberBase> onChanged) =>
    SizedBox(
      width: double.infinity,
      child: SegmentedButton<NumberBase>(
        showSelectedIcon: false,
        segments: [
          for (final base in NumberBase.values)
            ButtonSegment(value: base, label: Text(base.short)),
        ],
        selected: {selected},
        onSelectionChanged: (selection) => onChanged(selection.single),
      ),
    );

TextInputFormatter _digitsFor(NumberBase base) =>
    FilteringTextInputFormatter.allow(
      RegExp('[- ${base.digits}${base.digits.toLowerCase()}]'),
    );

class _ConvertTab extends StatefulWidget {
  const _ConvertTab();

  @override
  State<_ConvertTab> createState() => _ConvertTabState();
}

class _ConvertTabState extends State<_ConvertTab>
    with AutomaticKeepAliveClientMixin {
  final _input = TextEditingController(text: '45');
  var _base = NumberBase.decimal;
  var _bits = 8;

  @override
  bool get wantKeepAlive => true;

  @override
  void dispose() {
    _input.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final t = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    BigInt? value;
    String? error;
    if (_input.text.trim().isNotEmpty) {
      try {
        value = _base.parse(_input.text);
      } on FormatException catch (e) {
        error = _errorText(t, e);
      }
    }

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
      children: [
        _baseSelector(_base, (base) {
          // Keep the number when switching the input base.
          final current = value;
          setState(() {
            _base = base;
            if (current != null) _input.text = base.format(current);
          });
        }),
        const SizedBox(height: 14),
        TextField(
          controller: _input,
          inputFormatters: [_digitsFor(_base)],
          textCapitalization: TextCapitalization.characters,
          keyboardType:
              _base == NumberBase.hex
                  ? TextInputType.text
                  : const TextInputType.numberWithOptions(signed: true),
          autocorrect: false,
          enableSuggestions: false,
          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
          decoration: InputDecoration(
            labelText: t.nbNumberIn(_baseName(t, _base).toLowerCase()),
            errorText: error,
            border: const OutlineInputBorder(),
          ),
          onChanged: (_) => setState(() {}),
        ),
        if (value != null) ...[
          const SizedBox(height: 20),
          for (final base in NumberBase.values)
            _ValueRow(
              base: base,
              value: value,
              highlighted: base == _base,
            ),
          _ShareValues(
            title: '${_base.format(value)} (${_base.short})',
            value: value,
          ),
          const SizedBox(height: 8),
          Text(t.nbProcedure, style: theme.textTheme.titleLarge),
          const SizedBox(height: 12),
          if (_base != NumberBase.decimal &&
              _base.format(value).length <= 32) ...[
            Text(
              t.nbToDecimal(_baseName(t, _base), '${_base.radix}'),
              style: theme.textTheme.titleSmall,
            ),
            const SizedBox(height: 6),
            _Mono(
              '${_base.format(value)}₍${_base.radix}₎ = '
              '${positionalExpansion(_base.format(value), _base.radix)}\n'
              '= $value₍₁₀₎',
            ),
            const SizedBox(height: 16),
          ],
          // Division tables get unwieldy past 64 bits; the values above still
          // show the result.
          if (value.abs() < BigInt.one << 64)
            for (final target in NumberBase.values)
              if (target != NumberBase.decimal && target != _base) ...[
                Text(
                  t.nbFromDecimal(
                    _baseName(t, target).toLowerCase(),
                    '${target.radix}',
                  ),
                  style: theme.textTheme.titleSmall,
                ),
                const SizedBox(height: 6),
                _DivisionTable(value: value, radix: target.radix),
                const SizedBox(height: 16),
              ],
          Text(t.nbTwosComplement, style: theme.textTheme.titleLarge),
          const SizedBox(height: 8),
          SizedBox(
            width: double.infinity,
            child: SegmentedButton<int>(
              showSelectedIcon: false,
              segments: [
                for (final bits in const [8, 16, 32])
                  ButtonSegment(
                    value: bits,
                    label: Text(t.nbBitsCount('$bits')),
                  ),
              ],
              selected: {_bits},
              onSelectionChanged: (s) => setState(() => _bits = s.single),
            ),
          ),
          const SizedBox(height: 10),
          switch (twosComplement(value, _bits)) {
            final bits? => _Mono(
              '${groupDigits(bits, 4)}\n'
              '${value.isNegative ? t.nbTwosNegative('${value.abs()}') : t.nbTwosPositive}',
            ),
            null => Text(
              t.nbTwosOutOfRange(
                '$_bits',
                '${-(BigInt.one << (_bits - 1))}',
                '${(BigInt.one << (_bits - 1)) - BigInt.one}',
              ),
              style: theme.textTheme.bodyMedium,
            ),
          },
        ],
      ],
    );
  }
}

class _OperateTab extends StatefulWidget {
  const _OperateTab();

  @override
  State<_OperateTab> createState() => _OperateTabState();
}

class _OperateTabState extends State<_OperateTab>
    with AutomaticKeepAliveClientMixin {
  final _a = TextEditingController(text: '1100');
  final _b = TextEditingController(text: '1010');
  var _base = NumberBase.binary;
  var _operation = BaseOperation.add;

  @override
  bool get wantKeepAlive => true;

  @override
  void dispose() {
    _a.dispose();
    _b.dispose();
    super.dispose();
  }

  void _setBase(NumberBase base) {
    setState(() {
      // Convert the operands into the new base. The shift amount is always
      // decimal, so it stays as typed.
      for (final field in [_a, if (!_operation.isShift) _b]) {
        try {
          field.text = base.format(_base.parse(field.text));
        } on FormatException {
          field.clear();
        }
      }
      _base = base;
    });
  }

  void _setOperation(BaseOperation operation) {
    setState(() {
      // The second field switches between "number in the selected base" and
      // "shift positions in decimal"; translate it so it keeps its value.
      if (operation.isShift != _operation.isShift) {
        final from = _operation.isShift ? NumberBase.decimal : _base;
        final to = operation.isShift ? NumberBase.decimal : _base;
        try {
          _b.text = to.format(from.parse(_b.text));
        } on FormatException {
          _b.clear();
        }
      }
      _operation = operation;
    });
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final t = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final shift = _operation.isShift;
    BigInt? a;
    BigInt? b;
    OperationResult? result;
    String? error;
    try {
      if (_a.text.trim().isNotEmpty && _b.text.trim().isNotEmpty) {
        a = _base.parse(_a.text);
        b = (shift ? NumberBase.decimal : _base).parse(_b.text);
        result = operate(a, b, _operation);
      }
    } on FormatException catch (e) {
      error = _errorText(t, e);
    }

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
      children: [
        _baseSelector(_base, _setBase),
        const SizedBox(height: 14),
        TextField(
          controller: _a,
          inputFormatters: [_digitsFor(_base)],
          textCapitalization: TextCapitalization.characters,
          autocorrect: false,
          enableSuggestions: false,
          decoration: InputDecoration(
            labelText: t.nbFirstNumber,
            border: const OutlineInputBorder(),
          ),
          onChanged: (_) => setState(() {}),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: [
            for (final operation in BaseOperation.values)
              Tooltip(
                message: _operationName(t, operation),
                child: ChoiceChip(
                  label: Text(operation.symbol),
                  selected: _operation == operation,
                  onSelected: (_) => _setOperation(operation),
                ),
              ),
          ],
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _b,
          inputFormatters: [_digitsFor(shift ? NumberBase.decimal : _base)],
          textCapitalization: TextCapitalization.characters,
          autocorrect: false,
          enableSuggestions: false,
          decoration: InputDecoration(
            labelText: shift ? t.nbShiftPositions : t.nbSecondNumber,
            errorText: error,
            border: const OutlineInputBorder(),
          ),
          onChanged: (_) => setState(() {}),
        ),
        if (result != null) ...[
          const SizedBox(height: 20),
          Text(
            _operationName(t, _operation),
            style: theme.textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          for (final base in NumberBase.values)
            _ValueRow(
              base: base,
              value: result.value,
              highlighted: base == _base,
            ),
          if (result.remainder != null) ...[
            const SizedBox(height: 4),
            _Mono(
              t.nbRemainder(
                '${_base.format(result.remainder!)}₍${_base.radix}₎'
                ' = ${result.remainder}₍₁₀₎',
              ),
            ),
          ],
          _ShareValues(
            title:
                '${_a.text.toUpperCase()} ${_operation.symbol} '
                '${_b.text.toUpperCase()} (${_base.short})'
                '${result.remainder == null ? '' : '\n${t.nbRemainder(_base.format(result.remainder!))}'}',
            value: result.value,
          ),
          if (_operation.isBitwise && !shift) ...[
            Text(t.nbBitwise, style: theme.textTheme.titleMedium),
            const SizedBox(height: 6),
            _BitwiseView(
              a: a!,
              b: b!,
              result: result.value,
              symbol: _operation.symbol,
            ),
          ],
        ],
      ],
    );
  }
}

class _ValueRow extends StatelessWidget {
  const _ValueRow({
    required this.base,
    required this.value,
    required this.highlighted,
  });

  final NumberBase base;
  final BigInt value;
  final bool highlighted;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final cs = Theme.of(context).colorScheme;
    final raw = base.format(value);
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.fromLTRB(14, 6, 4, 6),
      decoration: BoxDecoration(
        color:
            highlighted ? cs.primaryContainer : cs.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 44,
            child: Text(
              base.short,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color:
                    highlighted
                        ? cs.onPrimaryContainer
                        : cs.onSurfaceVariant,
              ),
            ),
          ),
          Expanded(
            child: SelectableText(
              groupDigits(raw, base == NumberBase.binary ? 4 : 3),
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: highlighted ? cs.onPrimaryContainer : cs.onSurface,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
          ),
          IconButton(
            tooltip: t.nbCopyValue(_baseName(t, base).toLowerCase()),
            icon: const Icon(Icons.copy_rounded, size: 18),
            onPressed: () {
              Clipboard.setData(ClipboardData(text: raw));
              ScaffoldMessenger.of(context)
                ..hideCurrentSnackBar()
                ..showSnackBar(
                  SnackBar(content: Text(t.nbValueCopied(_baseName(t, base)))),
                );
            },
          ),
        ],
      ),
    );
  }
}

class _Mono extends StatelessWidget {
  const _Mono(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: cs.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12),
      ),
      child: SelectableText(
        text,
        style: TextStyle(
          fontFamily: 'monospace',
          fontSize: 14,
          height: 1.6,
          color: cs.onSurface,
        ),
      ),
    );
  }
}

class _DivisionTable extends StatelessWidget {
  const _DivisionTable({required this.value, required this.radix});

  final BigInt value;
  final int radix;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final steps = successiveDivisions(value, radix);
    String digit(int remainder) => remainder.toRadixString(16).toUpperCase();
    final digits = steps.reversed.map((s) => digit(s.remainder)).join();
    final lines = [
      for (final step in steps)
        t.nbDivisionLine(
          '${step.dividend}',
          '$radix',
          '${step.quotient}',
          digit(step.remainder),
        ),
      t.nbRemaindersUp('${value.isNegative ? '-' : ''}$digits₍$radix₎'),
    ];
    return _Mono(lines.join('\n'));
  }
}

class _BitwiseView extends StatelessWidget {
  const _BitwiseView({
    required this.a,
    required this.b,
    required this.result,
    required this.symbol,
  });

  final BigInt a;
  final BigInt b;
  final BigInt result;
  final String symbol;

  @override
  Widget build(BuildContext context) {
    final width = [
      a,
      b,
      result,
    ].map((v) => v.toRadixString(2).length).reduce((x, y) => x > y ? x : y);
    String bits(BigInt v) => v.toRadixString(2).padLeft(width, '0');
    final label = symbol.padRight(5);
    return _Mono(
      '      ${bits(a)}\n'
      '$label ${bits(b)}\n'
      '      ${'─' * width}\n'
      '      ${bits(result)}',
    );
  }
}

/// Shares a value written in all four bases.
class _ShareValues extends StatelessWidget {
  const _ShareValues({required this.title, required this.value});

  final String title;
  final BigInt value;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return Align(
      alignment: Alignment.centerRight,
      child: TextButton.icon(
        icon: const Icon(Icons.share_rounded, size: 18),
        label: Text(t.nbShare),
        onPressed: () {
          final text = [
            title,
            for (final base in NumberBase.values)
              '${base.short}: ${base.format(value)}',
          ].join('\n');
          SharePlus.instance.share(ShareParams(text: text));
        },
      ),
    );
  }
}
