import 'package:dartz/dartz.dart' show Either, Right;
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kfon_subscriber/core/constant/api_urls.dart';
import 'package:kfon_subscriber/core/constant/app_brand.dart';
import 'package:kfon_subscriber/core/error/failure.dart';
import 'package:kfon_subscriber/features/ticket/domain/entity/ticket_entity.dart';
import 'package:kfon_subscriber/features/ticket/domain/entity/tickets_list_response_entity.dart';
import 'package:kfon_subscriber/features/ticket/domain/params/get_tickets_list_params.dart';
import 'package:kfon_subscriber/features/ticket/domain/repository/ticket_repository.dart';
import 'package:kfon_subscriber/features/ticket/presentation/pages/tickets_page.dart';
import 'package:kfon_subscriber/l10n/bss_sub_localizations.dart';
import 'package:kfon_subscriber/service_locator.dart';

/// Always answers with one closed ticket.
class _FakeTicketRepository extends Fake implements TicketRepository {
  @override
  Future<Either<Failure, TicketsListResponseEntity>> getTickets(
    GetTicketsListParams params,
  ) async => const Right(
    TicketsListResponseEntity(
      pageInfo: PageInfoEntity(
        totalPages: 1,
        totalElements: 1,
        pageNumber: 0,
        pageSize: 10,
        isFirst: true,
        isLast: true,
        isEmpty: false,
      ),
      tickets: [
        TicketEntity(
          uuid: 'u1',
          ticketId: 1000000025,
          status: 'CLOSED',
          priority: 'HIGH',
        ),
      ],
    ),
  );
}

/// RW_MOB_SUB_095: RailWire (KA) has no appeal API.
void main() {
  setUp(() {
    FlutterSecureStorage.setMockInitialValues({'userId': '1'});
    sl.registerSingleton<TicketRepository>(_FakeTicketRepository());
  });

  tearDown(() async {
    AppBrand.setTenant(null);
    await sl.reset();
  });

  Future<void> openPage(WidgetTester tester) async {
    // Wide, as the test font's letters are full squares.
    tester.view.physicalSize = const Size(900, 1600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      const MaterialApp(
        localizationsDelegates: BssSubLocalizations.localizationsDelegates,
        supportedLocales: BssSubLocalizations.supportedLocales,
        home: TicketsPage(),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.textContaining('1000000025'), findsOneWidget);
  }

  testWidgets('KA: a closed ticket has no Appeal button', (tester) async {
    AppBrand.setTenant('KA', tenantName: 'Karnataka');
    await openPage(tester);

    expect(find.text('Appeal'), findsNothing);
  }, skip: !ApiUrls.isRailwire);

  testWidgets('LD: a closed ticket still has the Appeal button', (
    tester,
  ) async {
    AppBrand.setTenant('LD', tenantName: 'Lakshadweep');
    await openPage(tester);

    expect(find.text('Appeal'), findsOneWidget);
  });
}
