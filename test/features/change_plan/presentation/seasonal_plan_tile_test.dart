import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kfon_subscriber/core/constant/api_urls.dart';
import 'package:kfon_subscriber/core/constant/app_brand.dart';
import 'package:kfon_subscriber/features/change_plan/domain/entity/package_entity.dart';
import 'package:kfon_subscriber/features/change_plan/presentation/pages/components/seasonal_plan_tile.dart';
import 'package:kfon_subscriber/l10n/bss_sub_localizations.dart';

/// RW_MOB_SUB_084: RailWire (KA) sends only a plan's name and fee.
void main() {
  Future<void> pumpTile(
    WidgetTester tester, {
    String data = '',
    String speed = '',
    int validity = 0,
  }) => tester.pumpWidget(
    MaterialApp(
      localizationsDelegates: BssSubLocalizations.localizationsDelegates,
      supportedLocales: BssSubLocalizations.supportedLocales,
      home: Scaffold(
        body: SeasonalPlanTile(
          package: PackageEntity(
            packageId: '105052',
            packageName: '50Mbps Unlimited',
            price: 1599.2,
            speed: speed,
            data: data,
            validity: validity,
            planType: '',
          ),
          isSelected: false,
          onTap: () {},
        ),
      ),
    ),
  );

  testWidgets('KA: details the API does not send are hidden', (tester) async {
    AppBrand.setTenant('KA', tenantName: 'Karnataka');
    await pumpTile(tester);

    expect(find.textContaining('50Mbps'), findsOneWidget);
    expect(find.text('Validity'), findsNothing);
    expect(find.text('0 Days'), findsNothing);
  }, skip: !ApiUrls.isRailwire);

  testWidgets('KA: details the API sends are shown', (tester) async {
    AppBrand.setTenant('KA', tenantName: 'Karnataka');
    await pumpTile(tester, validity: 30);

    expect(find.text('30 Days'), findsOneWidget);
    expect(find.text('Speed'), findsNothing);
  }, skip: !ApiUrls.isRailwire);

  testWidgets('LD and KFON still show every detail', (tester) async {
    AppBrand.setTenant('LD', tenantName: 'Lakshadweep');
    await pumpTile(tester, data: '100 GB', speed: '50 Mbps', validity: 30);

    expect(find.text('100 GB'), findsOneWidget);
    expect(find.text('50 Mbps'), findsOneWidget);
    expect(find.text('30 Days'), findsOneWidget);
  });
}
