import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kfon_subscriber/core/constant/api_urls.dart';
import 'package:kfon_subscriber/core/error/failure.dart';
import 'package:kfon_subscriber/core/network/dio_client.dart';
import 'package:kfon_subscriber/core/util/preference_util.dart';
import 'package:kfon_subscriber/features/change_plan/data/source/railwire_online_amount_source.dart';
import 'package:kfon_subscriber/service_locator.dart';

/// Answers onlineamount with [response] and counts the calls.
class _CountingClient extends DioClient {
  Map<String, dynamic> response = {
    'STATUS': true,
    'data': {'status': true, 'razorpay_enabled': '1', 'razorpayamnt': '824.82'},
  };
  int calls = 0;

  @override
  Future<Map<String, dynamic>> postRailwire(
    String url, {
    dynamic data,
    bool sensitive = false,
  }) async {
    calls++;
    return response;
  }
}

/// Answers onlineamount from [online] (one per call, the last repeating) and
/// records each atom_trans_check body.
class _PendingClient extends DioClient {
  _PendingClient(this.online);

  final List<Map<String, dynamic>> online;
  final List<dynamic> transChecks = [];
  bool transCheckThrows = false;
  int _onlineCalls = 0;

  @override
  Future<Map<String, dynamic>> postRailwire(
    String url, {
    dynamic data,
    bool sensitive = false,
  }) async {
    if (url == ApiUrls.railwireAtomTransCheckURL) {
      transChecks.add(data);
      if (transCheckThrows) throw Exception('down');
      return {
        'STATUS': false,
        'data': {'Message': 'Transaction Successful'},
      };
    }
    final i = _onlineCalls < online.length ? _onlineCalls : online.length - 1;
    _onlineCalls++;
    // A whole response (e.g. a refusal) is answered as it is.
    if (online[i].containsKey('STATUS')) return online[i];
    return {'STATUS': true, 'data': online[i]};
  }
}

/// RailWire's answer for a subscriber who already recharged, as sent.
const _refused = {
  'STATUS': false,
  'msg': 'Recharge option will be available on  23-Dec-2026!',
};

/// Fails every call as a network error would.
class _OfflineClient extends DioClient {
  @override
  Future<Map<String, dynamic>> postRailwire(
    String url, {
    dynamic data,
    bool sensitive = false,
  }) async =>
      throw DioException(
        requestOptions: RequestOptions(path: url),
        type: DioExceptionType.connectionError,
      );
}

Map<String, dynamic> _online({String onpending = '', String txn = ''}) => {
  'status': true,
  'atom_enabled': '1',
  'atomamnt': '590',
  'onpending': onpending,
  'transcationid': txn,
};

