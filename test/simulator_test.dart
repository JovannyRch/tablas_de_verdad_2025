import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:tablas_de_verdad_2025/class/circuit.dart';
import 'package:tablas_de_verdad_2025/class/simulator.dart';
import 'package:tablas_de_verdad_2025/class/truth_table.dart';

void main() {
  test('switches, a gate and an LED', () {
    final board = SimBoard();
    final p = board.add(GateType.input, Offset.zero);
    final q = board.add(GateType.input, Offset.zero);
    final gate = board.add(GateType.xor, Offset.zero);
    final led = board.add(GateType.output, Offset.zero);
    board
      ..connect(p, gate, 0)
      ..connect(q, gate, 1)
      ..connect(gate, led, 0);

    expect(p.label, 'p');
    expect(q.label, 'q');
    expect(led.label, 'f');
    expect(board.simulate()[led.id], isFalse);
    p.on = true;
    expect(board.simulate()[led.id], isTrue);
    q.on = true;
    expect(board.simulate()[led.id], isFalse);
  });

  test('free inputs read 0 and removing a part disconnects it', () {
    final board = SimBoard();
    final p = board.add(GateType.input, Offset.zero)..on = true;
    final not = board.add(GateType.not, Offset.zero);
    final led = board.add(GateType.output, Offset.zero);
    board.connect(not, led, 0);
    expect(board.simulate()[led.id], isTrue);
    board.connect(p, not, 0);
    expect(board.simulate()[led.id], isFalse);
    board.remove(p);
    expect(not.sources.single, isNull);
    expect(board.simulate()[led.id], isTrue);
  });

  test('an LED cannot feed another part', () {
    final board = SimBoard();
    final led = board.add(GateType.output, Offset.zero);
    final not = board.add(GateType.not, Offset.zero);
    board.connect(led, not, 0);
    expect(not.sources.single, isNull);
  });

  test('resizing keeps existing connections', () {
    final board = SimBoard();
    final p = board.add(GateType.input, Offset.zero);
    final and = board.add(GateType.and, Offset.zero);
    board.connect(p, and, 1);
    board.setInputs(and, 4);
    expect(and.sources, [null, p.id, null, null]);
    board.setInputs(and, 2);
    expect(and.sources, [null, p.id]);
  });

  test('a feedback loop settles instead of hanging', () {
    final board = SimBoard();
    final not = board.add(GateType.not, Offset.zero);
    board.connect(not, not, 0); // ring oscillator
    expect(() => board.simulate(), returnsNormally);
  });

  test('loads a generated circuit and reproduces its truth table', () {
    final table = TruthTable('(p∧q)∨(¬p∧r)', 'en')..makeAll();
    final sources = CircuitSources.fromPostfix(
      postfix: table.postfix,
      tableVariables: table.variables,
      minterms: {
        for (final row in table.table)
          if (row.result == '1') row.index,
      },
    );
    final circuit = sources.build(CircuitKind.nandOnly, simplified: true);
    final board = SimBoard()..load(circuit, const {});
    final switches = board.parts.where((p) => p.type == GateType.input);
    final led = board.parts.singleWhere((p) => p.type == GateType.output);
    final vars = table.variables;
    for (final row in table.table) {
      for (final s in switches) {
        final bit = vars.indexOf(s.label);
        s.on = row.index & (1 << (vars.length - bit - 1)) != 0;
      }
      expect(board.simulate()[led.id], row.result == '1');
    }
  });

  test('saves and restores the board', () {
    final board = SimBoard();
    final p = board.add(GateType.input, const Offset(10, 20))..on = true;
    final led = board.add(GateType.output, const Offset(100, 20));
    board.connect(p, led, 0);

    final restored = SimBoard()..decode(board.encode());
    expect(restored.parts.length, 2);
    expect(restored.parts.first.position, const Offset(10, 20));
    expect(restored.simulate()[restored.parts.last.id], isTrue);
    // New ids don't collide with restored ones.
    expect(restored.add(GateType.and, Offset.zero).id, 2);
  });

  test('ignores a corrupt saved board', () {
    final board = SimBoard()..add(GateType.input, Offset.zero);
    board.decode('{"not": "a list"}');
    expect(board.parts.length, 1);
    final fresh = SimBoard()..decode('[{"id": "x"}, 42]');
    expect(fresh.parts, isEmpty);
  });
}
