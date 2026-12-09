import 'package:kfon_subscriber/features/change_plan/domain/entity/recharge_change_plan_redirect_entity.dart';

/// A gateway page opened straight from a URL (RailWire's Atom). As in the old
/// RailWire app, the page stays open until the subscriber goes back; the
/// recharge page then reloads `onlineamount`, which shows Check Status while
/// the payment is pending.
class UrlRedirectCheckout {
  static const redirectType = 'URL_REDIRECT';

  /// Atom sends the browser back to RailWire's site with the result.
  static const _resultHost = 'railwire.co.in';

  static bool supports(RechargeChangePlanRedirectEntity redirect) =>
      redirect.type == redirectType &&
      (Uri.tryParse(redirect.actionUrl ?? '')?.hasScheme ?? false);

  /// Whether [url] is on RailWire's site (or a subdomain). Reached after the
  /// gateway's pages, it's RailWire's result page: the payment is over.
  static bool isRailwirePage(String url) {
    final host = Uri.tryParse(url)?.host.toLowerCase() ?? '';
    return host == _resultHost || host.endsWith('.$_resultHost');
  }
}
