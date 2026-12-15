import 'package:kfon_subscriber/features/change_plan/domain/entity/package_entity.dart';
import 'package:kfon_subscriber/features/change_plan/domain/entity/package_new_entity.dart';

extension PackageEntityX on PackageEntity {
  PackageInfoEntity toPackageInfoEntity() {
    final original = listPrice ?? price;
    final saved =
        discountAmount ??
        (original - price).clamp(0, double.infinity).toDouble();

    return PackageInfoEntity(
      id: packageId,
      packageName: packageName,
      freeValidity: 0,
      initialFreeValidity: 0,
      renewalFee: price,
      allocatedVolume: _parseVolume(data),
      discount: null,
      fallbackSpeed: '',
      subPackageCount: 0,
      totalPackageCount: null,
      remarks: remarks,
      renewPeriod: renewPeriod ?? 0,
      speedInKbps: 0,
      type: subscriptionType,
      packageType: packageType!,
      category: null,
      seasonalDiscount: seasonName,
      subscriberCategory: null,
      broadbandCategory: null,
      discountType: null,
      festivalTag: badgeLabel,
      createCorrespondingTermPlan: false,
      speedProfile: '',
      status: status ?? '',
      fbSpeedInKbps: 0,
      editable: false,
      amount: price,
      originalAmount: original,
      discountAmount: discountAmount ?? 0,
      savedAmount: saved,
      speed: speed,
      validity: validity,
      volumeType: '',
      volumeValue: data,
      planTypeName: planType,
    );
  }

  /// The volume in GB from strings like "100 GB", "3.5 TB" or "512 MB";
  /// 0 for "Unlimited" or no number. A missing unit is taken as GB.
  ///
  /// 1 TB = 1000 GB, as the plans are sold (3.5 TB → 3500 GB); 1 GB = 1024 MB,
  /// as in formatDataVolume.
  static double _parseVolume(String data) {
    final match = RegExp(
      r'([\d.]+)\s*(TB|GB|MB)?',
      caseSensitive: false,
    ).firstMatch(data);
    final value = double.tryParse(match?.group(1) ?? '') ?? 0;
    return switch (match?.group(2)?.toUpperCase()) {
      'TB' => value * 1000,
      'MB' => value / 1024,
      _ => value,
    };
  }
}
