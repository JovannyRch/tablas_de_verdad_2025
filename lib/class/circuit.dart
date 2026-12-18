/// Logic-circuit generation for an evaluated expression: common gates
/// (AND/OR/NOT/XOR), NAND-only and NOR-only, plus simulation.
///
/// Pure Dart (no Flutter imports) so it can be unit-tested in isolation.
/// Ported from the sibling app BoolLab; the input side is adapted to this
/// app: expressions arrive as [LogicNode] trees (all 18 operators) and the
/// minimal forms come from [KarnaughSolver].
library;

import 'package:tablas_de_verdad_2025/class/karnaugh_map.dart';
import 'package:tablas_de_verdad_2025/class/logic_simplifier.dart';

// ── Gate-level expression tree ────────────────────────────────────────────

/// Expression over the gates a circuit can draw directly. Every operator of
/// the app is rewritten into these by [GateExpr.fromLogicNode].
sealed class GateExpr {
  GateExpr();

  bool eval(Map<String, bool> env);
  Set<String> get vars;

  /// Structural key: equal up to operand order of AND / OR / XOR.
  late final String key = _key();
  String _key();

  @override
  bool operator ==(Object other) => other is GateExpr && other.key == key;

  @override
  int get hashCode => key.hashCode;

  @override
  String toString() => showGateExpr(this);

  /// Rewrites the app's operators into AND / OR / NOT / XOR, following the
  /// same definitions the simplifier cites (e.g. `p ⇒ q ≡ ¬p ∨ q`).
  static GateExpr fromLogicNode(LogicNode node) {
    switch (node) {
      case ConstNode(:final value):
        return GConst(value);
      case VarNode(:final name):
        return GVar(name);
      case NotNode(:final child):
        return GNot(fromLogicNode(child));
      case NaryNode(:final isAnd, :final children):
        final items = children.map(fromLogicNode);
        return isAnd ? gAnd(items) : gOr(items);
      case BinNode(:final op, :final left, :final right):
        final l = fromLogicNode(left);
        final r = fromLogicNode(right);
        return switch (op) {
          '⇒' => gOr([GNot(l), r]),
          '￩' => gOr([l, GNot(r)]),
          '⇔' => GNot(GXor(l, r)),
          '⊻' || '⇎' => GXor(l, r),
          '⊼' => GNot(gAnd([l, r])),
          '↓' => GNot(gOr([l, r])),
          '⇏' => gAnd([l, GNot(r)]),
          '⇍' => gAnd([GNot(l), r]),
          '┲' => GConst(true),
          '┹' => GConst(false),
          _ => throw FormatException('Unknown operator: $op'),
        };
    }
  }
}

final class GVar extends GateExpr {
  GVar(this.name);
  final String name;

  @override
  bool eval(Map<String, bool> env) => env[name] ?? false;
  @override
  Set<String> get vars => {name};
  @override
  String _key() => name;
}

final class GConst extends GateExpr {
  GConst(this.value);
  final bool value;

  @override
  bool eval(Map<String, bool> env) => value;
  @override
  Set<String> get vars => {};
  @override
  String _key() => value ? '1' : '0';
}

final class GNot extends GateExpr {
  GNot(this.child);
  final GateExpr child;

  @override
  bool eval(Map<String, bool> env) => !child.eval(env);
  @override
  Set<String> get vars => child.vars;
  @override
  String _key() => '!(${child.key})';
}

final class GAnd extends GateExpr {
  GAnd(this.items);
  final List<GateExpr> items;

  @override
  bool eval(Map<String, bool> env) => items.every((item) => item.eval(env));
  @override
  Set<String> get vars => {for (final item in items) ...item.vars};
  @override
  String _key() => '&(${(items.map((i) => i.key).toList()..sort()).join(',')})';
}

final class GOr extends GateExpr {
  GOr(this.items);
  final List<GateExpr> items;

  @override
  bool eval(Map<String, bool> env) => items.any((item) => item.eval(env));
  @override
  Set<String> get vars => {for (final item in items) ...item.vars};
  @override
  String _key() => '|(${(items.map((i) => i.key).toList()..sort()).join(',')})';
}

final class GXor extends GateExpr {
  GXor(this.left, this.right);
  final GateExpr left;
  final GateExpr right;

