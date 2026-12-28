/// One row of a gateway's statutory service charges and taxes.
class GatewayServiceCharge {
  final String paymentMode;

  /// Empty when no charge has been given for this mode.
  final String charge;

  const GatewayServiceCharge(this.paymentMode, this.charge);
}

/// The published service charges and taxes per payment gateway. No API sends
/// them, so they're kept here, worded as published.
class GatewayServiceCharges {
  /// The charges for the gateway with this [code] or [name] (any case), or
  /// null when there are none for it.
  static List<GatewayServiceCharge>? of({
    required String code,
    required String name,
  }) =>
      _byGateway[code.trim().toUpperCase()] ??
      _byGateway[name.trim().toUpperCase()];

  static const _byGateway = {
    'PAYTM': _paytm,
    'ATOM': _atom,
    'BILLDESK': _billdesk,
    'RAZORPAY': _razorpay,
    'IKM': _ikm,
    'HDFC': _hdfc,
  };

  static const _debitCard = 'Debit Card Entity Discount Rate (MDR) - %';
  static const _netBanking = 'Net Banking Entity Discount Rate (MDR) - %';
  static const _creditCard = 'Credit Card Entity Discount Rate (MDR) - %';
  static const _paytmWallet = 'Paytm Wallet Entity Discount Rate (MDR) - %';
  static const _wallet = 'Wallet Entity Discount Rate (MDR) - %';
  static const _upi = 'UPI Entity Discount Rate (MDR) - % Service charge';

  static const _fraud = GatewayServiceCharge(
    'Fraud liability of Entity',
    '100%',
  );
  static const _chargeback = GatewayServiceCharge(
    'Chargeback liability of Entity',
    '100%',
  );

  static const _paytm = [
    GatewayServiceCharge(
      _debitCard,
      '0.00% of the transaction amount up to INR 2000/- '
      '0.90% of the transaction amount more than INR 2000/-',
    ),
    GatewayServiceCharge(_netBanking, 'Rs. 16.00 Per Transaction'),
    GatewayServiceCharge(_creditCard, '1.00% of the transaction amount'),
    GatewayServiceCharge(_paytmWallet, '1.00% of the transaction amount'),
    _fraud,
    _chargeback,
    GatewayServiceCharge(
      _upi,
      '0.00% of the transaction amount up to INR 2000/- '
      '0.65% of the transaction amount more than INR 2000/-',
    ),
    GatewayServiceCharge(
      'UPI Entity Discount Rate (MDR) - % Service/Convenience fees (%)',
      '0.00% of the transaction amount up to INR 2000/- '
          '0.00% of the transaction amount more than INR 2000/-',
    ),
    GatewayServiceCharge(
      'PayTM Postpaid Entity Discount Rate (MDR) - %',
      'Service/Convenience fees (%) - 1%',
    ),
  ];

  static const _atom = [
    GatewayServiceCharge(
      _debitCard,
      '0.75% of the transaction amount up to INR 2000/- '
      '1.00% of the transaction amount more than INR 2000/-',
    ),
    GatewayServiceCharge(
      _netBanking,
      '1.55% for HDFC & ICICI, 1.00% for Axis Bank, '
      'Rs. 16.00 Per Transaction (for rest of the banks)',
    ),
    GatewayServiceCharge(_creditCard, '1.10% of the transaction amount'),
    GatewayServiceCharge(_paytmWallet, '1.00% of the transaction amount'),
    _fraud,
    _chargeback,
    GatewayServiceCharge(_upi, ''),
  ];

  static const _billdesk = [
    GatewayServiceCharge('Amex Credit Cards', '1% + Tax**'),
    GatewayServiceCharge('Diners Credit Cards', '2.25% + Tax**'),
    GatewayServiceCharge('Visa / Master Credit Card', '1% + Tax**'),
    GatewayServiceCharge(
      'Debit Card',
      '0.75% + Tax** up to Rs. 2000 and 1% + Tax** for over Rs. 2000',
    ),
    GatewayServiceCharge('Netbanking', 'Rs. 16 + Tax**'),
    GatewayServiceCharge('** Tax', 'GST @ 18% of the service charge'),
  ];

  static const _razorpay = [
    GatewayServiceCharge(_debitCard, 'Nil'),
    GatewayServiceCharge(_netBanking, 'Nil'),
    GatewayServiceCharge(_creditCard, 'Nil'),
    GatewayServiceCharge(
      'Amex / Diners Credit Card Entity Discount Rate (MDR) - %',
      'Nil',
    ),
    GatewayServiceCharge(_upi, 'Nil'),
    GatewayServiceCharge(_wallet, 'Nil'),
    _fraud,
    _chargeback,
  ];

  static const _ikm = [
    GatewayServiceCharge(_debitCard, 'Nil'),
    GatewayServiceCharge(_netBanking, 'Nil'),
    GatewayServiceCharge(_creditCard, 'Nil'),
    GatewayServiceCharge(_upi, 'Nil'),
    GatewayServiceCharge(_wallet, 'Nil'),
    _fraud,
    _chargeback,
  ];

  static const _hdfc = [
    GatewayServiceCharge(_debitCard, 'Nil'),
    GatewayServiceCharge(_creditCard, 'Nil'),
    GatewayServiceCharge(_netBanking, 'Nil'),
    GatewayServiceCharge(_upi, 'Nil'),
    _fraud,
    _chargeback,
  ];
}
