import 'package:flutter_test/flutter_test.dart';
import 'package:tablas_de_verdad_2025/utils/number_base.dart';

void main() {
  test('converts between bases', () {
    final value = NumberBase.hex.parse('ff');
    expect(NumberBase.decimal.format(value), '255');
    expect(NumberBase.binary.format(value), '11111111');
    expect(NumberBase.octal.format(value), '377');
    expect(NumberBase.binary.parse('-101'), BigInt.from(-5));
    expect(NumberBase.binary.parse('1010 1010'), BigInt.from(170));
  });

  test('rejects invalid digits with a typed error', () {
    expect(
      () => NumberBase.binary.parse('102'),
      throwsA(
        isA<NumberBaseException>()
            .having((e) => e.code, 'code', NumberBaseErrorCode.invalidDigit)
            .having((e) => e.detail, 'detail', '2'),
      ),
    );
    expect(() => NumberBase.octal.parse('8'), throwsFormatException);
    expect(
      () => NumberBase.decimal.parse(''),
      throwsA(
        isA<NumberBaseException>().having(
          (e) => e.code,
          'code',
          NumberBaseErrorCode.emptyNumber,
        ),
      ),
    );
    expect(() => NumberBase.decimal.parse('-'), throwsFormatException);
  });

  test('successive divisions read bottom to top', () {
    final steps = successiveDivisions(BigInt.from(13), 2);
    expect(steps.map((s) => s.remainder).toList().reversed.join(), '1101');
    expect(successiveDivisions(BigInt.zero, 2).single.remainder, 0);
  });

  test('positional expansion', () {
    expect(positionalExpansion('1011', 2), '1·2³ + 0·2² + 1·2¹ + 1·2⁰');
    expect(positionalExpansion('1F', 16), '1·16¹ + 15·16⁰');
  });

  test('two\'s complement', () {
    expect(twosComplement(BigInt.from(-5), 8), '11111011');
    expect(twosComplement(BigInt.from(5), 8), '00000101');
    expect(twosComplement(BigInt.from(128), 8), isNull);
    expect(twosComplement(BigInt.from(-128), 8), '10000000');
  });

  test('operations', () {
    final a = BigInt.from(12);
    final b = BigInt.from(10);
    expect(operate(a, b, BaseOperation.add).value, BigInt.from(22));
    expect(operate(a, b, BaseOperation.subtract).value, BigInt.from(2));
    expect(operate(a, b, BaseOperation.multiply).value, BigInt.from(120));
    expect(operate(a, b, BaseOperation.and).value, BigInt.from(8));
    expect(operate(a, b, BaseOperation.or).value, BigInt.from(14));
    expect(operate(a, b, BaseOperation.xor).value, BigInt.from(6));
    expect(operate(a, b, BaseOperation.nand).value, BigInt.from(7));
    expect(operate(a, b, BaseOperation.nor).value, BigInt.from(1));
    expect(
      operate(a, BigInt.two, BaseOperation.shiftLeft).value,
      BigInt.from(48),
    );
    expect(
      operate(a, BigInt.two, BaseOperation.shiftRight).value,
      BigInt.from(3),
    );
    final division = operate(a, BigInt.from(5), BaseOperation.divide);
    expect(division.value, BigInt.from(2));
    expect(division.remainder, BigInt.from(2));
  });

  test('operation errors', () {
    expect(
      () => operate(BigInt.one, BigInt.zero, BaseOperation.divide),
      throwsA(
        isA<NumberBaseException>().having(
          (e) => e.code,
          'code',
          NumberBaseErrorCode.divisionByZero,
        ),
      ),
    );
    expect(
      () => operate(BigInt.from(-1), BigInt.one, BaseOperation.and),
      throwsA(
        isA<NumberBaseException>().having(
          (e) => e.code,
          'code',
          NumberBaseErrorCode.bitwiseNegative,
        ),
      ),
    );
    expect(
      () => operate(BigInt.one, BigInt.from(1000), BaseOperation.shiftLeft),
      throwsA(
        isA<NumberBaseException>().having(
          (e) => e.code,
          'code',
          NumberBaseErrorCode.shiftTooLarge,
        ),
      ),
    );
  });

  test('groups digits', () {
    expect(groupDigits('11111011', 4), '1111 1011');
    expect(groupDigits('1011011', 4), '101 1011');
    expect(groupDigits('-1234567', 3), '-1 234 567');
  });
}
