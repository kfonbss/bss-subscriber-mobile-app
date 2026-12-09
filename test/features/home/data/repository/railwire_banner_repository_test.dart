import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kfon_subscriber/core/network/dio_client.dart';
import 'package:kfon_subscriber/core/util/preference_util.dart';
import 'package:kfon_subscriber/features/home/data/repository/railwire_banner_repository.dart';
import 'package:kfon_subscriber/service_locator.dart';

/// Answers imagelogo with [response], recording each body.
class _BannerClient extends DioClient {
  _BannerClient(this.response);

  Map<String, dynamic> response;
  final bodies = <dynamic>[];

  @override
  Future<Map<String, dynamic>> postRailwire(
    String url, {
    dynamic data,
    bool sensitive = false,
  }) async {
    bodies.add(data);
    return response;
  }
}

Map<String, dynamic> _image(String name, [String link = '']) => {
  'image_name': name,
  'screen_id': '1',
  'redirect_link': link,
};

Future<void> _login(String subscriberId) => PreferenceUtils.setRailwireUser(
  '{"username": "ka.user", "subscriberid": "$subscriberId", '
  '"stcode": "ka.railwire.co.in"}',
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late _BannerClient client;

  setUp(() async {
    FlutterSecureStorage.setMockInitialValues({});
    dotenv.loadFromString(envString: 'BASE_URL=https://existing.example/api/');
    await _login('1001');
    RailwireBannerRepository.clearCache();
    client = _BannerClient({
      'STATUS': true,
      'data': {
        'status': true,
        'images_list_top': [
          _image('https://x/top.png'),
          _image('https://x/both.png'),
        ],
        'images_list_bottom': [
          _image('https://x/bottom.png', 'https://railwire.co.in'),
          _image('https://x/both.png'),
          _image(''),
        ],
      },
    });
    await sl.reset();
    sl.registerSingleton<DioClient>(client);
  });

  test('asks with stcode and subscriberid, as the old app', () async {
    await RailwireBannerRepository.homeBanners();

    expect(client.bodies.single, {
      'stcode': 'ka.railwire.co.in',
      'subscriberid': '1001',
    });
  });

  test(
    'shows bottom then top, each banner once, none without an image',
    () async {
      final banners = await RailwireBannerRepository.homeBanners();

      expect(banners.map((b) => b.imageUrl), [
        'https://x/bottom.png',
        'https://x/both.png',
        'https://x/top.png',
      ]);
      expect(banners.first.redirectLink, 'https://railwire.co.in');
    },
  );

  test('banners are kept per subscriber', () async {
    await RailwireBannerRepository.homeBanners();
    await RailwireBannerRepository.homeBanners();
    expect(client.bodies, hasLength(1));

    await _login('1002');
    await RailwireBannerRepository.homeBanners();
    expect(client.bodies, hasLength(2));
  });

  test('no banners are not kept, so the next visit asks again', () async {
    client.response = {
      'STATUS': true,
      'data': {'status': true, 'images_list_top': [], 'images_list_bottom': []},
    };

    expect(await RailwireBannerRepository.homeBanners(), isEmpty);
    await RailwireBannerRepository.homeBanners();
    expect(client.bodies, hasLength(2));
  });
}
