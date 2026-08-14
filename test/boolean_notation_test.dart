import 'package:flutter_test/flutter_test.dart';
import 'package:tablas_de_verdad_2025/class/truth_table.dart';
import 'package:tablas_de_verdad_2025/utils/boolean_notation.dart';
import 'package:tablas_de_verdad_2025/utils/expression_validator.dart';

/// Builds and evaluates [expr], returning the result column top-to-bottom.
List<String> _results(String expr) {
  final tt = TruthTable(expr, 'en');
  expect(tt.makeAll(), isTrue, reason: tt.errorMessage);
  return tt.table.map((r) => r.result).toList();
}

ValidationResult _validate(String expr) => ExpressionValidator.validate(
  expr,
  validationMsgUnmatched: 'unmatched',
  validationMsgMissingOperand: 'missing operand',
  validationMsgMissingOperator: 'missing operator',
  validationMsgTrailingOp: 'trailing',
  validationMsgValid: 'valid',
);

void main() {
  group('normalizeBooleanNotation', () {
    test('leaves propositional notation untouched', () {
      expect(normalizeBooleanNotation('p∧q∨¬r'), 'p∧q∨¬r');
      expect(normalizeBooleanNotation('(A⇒B)⇔C'), '(A⇒B)⇔C');
    });

    test('rewrites + as disjunction and · as conjunction', () {
      expect(normalizeBooleanNotation('A+B'), 'A∨B');
      expect(normalizeBooleanNotation('A·B'), 'A∧B');
    });

    test('accepts every conjunction alias', () {
      for (final alias in kAndAliases.split('')) {
        expect(normalizeBooleanNotation('A${alias}B'), 'A∧B');
      }
    });

    test('turns a postfix complement into a prefix negation', () {
      expect(normalizeBooleanNotation("A'"), '¬A');
      expect(normalizeBooleanNotation("A'+B"), '¬A∨B');
      expect(normalizeBooleanNotation("A+B'"), 'A∨¬B');
    });

    test('complements a whole parenthesized group', () {
      expect(normalizeBooleanNotation("(A+B)'"), '¬(A∨B)');
      expect(normalizeBooleanNotation("(A+B)'·C"), '¬(A∨B)∧C');
      expect(normalizeBooleanNotation("((A+B)'+C)"), '(¬(A∨B)∨C)');
    });

    test('stacks repeated complements', () {
      expect(normalizeBooleanNotation("A''"), '¬¬A');
    });

    test('accepts the smart quote from pasted text', () {
      expect(normalizeBooleanNotation('A’'), '¬A');
    });

    test('leaves a complement with no operand for the parser to reject', () {
      // `+'B` is a syntax error; silently negating B would be worse than
      // reporting it.
      expect(normalizeBooleanNotation("A+'B"), "A∨'B");
    });

    test('handles a full mixed expression', () {
      expect(normalizeBooleanNotation("A·B+C'·(D+E)'"), 'A∧B∨¬C∧¬(D∨E)');
    });
  });

  group('TruthTable with boolean-algebra notation', () {
    test('A+B matches A∨B', () {
      expect(_results('A+B'), _results('A∨B'));
    });

    test('A·B matches A∧B', () {
      expect(_results('A·B'), _results('A∧B'));
    });

    test("A' matches ¬A", () {
      expect(_results("A'"), _results('¬A'));
    });

    test("(A+B)' matches De Morgan's A'·B'", () {
      expect(_results("(A+B)'"), _results("A'·B'"));
    });

    test('a mixed expression matches its propositional twin', () {
      expect(_results("A·B+C'"), _results('A∧B∨¬C'));
    });

    test('brackets are normalized before the complement is applied', () {
      expect(_results("[A+B]'"), _results('¬(A∨B)'));
    });

    test('initialInfix keeps what the user actually typed', () {
      final tt = TruthTable("A·B+C'", 'en');
      expect(tt.makeAll(), isTrue);
      expect(tt.initialInfix, "A·B+C'");
    });

    test('a dangling complement is still a parse error', () {
      final tt = TruthTable("A+'B", 'en');
      expect(tt.makeAll(), isFalse);
      expect(tt.errorMessage, isNotEmpty);
    });
  });

  group('ExpressionValidator with boolean-algebra notation', () {
    test('accepts the notation instead of flagging invalid characters', () {
      expect(_validate('A+B').isValid, isTrue);
      expect(_validate('A·B').isValid, isTrue);
      expect(_validate("A·B+C'").isValid, isTrue);
      expect(_validate("(A+B)'").isValid, isTrue);
    });

    test('still rejects genuinely invalid characters', () {
      expect(_validate('A%B').hasError, isTrue);
    });

    test('agrees with the parser on a dangling complement', () {
      expect(_validate("A+'B").isValid, isFalse);
    });
  });
}
