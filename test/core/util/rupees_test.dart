import 'package:flutter_test/flutter_test.dart';
import 'package:kfon_subscriber/core/util/extensions.dart';

void main() {
  test('amounts always show ₹, two decimals and Indian grouping', () {
    expect(708.rupees, '₹708.00');
    expect(708.0.rupees, '₹708.00');
    expect(824.82.rupees, '₹824.82');
    expect(299.5.rupees, '₹299.50');
    expect(1599.rupees, '₹1,599.00');
    expect(1250000.rupees, '₹12,50,000.00');
    expect(0.rupees, '₹0.00');
  });
}
