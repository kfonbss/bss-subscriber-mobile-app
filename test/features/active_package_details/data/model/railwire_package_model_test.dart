import 'package:flutter_test/flutter_test.dart';
import 'package:kfon_subscriber/features/active_package_details/data/model/railwire_package_model.dart';

void main() {
  test('reads the updated currentpackage response', () {
    final package = RailwirePackageModel.fromJson({
      'status': true,
      'Message': '',
      'subscriberid': '160213',
      'state': 'testuatbss.railwire.co.in',
      'packagename': '50Mbps Unlimited',
      'packageid': '100052',
      'expiry': '2026-11-04 23:59:59',
      'plan_type': 'FUP',
      'order_time': '2026-12-08 17:10:59',
      'recharge_amount': '708.00',
      'recharged_status': 'Success',
      'balance': '0.00',
    });

    expect(package.packageId, '100052');
    expect(package.packageName, '50Mbps Unlimited');
    expect(package.activeUntil, DateTime(2026, 11, 4, 23, 59, 59));
    expect(package.planType, 'FUP');
    expect(package.balance, 0);
    expect(package.lastRecharge?.amount, 708);
    expect(package.lastRecharge?.paidOn, DateTime(2026, 12, 8, 17, 10, 59));
    expect(package.lastRechargeStatus, 'Success');
  });

  test('missing new fields stay empty', () {
    final package = RailwirePackageModel.fromJson({
      'packagename': 'Old',
      'packageid': '1',
      'expiry': '2026-11-04 23:59:59',
    });

    expect(package.planType, '');
    expect(package.balance, isNull);
    expect(package.lastRecharge, isNull);
  });
}