  @override
  bool eval(Map<String, bool> env) => left.eval(env) != right.eval(env);
  @override
  Set<String> get vars => {...left.vars, ...right.vars};
  @override
  String _key() => '^(${([left.key, right.key]..sort()).join(',')})';
}

/// Flattened AND: no nested ANDs, no single-operand wrapper.
GateExpr gAnd(Iterable<GateExpr> items) {
  final flat = [
    for (final item in items)
      if (item is GAnd) ...item.items else item,
  ];
  if (flat.isEmpty) return GConst(true);
  return flat.length == 1 ? flat.single : GAnd(flat);
}

/// Flattened OR: no nested ORs, no single-operand wrapper.
GateExpr gOr(Iterable<GateExpr> items) {
  final flat = [
    for (final item in items)
      if (item is GOr) ...item.items else item,
  ];
  if (flat.isEmpty) return GConst(false);
  return flat.length == 1 ? flat.single : GOr(flat);
}

/// Renders in the app's notation (`¬`, `∧`, `∨`, `⊕`).
String showGateExpr(GateExpr expression) {
  String operand(GateExpr e) =>
      e is GAnd || e is GOr || e is GXor
          ? '(${showGateExpr(e)})'
          : showGateExpr(e);
  return switch (expression) {
    GVar(:final name) => name,
    GConst(:final value) => value ? '1' : '0',
    GNot(:final child) => '¬${operand(child)}',
    GAnd(:final items) => items.map(operand).join(' ∧ '),
    GOr(:final items) => items.map(operand).join(' ∨ '),
    GXor(:final left, :final right) => '${operand(left)} ⊕ ${operand(right)}',
  };
}

// ── Circuit ───────────────────────────────────────────────────────────────

enum GateType { input, constant, not, and, or, xor, nand, nor, xnor, output }

enum CircuitKind { common, nandOnly, norOnly }

class Gate {
  Gate(this.id, this.type, this.inputs, {this.label = '', this.value = false});

  final int id;
  final GateType type;
  final List<int> inputs;

  /// Variable name, for inputs.
  final String label;

  /// Fixed value, for constants.
  final bool value;
}

/// Combinational circuit. Gates are in topological order (each gate comes
/// after the gates feeding it) and the last one is the output.
class Circuit {
  Circuit._(this.gates);

  final List<Gate> gates;

  Gate get output => gates.last;
  Iterable<Gate> get inputs => gates.where((g) => g.type == GateType.input);

  /// Logic gates (not counting inputs, constants or the output).
  int get gateCount => gates.where(_isLogic).length;

  /// Total gate inputs: the classic cost measure of a circuit.
  int get gateInputs =>
      gates.where(_isLogic).fold(0, (sum, gate) => sum + gate.inputs.length);

  static bool _isLogic(Gate gate) =>
      gate.type != GateType.input &&
      gate.type != GateType.constant &&
      gate.type != GateType.output;

  /// Value of every gate (indexed by id) for the given inputs.
  List<bool> simulate(Map<String, bool> values) {
    final result = List<bool>.filled(gates.length, false);
    for (final gate in gates) {
      final ins = [for (final id in gate.inputs) result[id]];
      result[gate.id] = switch (gate.type) {
        GateType.input => values[gate.label] ?? false,
        GateType.constant => gate.value,
        GateType.output => ins.single,
        GateType.not => !ins.single,
        GateType.and => ins.every((v) => v),
        GateType.or => ins.any((v) => v),
        GateType.xor => ins.fold(false, (acc, v) => acc != v),
        GateType.nand => !ins.every((v) => v),
        GateType.nor => !ins.any((v) => v),
        GateType.xnor => !ins.fold(false, (acc, v) => acc != v),
      };
    }
    return result;
  }

  /// A single gate wired to its inputs, to show its symbol.
  static Circuit single(GateType type) {
    final names = type == GateType.not ? ['p'] : ['p', 'q'];
    final builder = _Builder(names);
    builder.finish(
      builder._add(type, [for (var i = 0; i < names.length; i++) i]),
    );
    return Circuit._(builder.gates);
  }

