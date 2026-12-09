import 'package:flutter/foundation.dart';
import 'package:kfon_subscriber/core/constant/api_urls.dart';
import 'package:kfon_subscriber/core/network/railwire_api.dart';

/// One Home banner from RailWire's `imagelogo`.
class RailwireBanner {
  final String imageUrl;

  /// Empty when the banner isn't clickable.
  final String redirectLink;

  const RailwireBanner({required this.imageUrl, required this.redirectLink});
}

class RailwireBannerRepository {
  /// Per subscriber (`stcode` + `subscriberid`, which `imagelogo` is asked
  /// with), so another login never sees this one's banners.
  static final Map<String, List<RailwireBanner>> _cache = {};

  /// The Home banners, as the old RailWire app: `imagelogo` asked with
  /// `stcode` and `subscriberid`, showing `images_list_bottom` and then
  /// `images_list_top`. A banner in both lists shows once. Empty when there
  /// are none or the call fails; only a non-empty list is kept, so the next
  /// Home visit asks again.
  static Future<List<RailwireBanner>> homeBanners() async {
    final session = await RailwireSession.current();
    if (session == null) return const [];
    final key = '${session.stateCode}|${session.subscriberId}';
    final cached = _cache[key];
    if (cached != null) return cached;

    final result = await RailwireApi.post(
      ApiUrls.railwireImageLogoURL,
      (session) => session.bySubscriberId,
    );
    return result.fold((_) => const [], (data) {
      final seen = <String>{};
      final banners =
          [
            ..._banners(data['images_list_bottom']),
            ..._banners(data['images_list_top']),
          ].where((banner) => seen.add(banner.imageUrl)).toList();
      if (banners.isNotEmpty) _cache[key] = banners;
      return banners;
    });
  }

  static Iterable<RailwireBanner> _banners(dynamic list) =>
      (list is List ? list : const [])
          .whereType<Map<String, dynamic>>()
          .map(
            (json) => RailwireBanner(
              imageUrl: json['image_name']?.toString().trim() ?? '',
              redirectLink: json['redirect_link']?.toString().trim() ?? '',
            ),
          )
          .where((banner) => banner.imageUrl.isNotEmpty);

  /// For tests: forget the kept banners.
  @visibleForTesting
  static void clearCache() => _cache.clear();
}
