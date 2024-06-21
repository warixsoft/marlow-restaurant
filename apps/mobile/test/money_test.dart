import 'package:flutter_test/flutter_test.dart';
import 'package:marlow/money.dart';

void main() {
  test('parse', () {
    expect(parseDollarsToCents('16'), 1600);
  });
}
