class SubscriberDiscountRequestParams {
  final String subscriberId;
  final String packageId;
  final String? seasonId;
  final String? paymentMode;
  final bool referral;
  final String? referralCode;

  /// Renewing the current plan (the Recharge page), not changing to
  /// [packageId]. Only RailWire reads it, to skip its plan-change lookup.
  /// Not sent to any API.
  final bool isRenewal;

  const SubscriberDiscountRequestParams({
    required this.subscriberId,
    required this.packageId,
    this.seasonId,
    this.paymentMode,
    this.referral = false,
    this.referralCode,
    this.isRenewal = false,
  });

  /// Sends JSON `null` when optional values are absent or blank (API contract).
  static String? _nullIfBlank(String? value) {
    if (value == null) return null;
    final trimmed = value.trim();
    return trimmed.isEmpty ? null : trimmed;
  }

  Map<String, dynamic> toJson() {
    return {
      'subscriberId': subscriberId,
      'packageId': packageId,
      'seasonId': _nullIfBlank(seasonId),
      'paymentMode': _nullIfBlank(paymentMode),
      'referral': referral,
      'referralCode': _nullIfBlank(referralCode),
    };
  }
}
