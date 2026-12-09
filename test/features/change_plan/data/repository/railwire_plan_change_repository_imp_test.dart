import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kfon_subscriber/core/network/dio_client.dart';
import 'package:kfon_subscriber/core/util/preference_util.dart';
import 'package:kfon_subscriber/features/change_plan/data/repository/railwire_plan_change_repository_imp.dart';
import 'package:kfon_subscriber/features/change_plan/domain/entity/railwire_plan_change_preview_entity.dart';
import 'package:kfon_subscriber/l10n/l10n_ext.dart';
import 'package:kfon_subscriber/service_locator.dart';

/// Answers each RailWire URL with its own response and records the requests.
class _FakeClient extends DioClient {
  _FakeClient(this.responses);

  final Map<String, Map<String, dynamic>> responses;
  final requests = <String, dynamic>{};

  @override
  Future<Map<String, dynamic>> postRailwire(
    String url, {
    dynamic data,
    bool sensitive = false,
  }) async {
    requests[url] = data;
    return responses[url] ?? {'STATUS': false, 'msg': 'unexpected $url'};
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const packageChange = 'Newsubapp_api/Subpackagechange';
  const verifyPlanChange = 'Newsubapp_api/verifyplanchange';
  const applyPlan = 'Newsubapp_api/applyplan_subscirber';

  // sub_status "0" so the tests can tell it apart from the "1" apply sends.
  const plans = <String, dynamic>{
    'STATUS': true,
    'data': {
      'status': true,
      'package_list': [
        {
          'packageid': '105052',
          'packagename': '50Mbps Unlimited',
          'renewalfee': '1599.2',
        },
      ],
      'current_data': {'packageid': '104870', 'sub_status': '0'},
    },
  };

  late RailwirePlanChangeRepositoryImp repository;

  Future<_FakeClient> client(
    Map<String, Map<String, dynamic>> responses,
  ) async {
    final fake = _FakeClient(responses);
    await sl.reset();
    sl.registerSingleton<DioClient>(fake);
    return fake;
  }

  setUp(() async {
    FlutterSecureStorage.setMockInitialValues({});
    dotenv.loadFromString(envString: 'BASE_URL=https://existing.example/api/');
    await PreferenceUtils.setRailwireUser(
      '{"username": "ka.user", "subscriberid": "1001", "stcode": "ka.railwire.co.in"}',
    );
    repository = RailwirePlanChangeRepositoryImp();
  });

  group('preview, as the old app\'s Upgrade Details', () {
    test(
      'sends the current sub_status and reads balances and validity',
      () async {
        final fake = await client({
          packageChange: plans,
          verifyPlanChange: {
            'STATUS': true,
            'data': {
              'status': true,
              'Message':
                  'Your upgraded package validity would be till :09-09-2024',
              'tot_data': {
                'STATUS': 'OK',
                'tot_details': {
                  'tot_days': 32,
                  'new_pf': 1599.2,
                  'curr_bal': '1680',
                  'adv_bal': '0',
                },
              },
              'curr_validity': '03-09-2024',
              'new_validity': '09-09-2024',
            },
          },
        });

        final result = await repository.preview('105052');

        expect(
          result.fold((l) => fail(l.message), (r) => r),
          const RailwirePlanChangePreviewEntity(
            message: 'Your upgraded package validity would be till :09-09-2024',
            currentBalance: 1680,
            advanceBalance: 0,
            currentValidity: '03-09-2024',
            newValidity: '09-09-2024',
            isExpired: true,
          ),
        );
        expect(fake.requests[verifyPlanChange], {
          'stcode': 'ka.railwire.co.in',
          'subscriberid': '1001',
          'oldpkgid': '104870',
          'packageid': '105052',
          'sub_status': '0',
        });
      },
    );

    test('balances the API does not send stay hidden', () async {
      await client({
        packageChange: plans,
        verifyPlanChange: {
          'STATUS': true,
          'data': {'status': true, 'Message': 'OK'},
        },
      });

      final preview = (await repository.preview(
        '105052',
      )).fold((l) => fail(l.message), (r) => r);

      expect(preview.currentBalance, isNull);
      expect(preview.advanceBalance, isNull);
      expect(preview.currentValidity, isEmpty);
      expect(preview.newValidity, isEmpty);
    });

    // The real UAT response for an expired subscriber (sub_status "0").
    test(
      'an expired plan gets an empty preview and is marked expired',
      () async {
        await client({
          packageChange: plans,
          verifyPlanChange: {
            'STATUS': true,
            'data': {'status': true, 'Message': '', 'advance': 0},
          },
        });

        final preview = (await repository.preview(
          '105052',
        )).fold((l) => fail(l.message), (r) => r);

        expect(preview.isExpired, isTrue);
        expect(preview.message, isEmpty);
        expect(preview.currentBalance, isNull);
        expect(preview.newValidity, isEmpty);
      },
    );

    test('an active plan is not marked expired', () async {
      final active = {
        ...plans,
        'data': {
          ...(plans['data'] as Map<String, dynamic>),
          'current_data': {'packageid': '104870', 'sub_status': '1'},
        },
      };
      await client({
        packageChange: active,
        verifyPlanChange: {
          'STATUS': true,
          'data': {'status': true, 'Message': 'OK'},
        },
      });

      final preview = (await repository.preview(
        '105052',
      )).fold((l) => fail(l.message), (r) => r);

      expect(preview.isExpired, isFalse);
    });

    test('a refused change shows the API message', () async {
      await client({
        packageChange: plans,
        verifyPlanChange: {'STATUS': false, 'msg': 'Not eligible'},
      });

      final result = await repository.preview('105052');

      expect(result.fold((l) => l.message, (_) => ''), 'Not eligible');
    });

    test('a plan that is no longer offered is not sent to RailWire', () async {
      final fake = await client({packageChange: plans});

      final result = await repository.preview('999999');

      expect(
        result.fold((l) => l.message, (_) => ''),
        appL10n.planNoLongerAvailable,
      );
      expect(fake.requests.containsKey(verifyPlanChange), isFalse);
    });
  });

  group('apply', () {
    test(
      'sends sub_status "1", as the old app, and returns the message',
      () async {
        final fake = await client({
          packageChange: plans,
          applyPlan: {
            'STATUS': true,
            'data': {
              'status': true,
              'Message': 'Package changed successfully!',
            },
          },
        });

        final result = await repository.apply('105052');

        expect(
          result.fold((l) => fail(l.message), (r) => r),
          'Package changed successfully!',
        );
        expect(fake.requests[applyPlan], {
          'stcode': 'ka.railwire.co.in',
          'subscriberid': '1001',
          'oldpkgid': '104870',
          'packageid': '105052',
          'sub_status': '1',
        });
      },
    );

    test('a refused change shows the API message', () async {
      await client({
        packageChange: plans,
        applyPlan: {'STATUS': false, 'msg': 'Insufficient balance'},
      });

      final result = await repository.apply('105052');

      expect(result.fold((l) => l.message, (_) => ''), 'Insufficient balance');
    });

    test('a plan that is no longer offered is not applied', () async {
      final fake = await client({packageChange: plans});

      final result = await repository.apply('999999');

      expect(result.isLeft(), isTrue);
      expect(fake.requests.containsKey(applyPlan), isFalse);
    });
  });
}