  /// AND/OR/NOT/XOR circuit following the structure of [expression];
  /// repeated subexpressions share a gate.
  static Circuit common(GateExpr expression, List<String> variables) {
    final builder = _Builder(variables);
    builder.finish(builder.common(expression));
    return Circuit._(builder.gates);
  }

  /// NAND-only circuit. From a minimal sum of products this yields the
  /// classic two-level NAND–NAND form.
  static Circuit nandOnly(GateExpr expression, List<String> variables) {
    final builder = _Builder(variables);
    builder.finish(builder.universal(expression, GateType.nand));
    return Circuit._(builder.gates);
  }

  /// NOR-only circuit. From a minimal product of sums this yields the
  /// classic two-level NOR–NOR form.
  static Circuit norOnly(GateExpr expression, List<String> variables) {
    final builder = _Builder(variables);
    builder.finish(builder.universal(expression, GateType.nor));
    return Circuit._(builder.gates);
  }
}

class _Builder {
  _Builder(List<String> variables) {
    for (final name in variables) {
      _inputs[name] = _add(GateType.input, const [], label: name);
    }
  }

  final gates = <Gate>[];
  final _inputs = <String, int>{};
  final _memo = <String, int>{};
  final _constants = <bool, int>{};

  int _add(
    GateType type,
    List<int> inputs, {
    String label = '',
    bool value = false,
  }) {
    final gate = Gate(gates.length, type, inputs, label: label, value: value);
    gates.add(gate);
    return gate.id;
  }

  /// Reuses an identical gate if it already exists.
  int _gate(GateType type, List<int> inputs) {
    final sorted = [...inputs]..sort();
    final key = '${type.name}(${sorted.join(',')})';
    return _memo[key] ??= _add(type, inputs);
  }

  int _constant(bool value) =>
      _constants[value] ??= _add(GateType.constant, const [], value: value);

  int _input(String name) =>
      _inputs[name] ??= _add(GateType.input, const [], label: name);

  void finish(int source) => _add(GateType.output, [source]);

  int common(GateExpr expression) => switch (expression) {
    GVar(:final name) => _input(name),
    GConst(:final value) => _constant(value),
    GNot(:final child) => _gate(GateType.not, [common(child)]),
    GAnd(:final items) => _gate(GateType.and, items.map(common).toList()),
    GOr(:final items) => _gate(GateType.or, items.map(common).toList()),
    GXor(:final left, :final right) => _gate(GateType.xor, [
      common(left),
      common(right),
    ]),
  };

  /// Turns a signal into a real gate. A pending inversion is resolved with
  /// the universal gate and its inputs tied; if the signal already is the
  /// output of such an inverter, the double negation cancels for free.
  int _materialize(({int id, bool inverted}) signal, GateType type) {
    if (!signal.inverted) return signal.id;
    final gate = gates[signal.id];
    if (gate.type == type &&
        gate.inputs.length == 2 &&
        gate.inputs[0] == gate.inputs[1]) {
      return gate.inputs[0];
    }
    return _gate(type, [signal.id, signal.id]);
  }

  int universal(GateExpr expression, GateType type) {
    ({int id, bool inverted}) plain(int id) => (id: id, inverted: false);
    ({int id, bool inverted}) flip(({int id, bool inverted}) s) => (
      id: s.id,
      inverted: !s.inverted,
    );
    int real(({int id, bool inverted}) s) => _materialize(s, type);

    ({int id, bool inverted}) build(GateExpr node) {
      switch (node) {
        case GVar(:final name):
          return plain(_input(name));
        case GConst(:final value):
          return plain(_constant(value));
        case GNot(:final child):
          return flip(build(child));
        case GXor(:final left, :final right):
          return build(
            gOr([
              gAnd([left, GNot(right)]),
              gAnd([GNot(left), right]),
            ]),
          );
        case GAnd(:final items):
          final ins = items.map(build).toList();
          // NAND: AND = ¬NAND(a, b).   NOR: AND(a, b) = NOR(¬a, ¬b).
          return type == GateType.nand
              ? (id: _gate(type, ins.map(real).toList()), inverted: true)
              : plain(_gate(type, [for (final i in ins) real(flip(i))]));
        case GOr(:final items):
          final ins = items.map(build).toList();
          // NAND: OR(a, b) = NAND(¬a, ¬b).   NOR: OR = ¬NOR(a, b).
          return type == GateType.nand
              ? plain(_gate(type, [for (final i in ins) real(flip(i))]))
              : (id: _gate(type, ins.map(real).toList()), inverted: true);
      }
    }

    return real(build(expression));
  }
}

