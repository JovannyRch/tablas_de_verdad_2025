/// Boolean-algebra notation → the canonical operators the parser speaks.
///
/// A digital-logic student writes `A·B + C'`; the parser and the keypad speak
/// propositional notation (`A∧B∨¬C`). This module translates the former into
/// the latter so both audiences can type into the same field.
///
/// Shared by `TruthTable.formatInput()` and `ExpressionValidator.validate()`
/// on purpose: the set of accepted aliases must not drift between what
/// validates in real time and what actually evaluates.
library;

/// Characters that can be operands — must stay in sync with
/// `TruthTable.alphabet` and `ExpressionValidator._alphabet`.
const String kNotationOperands =
    'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz01';

/// Aliases for disjunction (OR).
const String kOrAliases = '+';

/// Aliases for conjunction (AND). Covers the middle-dot variants that arrive
/// when pasting from textbooks or PDFs, plus the ASCII `*`.
const String kAndAliases = '·∙⋅*';

/// Postfix complement marks: `A'` means `¬A`. `’` is the smart quote that
/// comes with text pasted from Word or a web page.
const String kComplementMarks = "'’";

const String _or = '∨';
const String _and = '∧';
const String _not = '¬';

/// True when [input] contains any boolean-algebra notation at all. Cheap
/// pre-check for callers that want to skip the rewrite entirely.
bool hasBooleanNotation(String input) {
  for (final ch in input.split('')) {
    if (kOrAliases.contains(ch) ||
        kAndAliases.contains(ch) ||
        kComplementMarks.contains(ch)) {
      return true;
    }
  }
  return false;
}

/// Rewrites boolean-algebra notation into the canonical operator set.
///
/// - `+` → `∨`
/// - `·`, `∙`, `⋅`, `*` → `∧`
/// - postfix `'` → prefix `¬`, applied to the operand it follows:
///   `A'` → `¬A`, `(A+B)'` → `¬(A∨B)`, `A''` → `¬¬A`.
///
/// A complement mark with no operand in front of it (`+'B`) is left untouched
/// so the caller reports it as the syntax error it is, rather than silently
/// negating the wrong term.
///
/// Expects brackets already normalized to `(` / `)`.
String normalizeBooleanNotation(String input) {
  if (!hasBooleanNotation(input)) return input;

  final out = <String>[];

  // Index in [out] where the most recent complete operand begins — the target
  // a complement mark applies to. -1 means "no operand to complement here".
  int lastOperandStart = -1;

  // Start indices of the currently open `(` groups. Every entry is strictly
  // less than [lastOperandStart] whenever a complement is inserted (an open
  // group necessarily started before the operand now being complemented), so
  // insertions never invalidate them.
  final openGroups = <int>[];

  for (final ch in input.split('')) {
    if (kOrAliases.contains(ch)) {
      out.add(_or);
      lastOperandStart = -1;
    } else if (kAndAliases.contains(ch)) {
      out.add(_and);
      lastOperandStart = -1;
    } else if (kComplementMarks.contains(ch)) {
      if (lastOperandStart < 0) {
        out.add(ch); // no operand: leave it for the caller to reject
      } else {
        // Insert, don't append: the complement binds to the operand it
        // follows, and stays bound if another mark follows it (`A''`).
        out.insert(lastOperandStart, _not);
      }
    } else if (ch == '(') {
      openGroups.add(out.length);
      out.add(ch);
      lastOperandStart = -1;
    } else if (ch == ')') {
      out.add(ch);
      lastOperandStart = openGroups.isEmpty ? -1 : openGroups.removeLast();
    } else if (kNotationOperands.contains(ch)) {
      lastOperandStart = out.length;
      out.add(ch);
    } else {
      out.add(ch);
      lastOperandStart = -1;
    }
  }

  return out.join();
}
