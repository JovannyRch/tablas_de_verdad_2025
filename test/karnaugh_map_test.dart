import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:tablas_de_verdad_2025/class/karnaugh_map.dart';

void main() {
  KarnaughResult solve(
    List<String> vars,
    Set<int> minterms, {
    KarnaughForm form = KarnaughForm.sop,
  }) => KarnaughSolver.solve(variables: vars, minterms: minterms, form: form);

  Set<String> patterns(KarnaughResult r) =>
      r.groups.map((g) => g.pattern).toSet();

  group('layout', () {
    test('2 variables -> 2x2 map, rows=A cols=B', () {
      final r = solve(['A', 'B'], {3});
      expect(r.rowCount, 2);
      expect(r.colCount, 2);
      expect(r.rowVariables, 'A');
      expect(r.colVariables, 'B');
      expect(r.rowLabels, ['0', '1']);
      expect(r.colLabels, ['0', '1']);
      // minterm 3 = A=1,B=1 -> bottom-right cell
      expect(r.minterms[1][1], 3);
      expect(r.values[1][1], 1);
    });

    test('3 variables -> 2x4 map with gray-coded columns', () {
      final r = solve(['A', 'B', 'C'], {0});
      expect(r.rowCount, 2);
      expect(r.colCount, 4);
      expect(r.rowVariables, 'A');
      expect(r.colVariables, 'BC');
      expect(r.colLabels, ['00', '01', '11', '10']);
      // Column order is gray code: BC = 00,01,11,10 -> minterms 0,1,3,2 on row A=0
      expect(r.minterms[0], [0, 1, 3, 2]);
      expect(r.minterms[1], [4, 5, 7, 6]);
    });

    test('4 variables -> 4x4 map', () {
      final r = solve(['A', 'B', 'C', 'D'], {5});
      expect(r.rowCount, 4);
      expect(r.colCount, 4);
      expect(r.rowVariables, 'AB');
      expect(r.colVariables, 'CD');
      // Row AB=01 (gray position 1), col CD=01 (gray position 1) -> minterm 5
      expect(r.minterms[1][1], 5);
    });

    test('rejects unsupported variable counts', () {
      expect(() => solve(['A'], {1}), throwsArgumentError);
      expect(
        () => solve(['A', 'B', 'C', 'D', 'E', 'F'], {1}),
        throwsArgumentError,
      );
    });
  });

  group('constants', () {
    test('contradiction -> SOP 0 / POS 0 is constant', () {
      final r = solve(['A', 'B'], {});
      expect(r.isConstant, true);
      expect(r.expression, '0');
      expect(r.groups, isEmpty);
    });

    test('tautology -> SOP 1', () {
      final r = solve(['A', 'B'], {0, 1, 2, 3});
      expect(r.isConstant, true);
      expect(r.expression, '1');
    });

    test('tautology -> POS 1 (no zeros to group)', () {
      final r = solve(['A', 'B'], {0, 1, 2, 3}, form: KarnaughForm.pos);
      expect(r.isConstant, true);
      expect(r.expression, '1');
    });
  });

  group('SOP minimization', () {
    test('single variable elimination: AB + AB̄ = A', () {
      final r = solve(['A', 'B'], {2, 3});
      expect(patterns(r), {'1-'});
      expect(r.expression, 'A');
    });

    test('XNOR has two single-cell groups', () {
      final r = solve(['A', 'B'], {0, 3});
      expect(patterns(r), {'00', '11'});
      expect(r.groups.every((g) => g.cells.length == 1), true);
      expect(r.expression, contains('¬A ∧ ¬B'));
      expect(r.expression, contains('A ∧ B'));
    });

    test('3 vars: Σ(0,2,4,6) = ¬C', () {
      final r = solve(['A', 'B', 'C'], {0, 2, 4, 6});
      expect(patterns(r), {'--0'});
      expect(r.expression, '¬C');
      // Wrap-around group: columns BC=00 and BC=10 (positions 0 and 3)
      final cols = r.groups.first.cells.map((c) => c.col).toSet();
      expect(cols, {0, 3});
      expect(r.groups.first.cells.length, 4);
    });

    test('4 vars: four corners = ¬B ∧ ¬D', () {
      final r = solve(['A', 'B', 'C', 'D'], {0, 2, 8, 10});
      expect(patterns(r), {'-0-0'});
      expect(r.expression, '(¬B ∧ ¬D)');
      expect(r.groups.first.cells.toSet(), {
        const KarnaughCellRef(0, 0),
        const KarnaughCellRef(0, 3),
        const KarnaughCellRef(3, 0),
        const KarnaughCellRef(3, 3),
      });
    });

    test('classic textbook case: Σ(0,1,2,5,6,7) needs 3 groups', () {
      // Cyclic prime implicant structure; minimal cover has 3 terms of 2 cells.
      final r = solve(['A', 'B', 'C'], {0, 1, 2, 5, 6, 7});
      expect(r.groups.length, 3);
      expect(r.groups.every((g) => g.cells.length == 2), true);
    });

    test('essential implicants are preferred over redundant covers', () {
      // Σ(0,1,3,7): minimal = ¬A¬B + C... no: 0=000,1=001,3=011,7=111
      // pairs: (0,1)=00-, (1,3)=0-1, (3,7)=-11 -> minimal 2 terms
      final r = solve(['A', 'B', 'C'], {0, 1, 3, 7});
      expect(r.groups.length, 2);
      final totalLiterals = r.groups.fold<int>(
        0,
        (acc, g) => acc + g.pattern.replaceAll('-', '').length,
      );
      expect(totalLiterals, 4);
    });
  });

  group('POS minimization', () {
    test('groups the zeros: f = A + B -> POS keeps single zero cell', () {
      // f(A,B) = A ∨ B -> minterms {1,2,3}, single 0 at minterm 0
      final r = solve(['A', 'B'], {1, 2, 3}, form: KarnaughForm.pos);
      expect(patterns(r), {'00'});
      expect(r.expression, '(A ∨ B)');
    });

    test('4 vars POS eliminates variables across zeros', () {
      // Zeros at minterms 0..7 (A=0) -> POS = A
      final r = solve(
        ['A', 'B', 'C', 'D'],
        {8, 9, 10, 11, 12, 13, 14, 15},
        form: KarnaughForm.pos,
      );
      expect(patterns(r), {'0---'});
      expect(r.expression, 'A');
    });
  });

  group('group geometry', () {
    test('every group size is a power of two', () {
      // A few arbitrary functions
      final cases = [
        {0, 1, 2, 5, 6, 7},
        {1, 2, 4, 7},
        {0, 3, 5, 6, 9, 10, 12, 15},
      ];
      for (final minterms in cases) {
        final r = solve(['A', 'B', 'C', 'D'], minterms);
        for (final g in r.groups) {
          final size = g.cells.length;
          expect(size & (size - 1), 0, reason: 'group of $size cells');
        }
      }
    });

    test('groups cover all target cells', () {
      final minterms = {1, 3, 4, 6, 9, 11, 12, 14};
      final r = solve(['A', 'B', 'C', 'D'], minterms);
      final covered = <int>{};
      for (final g in r.groups) {
        for (final cell in g.cells) {
          covered.add(r.minterms[cell.row][cell.col]);
        }
      }
      expect(covered, minterms);
    });
  });

  /// Value of the minimized result at minterm [m], read off its groups.
  bool evaluate(KarnaughResult r, int m) {
    final n = r.variables.length;
    final bits = m.toRadixString(2).padLeft(n, '0');
    if (r.isConstant) return r.expression == '1';
    bool literal(String pattern, int i) =>
        pattern[i] == '-' || pattern[i] == bits[i];
    bool inGroup(String p) =>
        List.generate(n, (i) => literal(p, i)).every((v) => v);
    return r.form == KarnaughForm.sop
        ? r.groups.any((g) => inGroup(g.pattern))
        : !r.groups.any((g) => inGroup(g.pattern));
  }

  group("don't cares", () {
    test('textbook: Σm(1,3,7,11,15) + d(0,2,5) needs two 2-literal terms', () {
      final r = KarnaughSolver.solve(
        variables: ['A', 'B', 'C', 'D'],
        minterms: {1, 3, 7, 11, 15},
        dontCares: {0, 2, 5},
        form: KarnaughForm.sop,
      );
      // ¬A¬B ∨ CD and ¬AD ∨ CD are equally minimal (2 terms, 4 literals).
      expect(r.groups.length, 2);
      expect(patterns(r), contains('--11'));
      expect(
        r.groups.every((g) => g.pattern.replaceAll('-', '').length == 2),
        isTrue,
      );
    });

    test('X cells show as don\'t care and groups include them', () {
      final r = KarnaughSolver.solve(
        variables: ['A', 'B'],
        minterms: {3},
        dontCares: {1},
        form: KarnaughForm.sop,
      );
      expect(r.values[0][1], kKarnaughDontCare); // minterm 1
      expect(r.expression, 'B');
      expect(r.groups.single.cells.length, 2);
    });

    test('a don\'t care that does not help is left out', () {
      final r = KarnaughSolver.solve(
        variables: ['A', 'B', 'C'],
        minterms: {7},
        dontCares: {0},
        form: KarnaughForm.sop,
      );
      expect(r.expression, '(A ∧ B ∧ C)');
    });

    test('a minterm listed as don\'t care too stays a minterm', () {
      final r = KarnaughSolver.solve(
        variables: ['A', 'B'],
        minterms: {0},
        dontCares: {0},
        form: KarnaughForm.sop,
      );
      expect(r.values[0][0], 1);
      expect(r.expression, '(¬A ∧ ¬B)');
    });

    test('ones and X filling the map make a constant', () {
      KarnaughResult s(KarnaughForm f) => KarnaughSolver.solve(
        variables: ['A', 'B'],
        minterms: {0, 1},
        dontCares: {2, 3},
        form: f,
      );
      expect(s(KarnaughForm.sop).expression, '1');
      // POS groups zeros: there are none.
      expect(s(KarnaughForm.pos).expression, '1');
      final none = KarnaughSolver.solve(
        variables: ['A', 'B'],
        minterms: const {},
        dontCares: {1, 2},
        form: KarnaughForm.sop,
      );
      expect(none.expression, '0');
    });

    test('POS groups zeros and may use X', () {
      // zeros at 4,6 with X at 5,7: one group A' ... POS term (¬A).
      final r = KarnaughSolver.solve(
        variables: ['A', 'B', 'C'],
        minterms: {0, 1, 2, 3},
        dontCares: {5, 7},
        form: KarnaughForm.pos,
      );
      expect(r.expression, '¬A');
    });
  });

  group('5 variables', () {
    final vars = ['A', 'B', 'C', 'D', 'E'];

    test('two 4x4 maps selected by A', () {
      final r = solve(vars, {16 + 5});
      expect(r.mapCount, 2);
      expect(r.mapVariable, 'A');
      expect(r.rowVariables, 'BC');
      expect(r.colVariables, 'DE');
      expect(r.rowCount, 4);
      expect(r.colCount, 8);
      expect(r.mapColCount, 4);
      // A=0 map is the left half, A=1 the right one.
      expect(r.minterms[0].sublist(0, 4), [0, 1, 3, 2]);
      expect(r.minterms[0].sublist(4), [16, 17, 19, 18]);
      // 21 = A=1, BC=01 (row 1), DE=01 (col 1) → right map.
      expect(r.values[1][4 + 1], 1);
    });

    test('textbook: three terms for Σm(0,2,4,6,9,13,21,23,25,29,31)', () {
      final m = {0, 2, 4, 6, 9, 13, 21, 23, 25, 29, 31};
      final r = solve(vars, m);
      expect(r.groups.length, 3);
      expect(patterns(r), {'00--0', '-1-01', '1-1-1'});
    });

    test('a group spanning both maps appears in both slices', () {
      // ¬B ∧ ¬C ∧ ¬D ∧ ¬E: cells 0 and 16, same spot in each map.
      final r = solve(vars, {0, 16});
      expect(r.expression, '(¬B ∧ ¬C ∧ ¬D ∧ ¬E)');
      final left = r.subMap(0);
      final right = r.subMap(1);
      expect(left.colCount, 4);
      expect(left.groups.single.cells, [const KarnaughCellRef(0, 0)]);
      expect(right.groups.single.cells, [const KarnaughCellRef(0, 0)]);
      expect(right.minterms[0][0], 16);
    });

    test('a group only in one map leaves the other slice empty', () {
      final r = solve(vars, {31});
      expect(r.subMap(0).groups.single.cells, isEmpty);
      expect(r.subMap(1).groups.single.cells, hasLength(1));
    });
  });

  test('random functions with don\'t cares minimize correctly (2–5 vars)', () {
    final random = Random(7);
    for (var n = 2; n <= 5; n++) {
      final vars = ['A', 'B', 'C', 'D', 'E'].sublist(0, n);
      for (var trial = 0; trial < 60; trial++) {
        final ones = <int>{};
        final dcs = <int>{};
        for (var m = 0; m < 1 << n; m++) {
          final roll = random.nextInt(10);
          if (roll < 4) {
            ones.add(m);
          } else if (roll < 5) {
            dcs.add(m);
          }
        }
        for (final form in KarnaughForm.values) {
          final r = KarnaughSolver.solve(
            variables: vars,
            minterms: ones,
            dontCares: dcs,
            form: form,
          );
          for (var m = 0; m < 1 << n; m++) {
            if (dcs.contains(m)) continue;
            expect(
              evaluate(r, m),
              ones.contains(m),
              reason: '${form.name} n=$n ones=$ones dc=$dcs → ${r.expression}',
            );
          }
          // Never worse than ignoring the don't cares.
          final plain = KarnaughSolver.solve(
            variables: vars,
            minterms: ones,
            form: form,
          );
          expect(r.groups.length, lessThanOrEqualTo(plain.groups.length));
        }
      }
    }
  });

  test('a hard 5-variable map finishes quickly', () {
    // Parity-like functions have no merges and many equal covers.
    final odd = {
      for (var m = 0; m < 32; m++)
        if (m.toRadixString(2).replaceAll('0', '').length.isOdd) m,
    };
    final watch = Stopwatch()..start();
    final r = KarnaughSolver.solve(
      variables: ['A', 'B', 'C', 'D', 'E'],
      minterms: odd,
      dontCares: const {},
      form: KarnaughForm.sop,
    );
    expect(r.groups.length, 16);
    // Cyclic cover with lots of ties.
    final cyclic = KarnaughSolver.solve(
      variables: ['A', 'B', 'C', 'D', 'E'],
      minterms: {0, 1, 5, 7, 15, 14, 10, 8, 16, 17, 21, 23, 31, 30, 26, 24},
      form: KarnaughForm.sop,
    );
    expect(cyclic.groups, isNotEmpty);
    expect(watch.elapsedMilliseconds, lessThan(3000));
  });
}