// ── Sources for one evaluated expression ──────────────────────────────────

/// The expressions a circuit can be drawn from, for one evaluated function.
class CircuitSources {
  CircuitSources._({
    required this.variables,
    required this.original,
    required this.sop,
    required this.pos,
  });

  /// Inputs in the order the truth table uses (first = most significant).
  final List<String> variables;

  /// The expression as typed, rewritten into circuit gates.
  final GateExpr original;

  /// Minimal sum of products / product of sums, when the function has 2–5
  /// variables (what [KarnaughSolver] minimizes); null otherwise.
  final GateExpr? sop;
  final GateExpr? pos;

  bool get hasMinimal => sop != null && pos != null;

  /// What each kind of circuit is built from. NAND–NAND comes from the
  /// minimal SOP and NOR–NOR from the minimal POS (the textbook two-level
  /// forms); without a minimal form they convert the original expression.
  GateExpr sourceFor(CircuitKind kind, {required bool simplified}) =>
      switch (kind) {
        CircuitKind.common => (simplified ? sop : null) ?? original,
        CircuitKind.nandOnly => sop ?? original,
        CircuitKind.norOnly => pos ?? original,
      };

  Circuit build(CircuitKind kind, {required bool simplified}) {
    final source = sourceFor(kind, simplified: simplified);
    return switch (kind) {
      CircuitKind.common => Circuit.common(source, variables),
      CircuitKind.nandOnly => Circuit.nandOnly(source, variables),
      CircuitKind.norOnly => Circuit.norOnly(source, variables),
    };
  }

  /// [postfix] and [tableVariables] come from an evaluated `TruthTable`;
  /// [minterms] are the row indices where it outputs 1. Constants `0` / `1`
  /// may appear in [tableVariables] (the table treats them as columns) but
  /// are not circuit inputs.
  static CircuitSources fromPostfix({
    required String postfix,
    required List<String> tableVariables,
    required Set<int> minterms,
  }) {
    final original = GateExpr.fromLogicNode(
      LogicSimplifier.parsePostfix(postfix),
    );
    final variables = [
      for (final v in tableVariables)
        if (v != '0' && v != '1') v,
    ];
    final canMinimize =
        variables.length == tableVariables.length &&
        variables.length >= kMinKarnaughVariables &&
        variables.length <= kMaxKarnaughVariables;
    GateExpr? sop;
    GateExpr? pos;
    if (canMinimize) {
      sop = _fromKarnaugh(
        KarnaughSolver.solve(
          variables: variables,
          minterms: minterms,
          form: KarnaughForm.sop,
        ),
      );
      pos = _fromKarnaugh(
        KarnaughSolver.solve(
          variables: variables,
          minterms: minterms,
          form: KarnaughForm.pos,
        ),
      );
    }
    return CircuitSources._(
      variables: variables,
      original: original,
      sop: sop,
      pos: pos,
    );
  }

  /// Builds the minimal expression straight from the implicant patterns
  /// (`1` = variable, `0` = negated, `-` = eliminated). SOP patterns group
  /// ones, so a `0` bit is a negated literal; POS patterns group zeros, so
  /// the literal polarity flips.
  static GateExpr _fromKarnaugh(KarnaughResult result) {
    final isSop = result.form == KarnaughForm.sop;
    if (result.isConstant) return GConst(result.expression.trim() == '1');
    final terms = <GateExpr>[];
    for (final group in result.groups) {
      final literals = <GateExpr>[];
      for (var i = 0; i < group.pattern.length; i++) {
        final bit = group.pattern[i];
        if (bit == '-') continue;
        final variable = GVar(result.variables[i]);
        final negated = isSop ? bit == '0' : bit == '1';
        literals.add(negated ? GNot(variable) : variable);
      }
      terms.add(isSop ? gAnd(literals) : gOr(literals));
    }
    return isSop ? gOr(terms) : gAnd(terms);
  }
}
