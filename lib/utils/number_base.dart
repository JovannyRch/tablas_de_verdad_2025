/// Number-system calculator logic (bin/oct/dec/hex), kept apart from the UI so
/// it can be tested. Ported from the sibling app BoolLab.
library;

/// Why a number or an operation was rejected. The UI maps each code to a
/// localized message.
enum NumberBaseErrorCode {
  emptyNumber,
  invalidDigit,
  bitwiseNegative,
  divisionByZero,
  shiftTooLarge,
}

class NumberBaseException extends FormatException {
  const NumberBaseException(this.code, {this.detail = ''}) : super('');

  final NumberBaseErrorCode code;

  /// The offending digit, when there is one.
  final String detail;

  @override
  String get message => '${code.name}${detail.isEmpty ? '' : ': $detail'}';

  @override
  String toString() => 'NumberBaseException($message)';
}

enum NumberBase {
  binary(2, 'BIN'),
  octal(8, 'OCT'),
  decimal(10, 'DEC'),
  hex(16, 'HEX');

  const NumberBase(this.radix, this.short);

  final int radix;
  final String short;

  static const _digits = '0123456789ABCDEF';

  /// Valid digits in this base.
  String get digits => _digits.substring(0, radix);

  BigInt parse(String text) {
    final clean = text.replaceAll(RegExp(r'[\s_]'), '').toUpperCase();
    final negative = clean.startsWith('-');
    final body = negative ? clean.substring(1) : clean;
    if (body.isEmpty) {
      throw const NumberBaseException(NumberBaseErrorCode.emptyNumber);
    }
    for (final char in body.split('')) {
      if (!digits.contains(char)) {
        throw NumberBaseException(
          NumberBaseErrorCode.invalidDigit,
          detail: char,
        );
      }
    }
    final value = BigInt.parse(body, radix: radix);
    return negative ? -value : value;
  }

  String format(BigInt value) {
    final text = value.abs().toRadixString(radix).toUpperCase();
    return value.isNegative ? '-$text' : text;
  }
}

/// Groups digits right to left for readability: `1011011` → `101 1011`.
String groupDigits(String text, int size) {
  final negative = text.startsWith('-');
  final body = negative ? text.substring(1) : text;
  final buffer = StringBuffer();
  for (var i = 0; i < body.length; i++) {
    if (i > 0 && (body.length - i) % size == 0) buffer.write(' ');
    buffer.write(body[i]);
  }
  return '${negative ? '-' : ''}$buffer';
}

class DivisionStep {
  const DivisionStep(this.dividend, this.quotient, this.remainder);

  final BigInt dividend;
  final BigInt quotient;
  final int remainder;
}

/// Successive divisions from decimal to another base. The remainders, read
/// bottom to top, are the digits of the result.
List<DivisionStep> successiveDivisions(BigInt value, int radix) {
  final steps = <DivisionStep>[];
  var current = value.abs();
  final base = BigInt.from(radix);
  if (current == BigInt.zero) return [DivisionStep(current, current, 0)];
  while (current > BigInt.zero) {
    final quotient = current ~/ base;
    steps.add(DivisionStep(current, quotient, (current % base).toInt()));
    current = quotient;
  }
  return steps;
}

/// Positional expansion: 1011₂ → `1·2³ + 0·2² + 1·2¹ + 1·2⁰`.
String positionalExpansion(String digits, int radix) {
  final body = digits.replaceFirst('-', '');
  final terms = <String>[];
  for (var i = 0; i < body.length; i++) {
    final digit = int.parse(body[i], radix: 16);
    final power = body.length - i - 1;
    terms.add('$digit·$radix${_superscript(power)}');
  }
  return terms.join(' + ');
}

String _superscript(int value) {
  const map = '⁰¹²³⁴⁵⁶⁷⁸⁹';
  return value.toString().split('').map((d) => map[int.parse(d)]).join();
}

/// Two's-complement bit string of [value] in [bits] bits, or null if it
/// doesn't fit.
String? twosComplement(BigInt value, int bits) {
  final min = -(BigInt.one << (bits - 1));
  final max = (BigInt.one << (bits - 1)) - BigInt.one;
  if (value < min || value > max) return null;
  final masked = value.isNegative ? (BigInt.one << bits) + value : value;
  return masked.toRadixString(2).padLeft(bits, '0');
}

enum BaseOperation {
  add('+'),
  subtract('−'),
  multiply('×'),
  divide('÷'),
  and('AND'),
  or('OR'),
  xor('XOR'),
  nand('NAND'),
  nor('NOR'),
  shiftLeft('<<'),
  shiftRight('>>');

  const BaseOperation(this.symbol);

  final String symbol;

  bool get isBitwise => index >= BaseOperation.and.index;

  bool get isShift =>
      this == BaseOperation.shiftLeft || this == BaseOperation.shiftRight;
}

class OperationResult {
  const OperationResult(this.value, {this.remainder});

  final BigInt value;
  final BigInt? remainder;
}

/// Bitwise operations take non-negative operands; NAND and NOR use the bit
/// width of the wider operand.
OperationResult operate(BigInt a, BigInt b, BaseOperation operation) {
  if (operation.isBitwise && (a.isNegative || b.isNegative)) {
    throw const NumberBaseException(NumberBaseErrorCode.bitwiseNegative);
  }
  final width = a.bitLength > b.bitLength ? a.bitLength : b.bitLength;
  final mask = (BigInt.one << (width == 0 ? 1 : width)) - BigInt.one;
  return switch (operation) {
    BaseOperation.add => OperationResult(a + b),
    BaseOperation.subtract => OperationResult(a - b),
    BaseOperation.multiply => OperationResult(a * b),
    BaseOperation.divide =>
      b == BigInt.zero
          ? throw const NumberBaseException(NumberBaseErrorCode.divisionByZero)
          : OperationResult(a ~/ b, remainder: a.remainder(b)),
    BaseOperation.and => OperationResult(a & b),
    BaseOperation.or => OperationResult(a | b),
    BaseOperation.xor => OperationResult(a ^ b),
    BaseOperation.nand => OperationResult(~(a & b) & mask),
    BaseOperation.nor => OperationResult(~(a | b) & mask),
    BaseOperation.shiftLeft =>
      b > BigInt.from(256)
          ? throw const NumberBaseException(NumberBaseErrorCode.shiftTooLarge)
          : OperationResult(a << b.toInt()),
    BaseOperation.shiftRight =>
      b > BigInt.from(256)
          ? OperationResult(BigInt.zero)
          : OperationResult(a >> b.toInt()),
  };
}
