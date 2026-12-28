import 'dart:io';

import 'package:dartz/dartz.dart' show Either, Right;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kfon_subscriber/core/constant/app_brand.dart';
import 'package:kfon_subscriber/core/error/failure.dart';
import 'package:kfon_subscriber/features/change_plan/data/source/gateway_service_charges.dart';
import 'package:kfon_subscriber/features/change_plan/domain/entity/discount_details_entity.dart';
import 'package:kfon_subscriber/features/change_plan/domain/entity/package_new_entity.dart';
import 'package:kfon_subscriber/features/change_plan/domain/entity/payment_gateway_entity.dart';
import 'package:kfon_subscriber/features/change_plan/domain/entity/seasonal_discount_entity.dart';
import 'package:kfon_subscriber/features/change_plan/domain/params/subscriber_discount_request_params.dart';
import 'package:kfon_subscriber/features/change_plan/domain/repository/change_plan_repository.dart';
import 'package:kfon_subscriber/features/change_plan/presentation/pages/components/gateway_charges_sheet.dart';
import 'package:kfon_subscriber/features/change_plan/presentation/pages/recharge_page.dart';
import 'package:kfon_subscriber/l10n/bss_sub_localizations.dart';
import 'package:kfon_subscriber/service_locator.dart';

PaymentGatewayEntity _gateway(String name) => PaymentGatewayEntity(
  id: name,
  masterId: 0,
  code: name.toUpperCase(),
  name: name,
  icon: '',
  isActive: true,
);

class _FakeChangePlanRepository extends Fake implements ChangePlanRepository {
  @override
  Future<Either<Failure, SeasonalDiscountEntity>> getSeasonalDiscount(
    String packageId,
  ) async => const Right(SeasonalDiscountEntity());

  @override
  Future<Either<Failure, List<PaymentGatewayEntity>>>
  getPaymentGateways() async => Right([_gateway('Paytm'), _gateway('Atom')]);

  @override
  Future<Either<Failure, List<DiscountDetailsEntity>>> getSubscriberDiscounts(
    List<SubscriberDiscountRequestParams> params,
  ) async => const Right([
    DiscountDetailsEntity(
      packageFee: 1000,
      totalDiscount: 0,
      discountedFee: 1000,
      discountRate: 0,
      gstAmount: 180,
      baseAmount: 1000,
      finalAmount: 1180,
      appliedRules: [],
      // Covers the whole amount.
      walletBalance: 5000,
      walletEligible: true,
    ),
  ]);
}

const _package = PackageInfoEntity(
  id: 'p1',
  packageName: 'Home 100',
  freeValidity: 0,
  initialFreeValidity: 0,
  renewalFee: 1180,
  allocatedVolume: 0,
  fallbackSpeed: '',
  subPackageCount: 0,
  renewPeriod: 30,
  speedInKbps: 100000,
  packageType: PackageTypeEntity(
    id: '1',
    name: '',
    code: '',
    nameInLocal: '',
    isActive: true,
  ),
  createCorrespondingTermPlan: false,
  speedProfile: '',
  status: '',
  fbSpeedInKbps: 0,
  editable: false,
  amount: 1180,
  originalAmount: 1180,
  discountAmount: 0,
  savedAmount: 0,
  speed: '100 Mbps',
  validity: 30,
  volumeType: '',
  volumeValue: '',
  planTypeName: '',
);

const _link = 'View Service Charges & Taxes';

/// The test font's letters are full squares, which overflow any real layout.
/// The Google fonts can't be fetched in tests, so GeneralSans stands in.
Future<void> _loadFonts() async {
  GoogleFonts.config.allowRuntimeFetching = false;
  Future<ByteData> font(String weight) async => ByteData.sublistView(
    await File('assets/fonts/GeneralSans-$weight.otf').readAsBytes(),
  );
  for (final family in ['GeneralSans', 'PlusJakartaSans_800', 'Inter_600']) {
    final loader = FontLoader(family);
    for (final weight in ['Regular', 'Medium', 'Semibold', 'Bold']) {
      loader.addFont(font(weight));
    }
    await loader.load();
  }
}

