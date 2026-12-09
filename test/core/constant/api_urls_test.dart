import 'package:flutter_test/flutter_test.dart';
import 'package:kfon_subscriber/core/constant/api_urls.dart';
import 'package:kfon_subscriber/core/constant/app_brand.dart';

/// Run with `--dart-define=BRAND=railwire` (the RailWire brand).
void main() {
  tearDown(() => AppBrand.setTenant(null));

  bool usesPhp(String? code, String? name) {
    AppBrand.setTenant(code, tenantName: name);
    return ApiUrls.isRailwire;
  }

  test('Lakshadweep uses the Java APIs', () {
    expect(usesPhp('LD', 'Lakshadweep'), isFalse);
  });

  test('every other circle uses the PHP APIs', () {
    expect(usesPhp('KL', 'Kerala'), isTrue);
    expect(usesPhp('KA', 'Karnataka'), isTrue);
    expect(usesPhp('NE2', 'Nagaland(NE2)'), isTrue);
  });

  test('Andhra Pradesh, which state_list also codes LD, uses PHP', () {
    expect(usesPhp('LD', 'Andhra Pradesh'), isTrue);
  });

  test('no circle chosen yet uses PHP, which lists the circles', () {
    expect(usesPhp(null, null), isTrue);
  });

  test('follows a change of circle both ways', () {
    expect(usesPhp('LD', 'Lakshadweep'), isFalse);
    expect(usesPhp('KL', 'Kerala'), isTrue);
    expect(usesPhp('LD', 'Lakshadweep'), isFalse);
  });
}
