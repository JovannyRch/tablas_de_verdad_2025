import 'package:flutter_test/flutter_test.dart';
import 'package:tablas_de_verdad_2025/class/circuit.dart';
import 'package:tablas_de_verdad_2025/class/truth_table.dart';

/// Evaluates [expression] with the app's own engine and builds its sources.
(TruthTable, CircuitSources) _prepare(String expression) {
  final table = TruthTable(expression, 'en');
  expect(table.makeAll(), isTrue, reason: '$expression: ${table.errorMessage}');
  final sources = CircuitSources.fromPostfix(
    postfix: table.postfix,
    tableVariables: table.variables,
    minterms: {
      for (final row in table.table)
        if (row.result == '1') row.index,
    },
  );
  return (table, sources);
}

/// Output of [circuit] for every row of [table], in table order.
List<bool> _circuitOutputs(TruthTable table, Circuit circuit) {
  final vars = table.variables;
  return [
    for (final row in table.table)
      circuit.simulate({
        for (var i = 0; i < vars.length; i++)
          vars[i]: row.index & (1 << (vars.length - i - 1)) != 0,
      })[circuit.output.id],
  ];
}

List<bool> _expected(TruthTable table) => [
  for (final row in table.table) row.result == '1',
];

void main() {
  // Every operator the calculator offers, plus nesting and repetition.
  const samples = [
    'p∧q',
    'p∨q',
    '¬p',
    'p⇒q',
    'p⇔q',
    'p⊻q',
    'p⊼q',
    'p↓q',
    'p￩q',
    'p⇏q',
    'p⇍q',
    'p⇎q',
    'p┲q',
    'p┹q',
    '(p∧q)⇒r',
    '(p⇒q)∧(q⇒r)⇒(p⇒r)',
    '¬(p∨q)∧r',
    '(p∧q)∨(¬p∧r)∨(q∧r)',
    'p∨¬p',
    'p∧¬p',
    '(p⊻q)⊻(r∧s)',
    'p∧q∧r∧s∧t',
  ];

  for (final expression in samples) {
    test('all circuits reproduce the truth table of $expression', () {
      final (table, sources) = _prepare(expression);
      final expected = _expected(table);
      for (final kind in CircuitKind.values) {
        for (final simplified in [true, false]) {
          final circuit = sources.build(kind, simplified: simplified);
          expect(
            _circuitOutputs(table, circuit),
            expected,
            reason: '${kind.name} simplified=$simplified',
          );
        }
      }
    });
  }

  test('NAND-only and NOR-only circuits use only their gate', () {
    final (_, sources) = _prepare('(p∧q)∨(¬p∧r)');
    bool onlyUses(Circuit c, GateType type) => c.gates
        .where(
          (g) =>
              g.type != GateType.input &&
              g.type != GateType.constant &&
              g.type != GateType.output,
        )
        .every((g) => g.type == type);
    expect(
      onlyUses(
        sources.build(CircuitKind.nandOnly, simplified: true),
        GateType.nand,
      ),
      isTrue,
    );
    expect(
      onlyUses(
        sources.build(CircuitKind.norOnly, simplified: true),
        GateType.nor,
      ),
      isTrue,
    );
  });

  test('minimal forms exist for 2–5 variables only', () {
    expect(_prepare('p∧q').$2.hasMinimal, isTrue);
    expect(_prepare('p∧q∧r∧s').$2.hasMinimal, isTrue);
    expect(_prepare('p∧q∧r∧s∧t').$2.hasMinimal, isTrue);
    expect(_prepare('¬p').$2.hasMinimal, isFalse);
    expect(_prepare('p∧q∧r∧s∧t∧u').$2.hasMinimal, isFalse);
  });

  test('the simplified circuit is the minimal SOP', () {
    // (p∧q)∨(p∧¬q) = p: one input wired straight to the output.
    final (_, sources) = _prepare('(p∧q)∨(p∧¬q)');
    expect(showGateExpr(sources.sop!), 'p');
    final circuit = sources.build(CircuitKind.common, simplified: true);
    expect(circuit.gateCount, 0);
  });

  test('NAND–NAND is two-level for a sum of products', () {
    final (_, sources) = _prepare('(p∧q)∨(r∧s)');
    final circuit = sources.build(CircuitKind.nandOnly, simplified: true);
    expect(circuit.gateCount, 3);
    expect(circuit.gateInputs, 6);
  });

  test('repeated subexpressions share a gate', () {
    final (_, sources) = _prepare('(¬p∧q)∨(¬p∧r)');
    final circuit = sources.build(CircuitKind.common, simplified: false);
    expect(circuit.gates.where((g) => g.type == GateType.not).length, 1);
  });

  test('derived operators are rewritten with their definitions', () {
    final (_, implication) = _prepare('p⇒q');
    expect(showGateExpr(implication.original), '¬p ∨ q');
    final (_, biconditional) = _prepare('p⇔q');
    expect(showGateExpr(biconditional.original), '¬(p ⊕ q)');
  });
}