void main() {
  setUpAll(_loadFonts);

  setUp(() {
    FlutterSecureStorage.setMockInitialValues({'userId': '1'});
    AppBrand.setTenant('LD', tenantName: 'Lakshadweep');
    sl.registerSingleton<ChangePlanRepository>(_FakeChangePlanRepository());
  });

  tearDown(() async {
    AppBrand.setTenant(null);
    await sl.reset();
  });

  Future<void> openPage(WidgetTester tester) async {
    tester.view.physicalSize = const Size(400, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      const MaterialApp(
        localizationsDelegates: BssSubLocalizations.localizationsDelegates,
        supportedLocales: BssSubLocalizations.supportedLocales,
        home: RechargePage(package: _package, isChangePlan: true),
      ),
    );
    await tester.pumpAndSettle();
  }

  Future<void> select(WidgetTester tester, String gateway) async {
    await tester.ensureVisible(find.text(gateway));
    await tester.tap(find.text(gateway));
    await tester.pumpAndSettle();
  }

  testWidgets('shows the charges of whichever gateway is selected', (
    tester,
  ) async {
    await openPage(tester);
    expect(find.text(_link), findsNothing);

    for (final name in ['Paytm', 'Atom']) {
      await select(tester, name);
      await tester.tap(find.text(_link));
      await tester.pumpAndSettle();

      final sheet = find.byType(BottomSheet);
      expect(
        find.descendant(of: sheet, matching: find.text(name)),
        findsOneWidget,
      );
      for (final row in GatewayServiceCharges.of(code: name, name: '')!) {
        expect(find.text(row.paymentMode), findsOneWidget);
        expect(find.text(row.charge.isEmpty ? '-' : row.charge), findsWidgets);
      }
      // Only RailWire's helpline is known.
      expect(
        find.text('Helpline: 1800 103 9139'),
        AppBrand.isKfon ? findsNothing : findsOneWidget,
      );

      await tester.tap(find.text('Close Details'));
      await tester.pumpAndSettle();
      expect(sheet, findsNothing);
    }
  });

  testWidgets('sections follow the design order', (tester) async {
    await openPage(tester);
    await select(tester, 'Paytm');

    double top(String text) => tester.getTopLeft(find.text(text)).dy;
    final tops = [
      for (final text in [
        'Referral Code',
        'Select Payment Gateway',
        'Package Details',
        'Special Discount',
        _link,
        'Total Payable',
        'Terms & Conditions',
      ])
        top(text),
    ];
    expect(tops, [...tops]..sort());
    // Right-aligned with the amounts.
    expect(
      tester.getTopRight(find.text(_link)).dx,
      moreOrLessEquals(
        tester.getTopRight(find.textContaining('1,000.00')).dx,
        epsilon: 1,
      ),
    );
  });

  testWidgets('hidden once the wallet pays the full amount', (tester) async {
    await openPage(tester);
    await select(tester, 'Paytm');
    expect(find.text(_link), findsOneWidget);

    await tester.tap(find.text('My Wallet'));
    await tester.pumpAndSettle();
    expect(find.text(_link), findsNothing);
  });

  testWidgets('not shown on the RailWire PHP APIs', (tester) async {
    AppBrand.setTenant('KA', tenantName: 'Karnataka');
    await openPage(tester);
    await select(tester, 'Paytm');
    expect(find.text(_link), findsNothing);
  }, skip: AppBrand.isKfon);

  testWidgets('the sheet fits a small phone in every language', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    for (final locale in BssSubLocalizations.supportedLocales) {
      await tester.pumpWidget(
        MaterialApp(
          key: ValueKey(locale),
          locale: locale,
          localizationsDelegates: BssSubLocalizations.localizationsDelegates,
          supportedLocales: BssSubLocalizations.supportedLocales,
          home: Builder(
            builder:
                (context) => TextButton(
                  onPressed:
                      () => showGatewayChargesSheet(
                        context,
                        gatewayName: 'Paytm',
                        charges:
                            GatewayServiceCharges.of(code: 'PAYTM', name: '')!,
                      ),
                  child: const Text('open'),
                ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();

      // Stays on screen while the rows scroll.
      final close = find.text(lookupBssSubLocalizations(locale).closeDetails);
      expect(close.hitTestable(), findsOneWidget);
      await tester.tap(close);
      await tester.pumpAndSettle();
      expect(close, findsNothing);
    }
  });

  test('finds charges by code or name, and none for unknown gateways', () {
    expect(GatewayServiceCharges.of(code: '', name: 'hdfc'), isNotNull);
    expect(GatewayServiceCharges.of(code: 'BILLDESK', name: ''), isNotNull);
    expect(GatewayServiceCharges.of(code: 'X', name: 'CCAvenue'), isNull);
  });
}
