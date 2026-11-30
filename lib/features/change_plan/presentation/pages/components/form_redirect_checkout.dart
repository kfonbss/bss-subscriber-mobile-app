import 'dart:convert';
import 'dart:typed_data';

import 'package:kfon_subscriber/core/constant/api_urls.dart';
import 'package:kfon_subscriber/features/change_plan/domain/entity/recharge_change_plan_redirect_entity.dart';
import 'package:kfon_subscriber/features/change_plan/presentation/bloc/discount_state.dart';
import 'package:webview_flutter_plus/webview_flutter_plus.dart';

/// What `WebViewController.loadRequest` needs to open the gateway page.
class FormRedirectRequest {
  final Uri uri;
  final LoadRequestMethod method;
  final Map<String, String> headers;
  final Uint8List? body;

  const FormRedirectRequest({
    required this.uri,
    this.method = LoadRequestMethod.get,
    this.headers = const {},
    this.body,
  });
}

/// A gateway form the recharge API asks the client to submit
/// (`type: REDIRECT_FORM`), e.g. HDFC via CCAvenue:
///
/// ```json
/// { "type": "REDIRECT_FORM", "method": "POST",
///   "actionUrl": "https://test.ccavenue.com/transaction/transaction.do?command=initiateTransaction",
///   "params": { "access_code": "…", "encRequest": "…" } }
/// ```
///
/// [params] are sent to [actionUrl] as form fields (POST body) or as query
/// parameters (GET). The gateway then posts its result to the backend's
/// redirect / cancel URL (set inside `encRequest`), and the backend sends the
/// browser on to a result page on our own domain. Reaching our domain ends
/// the payment; the backend's status check decides the final result.
class FormRedirectCheckout {
  FormRedirectCheckout._();

  static const String redirectType = 'REDIRECT_FORM';

  static bool supports(RechargeChangePlanRedirectEntity redirect) =>
      redirect.type.toUpperCase() == redirectType &&
      (Uri.tryParse(redirect.actionUrl ?? '')?.hasScheme ?? false);

  /// The request that opens the gateway page.
  static FormRedirectRequest request(
    RechargeChangePlanRedirectEntity redirect,
  ) {
    final action = Uri.parse(redirect.actionUrl!);
    final params = redirect.params;

    if (redirect.method.toUpperCase() == 'GET') {
      return FormRedirectRequest(
        uri: action.replace(
          queryParameters: {...action.queryParameters, ...params},
        ),
      );
    }

    // `command=initiateTransaction` stays in the URL, as on the web portal;
    // the fields go in the form-encoded body.
    final body = Uri(queryParameters: params).query;
    return FormRedirectRequest(
      uri: action,
      method: LoadRequestMethod.post,
      headers: const {'Content-Type': 'application/x-www-form-urlencoded'},
      body: Uint8List.fromList(utf8.encode(body)),
    );
  }

  /// Whether [url] is on our own domain: the API host, or a sibling of it
  /// (`kfonbssqaapi.sritindia.com` → `*.sritindia.com`). Gateway and bank
  /// pages never match, so they can't end the payment early.
  static bool isReturn(String url) {
    final host = Uri.tryParse(url)?.host.toLowerCase() ?? '';
    final apiHost = Uri.tryParse(ApiUrls.baseURL)?.host.toLowerCase() ?? '';
    if (host.isEmpty || apiHost.isEmpty) return false;
    if (host == apiHost) return true;

    final labels = apiHost.split('.');
    // Only drop the first label when at least a registrable domain
    // (e.g. `kfon.co.in`, `sritindia.com`) is left.
    if (labels.length < 3) return false;
    final parent = labels.skip(1).join('.');
    return host == parent || host.endsWith('.$parent');
  }

  /// Result for a page on our domain. An explicit failure / cancel in the URL
  /// is reported as such. Anything else (success, pending, or a page without
  /// a status) counts as success, and the caller's status check then settles
  /// it, so a failed payment still ends as declined.
  static RechargeStatus statusFromUrl(String url) {
    final uri = Uri.tryParse(url);
    final status = uri?.queryParameters['status']?.toLowerCase() ?? '';
    final text = '${uri?.path ?? ''} $status'.toLowerCase();
    if (text.contains('cancel') || text.contains('abort')) {
      return RechargeStatus.paymentCancelled;
    }
    if (text.contains('fail')) return RechargeStatus.paymentFailed;
    return RechargeStatus.paymentSuccess;
  }
}
