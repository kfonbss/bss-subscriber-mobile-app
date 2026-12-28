import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kfon_subscriber/core/constant/app_brand.dart';
import 'package:kfon_subscriber/core/error/failure.dart';
import 'package:kfon_subscriber/features/autopay/domain/entity/autopay_entity.dart';
import 'package:kfon_subscriber/features/autopay/domain/repository/autopay_repository.dart';
import 'package:kfon_subscriber/features/home/domain/entity/home_entity.dart';
import 'package:kfon_subscriber/features/home/domain/repository/home_repository.dart';
import 'package:kfon_subscriber/features/home/presentation/bloc/home_bloc.dart';
import 'package:kfon_subscriber/features/pages/chat_page.dart';
import 'package:kfon_subscriber/features/pages/main_page.dart';
import 'package:kfon_subscriber/features/profile/domain/entity/profile_entity.dart';
import 'package:kfon_subscriber/features/profile/domain/repository/profile_repository.dart';
import 'package:kfon_subscriber/features/profile/presentation/profile/bloc/profile_bloc.dart';
import 'package:kfon_subscriber/l10n/bss_sub_localizations.dart';
import 'package:kfon_subscriber/service_locator.dart';

// The tabs behind the sheet stay loading; only navigation is tested here.
class _PendingHomeRepository extends Fake implements HomeRepository {
  @override
  Future<Either<Failure, HomeEntity>> getHomePageData() =>
      Completer<Either<Failure, HomeEntity>>().future;
}

class _PendingProfileRepository extends Fake implements ProfileRepository {
  @override
  Future<Either<Failure, ProfileEntity>> getProfile() =>
      Completer<Either<Failure, ProfileEntity>>().future;
}

class _PendingAutopayRepository extends Fake implements AutopayRepository {
  @override
  Future<Either<Failure, AutopayStatus>> getStatus() =>
      Completer<Either<Failure, AutopayStatus>>().future;
}

/// Not pumpAndSettle: the loading shimmer never settles.
Future<void> _settle(WidgetTester tester) async {
  await tester.pump();
  await tester.pump(const Duration(seconds: 1));
  await tester.pump(const Duration(seconds: 1));
}

void main() {
  setUp(() {
    // Chat is only offered on the Java APIs, e.g. the Lakshadweep circle.
    AppBrand.setTenant('LD', tenantName: 'Lakshadweep');
    sl.registerSingleton<AutopayRepository>(_PendingAutopayRepository());
  });

  tearDown(() async {
    AppBrand.setTenant(null);
    await sl.reset();
  });

  Future<void> openNeedHelp(WidgetTester tester) async {
    tester.view.physicalSize = const Size(500, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (_) => HomeBloc(repository: _PendingHomeRepository()),
          ),
          BlocProvider(
            create: (_) => ProfileBloc(repository: _PendingProfileRepository()),
          ),
        ],
        child: const MaterialApp(
          localizationsDelegates: BssSubLocalizations.localizationsDelegates,
          supportedLocales: BssSubLocalizations.supportedLocales,
          home: MainPage(),
        ),
      ),
    );
    await _settle(tester);
    await tester.tap(find.byType(FloatingActionButton));
    await _settle(tester);
    expect(find.text('Need Help?'), findsOneWidget);
  }

  // RW_MOB_SUB_092. The default brand is RailWire.
  testWidgets('Talk to our Agent dials the toll-free number', (tester) async {
    const channel = MethodChannel('plugins.flutter.io/url_launcher');
    final launched = <String>[];
    final messenger = tester.binding.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(channel, (call) async {
      if (call.method == 'launch') {
        launched.add((call.arguments as Map)['url'] as String);
      }
      return true;
    });
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));

    await openNeedHelp(tester);
    await tester.tap(find.text('Talk to our Agent'));
    await _settle(tester);

    expect(launched, ['tel:18001039139']);
    expect(find.text('Need Help?'), findsNothing);
  });

  // RW_MOB_SUB_090
  for (final option in ['Chat with Us', 'Chat with AI']) {
    testWidgets('system back from $option returns to Need Help?', (
      tester,
    ) async {
      await openNeedHelp(tester);
      await tester.tap(find.text(option));
      await _settle(tester);
      expect(find.byType(ChatPage), findsOneWidget);

      await tester.binding.handlePopRoute();
      await _settle(tester);

      expect(find.byType(ChatPage), findsNothing);
      expect(find.text('Need Help?'), findsOneWidget);
    });

    testWidgets('app bar back from $option returns to Need Help?', (
      tester,
    ) async {
      await openNeedHelp(tester);
      await tester.tap(find.text(option));
      await _settle(tester);

      await tester.tap(find.byIcon(Icons.arrow_back).last);
      await _settle(tester);

      expect(find.byType(ChatPage), findsNothing);
      expect(find.text('Need Help?'), findsOneWidget);
    });
  }
}
