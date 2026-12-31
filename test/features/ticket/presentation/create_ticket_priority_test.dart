import 'dart:io';

import 'package:dartz/dartz.dart' show Either, Right;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kfon_subscriber/core/constant/app_brand.dart';
import 'package:kfon_subscriber/core/error/failure.dart';
import 'package:kfon_subscriber/features/ticket/data/model/priority_model.dart';
import 'package:kfon_subscriber/features/ticket/data/model/submit_ticket_req.dart';
import 'package:kfon_subscriber/features/ticket/domain/entity/customer_type_entity.dart';
import 'package:kfon_subscriber/features/ticket/domain/entity/priority_entity.dart';
import 'package:kfon_subscriber/features/ticket/domain/entity/subject_entity.dart';
import 'package:kfon_subscriber/features/ticket/domain/entity/submit_ticket_respo_entity.dart';
import 'package:kfon_subscriber/features/ticket/domain/entity/ticket_category_entity.dart';
import 'package:kfon_subscriber/features/ticket/domain/repository/ticket_repository.dart';
import 'package:kfon_subscriber/features/ticket/presentation/pages/create_ticket_page.dart';
import 'package:kfon_subscriber/l10n/bss_sub_localizations.dart';
import 'package:kfon_subscriber/service_locator.dart';

class _FakeTicketRepository extends Fake implements TicketRepository {
  final submitted = <SubmitTicketReq>[];

  @override
  Future<Either<Failure, List<TicketCategoryEntity>>> getCategories() async =>
      const Right([
        TicketCategoryEntity(
          id: 'c1',
          code: 'COMPLAINT',
          name: 'Complaint',
          nameInLocal: '',
          isActive: true,
        ),
      ]);

  @override
  Future<Either<Failure, List<CustomerTypeEntity>>> getCustomerTypes() async =>
      const Right([
        CustomerTypeEntity(
          id: 't1',
          code: 'SUBSCRIBERS',
          name: 'Subscribers',
          isActive: true,
        ),
      ]);

  @override
  Future<Either<Failure, List<SubjectEntity>>> getSubjects({
    required String categoryId,
  }) async => const Right([
    SubjectEntity(
      id: 's1',
      code: 'NO_NET',
      name: 'No internet',
      escalationTime: '4 hours',
      isActive: true,
    ),
  ]);

  // As the mobile/priorities API answers.
  @override
  Future<Either<Failure, List<PriorityEntity>>> getPriorities() async => Right([
    for (final name in ['Instant', 'High', 'Medium', 'Low'])
      PriorityModel.fromJson({
        'id': null,
        'code': name.toUpperCase(),
        'name': name,
        'isActive': true,
      }).toEntity(),
  ]);

  @override
  Future<Either<Failure, SubmitTicketRespoEntity>> submitTicket(
    SubmitTicketReq params,
  ) async {
    submitted.add(params);
    return const Right(
      SubmitTicketRespoEntity(ticketId: '1', ticketUuid: 'u1', status: 'OPEN'),
    );
  }
}

/// The test font's letters are full squares, which overflow real layouts.
Future<void> _loadFont() async {
  final loader = FontLoader('GeneralSans');
  for (final weight in ['Regular', 'Medium', 'Semibold']) {
    loader.addFont(() async {
      final bytes =
          await File('assets/fonts/GeneralSans-$weight.otf').readAsBytes();
      return ByteData.sublistView(bytes);
    }());
  }
  await loader.load();
}

void main() {
  late _FakeTicketRepository repository;

  setUpAll(_loadFont);

  setUp(() {
    FlutterSecureStorage.setMockInitialValues({'userId': '1'});
    AppBrand.setTenant('LD', tenantName: 'Lakshadweep');
    repository = _FakeTicketRepository();
    sl.registerSingleton<TicketRepository>(repository);
  });

  tearDown(() async {
    AppBrand.setTenant(null);
    await sl.reset();
  });

  Future<void> openPage(WidgetTester tester) async {
    tester.view.physicalSize = const Size(400, 1100);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      const MaterialApp(
        localizationsDelegates: BssSubLocalizations.localizationsDelegates,
        supportedLocales: BssSubLocalizations.supportedLocales,
        home: CreateTicketPage(),
      ),
    );
    await tester.pumpAndSettle();
  }

  Future<void> tap(WidgetTester tester, Finder finder) async {
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  Future<void> pickSubject(WidgetTester tester) async {
    await tap(tester, find.widgetWithText(TextFormField, 'Select subject'));
    await tap(tester, find.text('No internet'));
  }

  testWidgets(
    'the chosen priority is sent with the ticket',
    (tester) async {
      await openPage(tester);
      await pickSubject(tester);

      await tap(tester, find.widgetWithText(TextFormField, 'Select Priority'));
      for (final name in ['Instant', 'High', 'Medium', 'Low']) {
        expect(find.text(name), findsOneWidget);
      }
      await tap(tester, find.text('High'));
      expect(find.text('High'), findsOneWidget);

      await tap(tester, find.text('Submit'));
      expect(repository.submitted.single.toJson()['priority'], 'HIGH');
    },
    skip: !CreateTicketPage.showPriority,
  );

  testWidgets(
    'no priority is asked for or sent while hidden',
    (tester) async {
      await openPage(tester);
      expect(find.textContaining('Priority'), findsNothing);

      await pickSubject(tester);
      await tap(tester, find.text('Submit'));
      expect(repository.submitted.single.toJson()['priority'], isNull);
    },
    skip: CreateTicketPage.showPriority,
  );

  testWidgets('attachments are optional', (tester) async {
    await openPage(tester);
    expect(find.text('Attachments'), findsOneWidget);
    expect(find.text('Attachments*'), findsNothing);

    await pickSubject(tester);
    if (CreateTicketPage.showPriority) {
      await tap(tester, find.widgetWithText(TextFormField, 'Select Priority'));
      await tap(tester, find.text('High'));
    }
    await tap(tester, find.text('Submit'));
    expect(repository.submitted.single.files, isNull);
  });

  testWidgets('a ticket needs a priority', (tester) async {
    await openPage(tester);
    await pickSubject(tester);
    await tap(tester, find.text('Submit'));

    expect(repository.submitted, isEmpty);
    expect(find.textContaining('Priority'), findsNWidgets(3));
  }, skip: !CreateTicketPage.showPriority);

  testWidgets('no priority on the RailWire PHP APIs', (tester) async {
    AppBrand.setTenant('KA', tenantName: 'Karnataka');
    await openPage(tester);
    expect(find.textContaining('Priority'), findsNothing);

    await pickSubject(tester);
    await tap(tester, find.text('Submit'));
    expect(repository.submitted, hasLength(1));
  }, skip: AppBrand.isKfon);
}
