import 'package:flutter_application_1/cart.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Cart', () {
    test('add one item increases count', () {
      final cart = Cart();
      cart.add('apple');
      expect(cart.count, 1);
    });

    test('add same id accumulates quantity', () {
      final cart = Cart();
      cart.add('apple', 2);
      cart.add('apple', 3);
      expect(cart.count, 5);
    });

    test('remove existing id decreases count', () {
      final cart = Cart();
      cart.add('apple', 2);
      cart.add('pear', 3);
      cart.remove('apple');
      expect(cart.count, 3);
    });

    test('add with non-positive qty throws ArgumentError', () {
      final cart = Cart();
      expect(() => cart.add('apple', 0), throwsArgumentError);
      expect(() => cart.add('apple', -5), throwsArgumentError);
    });
  });
}