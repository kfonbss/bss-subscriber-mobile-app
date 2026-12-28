import 'dart:io';

import 'package:dartz/dartz.dart' show Either, Left;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kfon_subscriber/core/error/failure.dart';
import 'package:kfon_subscriber/features/autopay/domain/entity/autopay_entity.dart';
import 'package:kfon_subscriber/features/autopay/domain/repository/autopay_repository.dart';
import 'package:kfon_subscriber/features/autopay/presentation/bloc/autopay_bloc.dart';
import 'package:kfon_subscriber/features/autopay/presentation/widgets/autopay_remove_bottom_sheet.dart';
import 'package:kfon_subscriber/features/profile/domain/entity/account_information_entity.dart';
import 'package:kfon_subscriber/features/profile/domain/repository/profile_repository.dart';
import 'package:kfon_subscriber/features/profile/presentation/account_information/pages/account_information_page.dart';
import 'package:kfon_subscriber/features/ticket/domain/entity/priority_entity.dart';
import 'package:kfon_subscriber/features/ticket/domain/entity/subject_entity.dart';
import 'package:kfon_subscriber/features/ticket/domain/entity/ticket_category_entity.dart';
import 'package:kfon_subscriber/features/ticket/domain/repository/ticket_repository.dart';
import 'package:kfon_subscriber/features/ticket/presentation/bloc/ticket_bloc.dart';
import 'package:kfon_subscriber/features/ticket/presentation/bloc/ticket_event.dart';
import 'package:kfon_subscriber/features/ticket/presentation/widgets/category_picker_sheet.dart';
import 'package:kfon_subscriber/features/ticket/presentation/widgets/priority_picker_sheet.dart';
import 'package:kfon_subscriber/features/ticket/presentation/widgets/subject_picker_sheet.dart';
import 'package:kfon_subscriber/features/ticket/presentation/widgets/ticket_note_bottom_sheet.dart';
import 'package:kfon_subscriber/features/ticket/presentation/widgets/ticket_success_bottom_sheet.dart';
import 'package:kfon_subscriber/l10n/bss_sub_localizations.dart';
import 'package:kfon_subscriber/service_locator.dart';
import 'package:kfon_subscriber/shared/widgets/primary_button.dart';

const _failure = ServerFailure('Something went wrong');

/// Every list fails, so the sheets show their Retry button.
class _FailingTicketRepository extends Fake implements TicketRepository {
  @override
  Future<Either<Failure, List<TicketCategoryEntity>>> getCategories() async =>
      const Left(_failure);

  @override
  Future<Either<Failure, List<PriorityEntity>>> getPriorities() async =>
      const Left(_failure);

  @override
  Future<Either<Failure, List<SubjectEntity>>> getSubjects({
    required String categoryId,
  }) async => const Left(_failure);
}

class _FailingProfileRepository extends Fake implements ProfileRepository {
  @override
  Future<Either<Failure, AccountInformationEntity>>
  getAccountInformation() async => const Left(_failure);
}

class _FakeAutopayRepository extends Fake implements AutopayRepository {}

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

/// PrimaryButton hugs its label unless told otherwise, so buttons that should
/// span their sheet or page have to ask for the full width.
void main() {
  setUpAll(_loadFont);
  tearDown(() => sl.reset());

  Future<void> expectFullWidth(
    WidgetTester tester,
    Widget child,
    String label,
  ) async {
    tester.view.physicalSize = const Size(400, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: BssSubLocalizations.localizationsDelegates,
        supportedLocales: BssSubLocalizations.supportedLocales,
        home: Scaffold(body: child),
      ),
    );
    await tester.pumpAndSettle();

    final button = find.widgetWithText(PrimaryButton, label);
    expect(button, findsOneWidget);
    final box = tester.renderObject<RenderBox>(button);
    expect(box.size.width, box.constraints.maxWidth);
    // At most 40 of side padding on each side.
    expect(box.size.width, greaterThanOrEqualTo(320));
  }

  TicketBloc ticketBloc() {
    final bloc = TicketBloc(ticketRepository: _FailingTicketRepository());
    addTearDown(bloc.close);
    return bloc;
  }

  testWidgets('Return to Homepage on the ticket success sheet', (tester) async {
    await expectFullWidth(
      tester,
      TicketSuccessBottomSheet(ticketId: 'T1', onReturnHome: () {}),
      'Return to Homepage',
    );
  });

  testWidgets('Save Note on the ticket note sheet', (tester) async {
    await expectFullWidth(
      tester,
      TicketNoteBottomSheet(onSave: (_, __, ___) {}, ticketBloc: ticketBloc()),
      'Save Note',
    );
  });

  testWidgets('Yes, remove on the autopay sheet', (tester) async {
    await expectFullWidth(
      tester,
      BlocProvider(
        create: (_) => AutopayBloc(repository: _FakeAutopayRepository()),
        child: const AutopayRemoveBottomSheet(
          details: AutopayMandateDetailsEntity(
            planName: 'Plan',
            speed: '5',
            baseRate: 100,
            totalDebit: 118,
            nextDebitDate: null,
            upiId: 'a@upi',
            umn: 'U1',
            maxDebitCap: 500,
          ),
        ),
      ),
      'Yes, remove',
    );
  });

  testWidgets('Retry on the category sheet', (tester) async {
    await expectFullWidth(
      tester,
      CategoryPickerSheet(onCategorySelected: (_) {}, ticketBloc: ticketBloc()),
      'Retry',
    );
  });

  testWidgets('Retry on the subject sheet', (tester) async {
    await expectFullWidth(
      tester,
      SubjectPickerSheet(
        onSubjectSelected: (_) {},
        ticketBloc: ticketBloc()..add(const LoadSubjects(categoryId: 'c1')),
      ),
      'Retry',
    );
  });

  testWidgets('Retry on the priority sheet', (tester) async {
    await expectFullWidth(
      tester,
      PriorityPickerSheet(onPrioritySelected: (_) {}, ticketBloc: ticketBloc()),
      'Retry',
    );
  });

  testWidgets('Retry on Account Information', (tester) async {
    sl.registerSingleton<ProfileRepository>(_FailingProfileRepository());
    await expectFullWidth(tester, const AccountInformationPage(), 'Retry');
  });
}
