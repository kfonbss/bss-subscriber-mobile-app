import 'package:dartz/dartz.dart';
import 'package:kfon_subscriber/core/constant/api_urls.dart';
import 'package:kfon_subscriber/core/error/failure.dart';
import 'package:kfon_subscriber/core/network/railwire_api.dart';

/// One row of RailWire's `showsession` `radData`, as the old app's "Usage
/// Session" table showed it.
class RailwireRadSession {
  final DateTime? start;

  /// Null while the session is still running.
  final DateTime? end;
  final double uploadMb;
  final double downloadMb;
  final String mac;
  final String framedIp;
  final String framedIpv6;
  final String framedIpv6Delegated;
  final String sessionId;
  final String nasIp;
  final String nasPort;

  const RailwireRadSession({
    this.start,
    this.end,
    this.uploadMb = 0,
    this.downloadMb = 0,
    this.mac = '',
    this.framedIp = '',
    this.framedIpv6 = '',
    this.framedIpv6Delegated = '',
    this.sessionId = '',
    this.nasIp = '',
    this.nasPort = '',
  });

  bool get isActive => end == null;

  static const _bytesPerMb = 1024 * 1024;

  factory RailwireRadSession.fromJson(Map<String, dynamic> json) {
    String text(String key) {
      final value = json[key]?.toString().trim() ?? '';
      return value.toLowerCase() == 'null' ? '' : value;
    }

    // Older responses spell the IPv6 keys in camelCase.
    String either(String a, String b) => text(a).isNotEmpty ? text(a) : text(b);

    return RailwireRadSession(
      start: DateTime.tryParse(text('acctstarttime')),
      end: DateTime.tryParse(text('acctstoptime')),
      // Octets in, as the old app read them: input is upload.
      uploadMb: RailwireApi.toDouble(json['acctinputoctets']) / _bytesPerMb,
      downloadMb: RailwireApi.toDouble(json['acctoutputoctets']) / _bytesPerMb,
      mac: text('callingstationid'),
      framedIp: text('framedipaddress'),
      framedIpv6: either('framedipv6prefix', 'framedipv6Prefix'),
      framedIpv6Delegated: either('delegatedipv6prefix', 'delegatedipv6Prefix'),
      sessionId: text('acctsessionid'),
      nasIp: text('nasipaddress'),
      nasPort: text('nasportid'),
    );
  }
}

/// RailWire's session calls for Self Care → Clear your session.
class RailwireSessionSource {
  const RailwireSessionSource();

  /// The sessions, active ones first, then newest first.
  Future<Either<Failure, List<RailwireRadSession>>> fetch() async {
    final result = await RailwireApi.post(
      ApiUrls.railwireShowSessionURL,
      (session) => session.byUsername,
    );
    return result.map((data) {
      final sessions =
          (data['radData'] as List<dynamic>? ?? [])
              .whereType<Map<String, dynamic>>()
              .map(RailwireRadSession.fromJson)
              .toList();
      return sessions..sort(_activeThenNewest);
    });
  }

  /// Ends the subscriber's current session (`endusersession`), as the old
  /// app's End Session button did. Returns the server's message.
  Future<Either<Failure, String>> endSession() async {
    final result = await RailwireApi.post(
      ApiUrls.railwireEndSessionURL,
      (session) => session.byUsername,
      // The old app trusted `STATUS` alone here.
      topStatusOnly: true,
    );
    return result.map((data) {
      final message = data['msg'] ?? data['Message'];
      return message?.toString().trim() ?? '';
    });
  }

  static int _activeThenNewest(RailwireRadSession a, RailwireRadSession b) {
    if (a.isActive != b.isActive) return a.isActive ? -1 : 1;
    final aStart = a.start, bStart = b.start;
    if (aStart == null || bStart == null) {
      return aStart == null ? (bStart == null ? 0 : 1) : -1;
    }
    return bStart.compareTo(aStart);
  }
}
