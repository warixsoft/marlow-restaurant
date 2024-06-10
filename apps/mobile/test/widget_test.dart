import 'package:flutter_test/flutter_test.dart';
import 'package:marlow/money.dart';

void main() {
  test('formatCents', () {
    expect(formatCents(2400), contains('24'));
  });
}