Future<void> _login(String username) => PreferenceUtils.setRailwireUser(
  '{"username": "$username", "subscriberid": "1001", '
  '"stcode": "ka.railwire.co.in"}',
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late _CountingClient client;
  late DateTime now;
  late RailwireOnlineAmountSource source;

  setUp(() async {
    FlutterSecureStorage.setMockInitialValues({});
    dotenv.loadFromString(envString: 'BASE_URL=https://existing.example/api/');
    await _login('ka.user');
    client = _CountingClient();
    await sl.reset();
    sl.registerSingleton<DioClient>(client);
    now = DateTime(2026, 11, 19, 10);
    source = RailwireOnlineAmountSource(now: () => now);
  });

  test('calls made together share one request', () async {
    final results = await Future.wait([source.shared(), source.shared()]);

    expect(client.calls, 1);
    expect(results.map((r) => r.amount), [824.82, 824.82]);
  });

  test('the result is reused until it is 30 seconds old', () async {
    await source.shared();
    now = now.add(const Duration(seconds: 29));
    await source.shared();
    expect(client.calls, 1);

    now = now.add(const Duration(seconds: 1));
    await source.shared();
    expect(client.calls, 2);
  });

  test('fetch is always fresh and its result is reused', () async {
    await source.fetch();
    await source.fetch();
    await source.shared();

    expect(client.calls, 2);
  });

  test('clear makes the next call fresh', () async {
    await source.shared();
    source.clear();
    await source.shared();

    expect(client.calls, 2);
  });

  test('a failed call is not reused', () async {
    client.response = {'STATUS': false, 'msg': 'down'};

    final failed = await source.shared();
    await source.shared();

    expect(failed.amount, 0);
    expect(client.calls, 2);
  });

  test('another subscriber never gets this one\'s amount', () async {
    await source.shared();
    await _login('ka.other');
    await source.shared();

    expect(client.calls, 2);
  });

  group('checkPendingPayment', () {
    Future<(RailwirePendingCheck, _PendingClient)> check(
      List<Map<String, dynamic>> online, {
      bool transCheckThrows = false,
    }) async {
      final client = _PendingClient(online)
        ..transCheckThrows = transCheckThrows;
      await sl.reset();
      sl.registerSingleton<DioClient>(client);
      return (await source.checkPendingPayment(), client);
    }

    test('checks the pending order, then reports it cleared', () async {
      final (result, client) = await check([
        _online(onpending: 'Pending', txn: 'RW123'),
        _online(),
      ]);

      expect(result, RailwirePendingCheck.cleared);
      expect(client.transChecks, [
        {
          'stcode': 'ka.railwire.co.in',
          'username': 'ka.user',
          'ordernumber': 'RW123',
        },
      ]);
      expect((await source.shared()).isPaymentPending, isFalse);
    });

    test('reports a payment that is still pending', () async {
      final (result, client) = await check([
        _online(onpending: 'pending', txn: 'RW123'),
      ]);

      expect(result, RailwirePendingCheck.stillPending);
      expect(client.transChecks, hasLength(1));
    });

    test('nothing pending needs no check', () async {
      final (result, client) = await check([_online()]);

      expect(result, RailwirePendingCheck.cleared);
      expect(client.transChecks, isEmpty);
    });

    test('a pending payment without an order number is not checked', () async {
      final (result, client) = await check([_online(onpending: 'pending')]);

      expect(result, RailwirePendingCheck.noOrderNumber);
      expect(client.transChecks, isEmpty);
    });

    test('a failed status check is reported as failed', () async {
      final (result, _) = await check([
        _online(onpending: 'pending', txn: 'RW123'),
      ], transCheckThrows: true);

      expect(result, RailwirePendingCheck.failed);
    });
  });

  group('refusal', () {
    test('RailWire refusing recharge keeps its message', () async {
      client.response = Map.of(_refused);

      final result = await source.sharedResult();
      final failure = result.fold((l) => l, (_) => fail('expected a refusal'));

      expect(failure, isA<RailwireRechargeRefused>());
      expect(
        failure.message,
        'Recharge option will be available on 23-Dec-2026!',
      );
      // The model API is unchanged: a failure is still the empty model.
      expect((await source.shared()).amount, 0);
    });

    test('a refusal inside data keeps its Message', () async {
      client.response = {
        'STATUS': true,
        'data': {'status': false, 'Message': 'Not allowed'},
      };

      final result = await source.fetchResult();

      expect(
        result.fold((l) => l, (_) => null),
        const RailwireRechargeRefused('Not allowed'),
      );
    });

    test('a network failure is not a refusal', () async {
      await sl.reset();
      sl.registerSingleton<DioClient>(_OfflineClient());

      final result = await source.fetchResult();
      final failure = result.fold((l) => l, (_) => fail('expected a failure'));

      expect(failure, isNot(isA<RailwireRechargeRefused>()));
      expect(failure, isA<Failure>());
    });

    test('a refusal is not reused', () async {
      client.response = Map.of(_refused);
      await source.sharedResult();
      client.response = {
        'STATUS': true,
        'data': {'status': true, 'atomamnt': '590', 'atom_enabled': '1'},
      };

      final result = await source.sharedResult();

      expect(result.isRight(), isTrue);
      expect(client.calls, 2);
    });

    test(
      'Check Status: a refusal after the check means it went through',
      () async {
        final pending = _PendingClient([
          _online(onpending: 'pending', txn: 'RW123'),
          Map.of(_refused),
        ]);
        await sl.reset();
        sl.registerSingleton<DioClient>(pending);

        expect(
          await source.checkPendingPayment(),
          RailwirePendingCheck.cleared,
        );
        expect(pending.transChecks, hasLength(1));
      },
    );
  });

  group('checkLatestPayment (after Razorpay closes without success)', () {
    Future<_PendingClient> client(List<Map<String, dynamic>> online) async {
      final fake = _PendingClient(online);
      await sl.reset();
      sl.registerSingleton<DioClient>(fake);
      return fake;
    }

    test(
      'checks the latest order, then reports RailWire refusing recharge',
      () async {
        final fake = await client([_online(txn: 'RW9'), Map.of(_refused)]);

        final result = await source.checkLatestPayment();

        expect(fake.transChecks, [
          {
            'stcode': 'ka.railwire.co.in',
            'username': 'ka.user',
            'ordernumber': 'RW9',
          },
        ]);
        expect(
          result.fold((l) => l, (_) => null),
          isA<RailwireRechargeRefused>(),
        );
      },
    );

    test('a payment still pending comes back as pending', () async {
      await client([_online(onpending: 'pending', txn: 'RW9')]);

      final result = await source.checkLatestPayment();

      expect(result.fold((_) => null, (m) => m.isPaymentPending), isTrue);
    });

    test('no order number: nothing to check', () async {
      final fake = await client([_online()]);

      final result = await source.checkLatestPayment();

      expect(fake.transChecks, isEmpty);
      expect(result.isRight(), isTrue);
    });
  });
}
