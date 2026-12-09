import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';
import 'package:kfon_subscriber/core/constant/api_urls.dart';
import 'package:kfon_subscriber/core/network/dio_client.dart';
import 'package:kfon_subscriber/features/active_package_details/data/repository/package_details_repository_imp.dart';
import 'package:kfon_subscriber/features/active_package_details/data/repository/railwire_package_details_repository_imp.dart';
import 'package:kfon_subscriber/features/active_package_details/domain/repository/package_details_repository.dart';
import 'package:kfon_subscriber/features/auth/data/repository/railwire_auth_repository_imp.dart';
import 'package:kfon_subscriber/features/auth/data/repository/tenant_repository_impl.dart';
import 'package:kfon_subscriber/features/auth/domain/repository/railwire_auth_repository.dart';
import 'package:kfon_subscriber/features/auth/domain/repository/tenant_repository.dart';
import 'package:kfon_subscriber/features/change_plan/data/repository/change_plan_repository_imp.dart';
import 'package:kfon_subscriber/features/change_plan/data/repository/railwire_change_plan_repository_imp.dart';
import 'package:kfon_subscriber/features/change_plan/data/repository/railwire_plan_change_repository_imp.dart';
import 'package:kfon_subscriber/features/change_plan/domain/repository/railwire_plan_change_repository.dart';
import 'package:kfon_subscriber/features/change_plan/data/source/railwire_online_amount_source.dart';
import 'package:kfon_subscriber/features/change_plan/domain/repository/change_plan_repository.dart';
import 'package:kfon_subscriber/features/data_usage/data/repository/data_usage_repository_imp.dart';
import 'package:kfon_subscriber/features/data_usage/data/repository/railwire_data_usage_repository_imp.dart';
import 'package:kfon_subscriber/features/data_usage/domain/repository/data_usage_repository.dart';
import 'package:kfon_subscriber/features/home/data/repository/home_repository_imp.dart';
import 'package:kfon_subscriber/features/home/data/repository/railwire_home_repository_imp.dart';
import 'package:kfon_subscriber/features/home/domain/repository/home_repository.dart';
import 'package:kfon_subscriber/features/invoice_list/data/repository/invoice_repository_imp.dart';
import 'package:kfon_subscriber/features/invoice_list/data/repository/railwire_invoice_repository_imp.dart';
import 'package:kfon_subscriber/features/invoice_list/domain/repository/invoice_repository.dart';
import 'package:kfon_subscriber/features/future_recharge/data/repository/future_recharge_repository_imp.dart';
import 'package:kfon_subscriber/features/future_recharge/domain/repository/future_recharge_repository.dart';
import 'package:kfon_subscriber/features/notfication/data/respository/notification_repository_imp.dart';
import 'package:kfon_subscriber/features/notfication/data/respository/railwire_notification_repository_imp.dart';
import 'package:kfon_subscriber/features/notfication/domain/respository/notification_repository.dart';
import 'package:kfon_subscriber/features/profile/data/repository/profile_repository_imp.dart';
import 'package:kfon_subscriber/features/profile/data/repository/railwire_profile_repository_imp.dart';
import 'package:kfon_subscriber/features/profile/domain/repository/profile_repository.dart';
import 'package:kfon_subscriber/features/self_care/data/repository/connected_devices_repository_imp.dart';
import 'package:kfon_subscriber/features/self_care/data/repository/speed_test_repository_imp.dart';
import 'package:kfon_subscriber/features/self_care/domain/repository/connected_devices_repository.dart';
import 'package:kfon_subscriber/features/self_care/domain/repository/speed_test_repository.dart';
import 'package:kfon_subscriber/features/ticket/data/repository/ticket_repository_imp.dart';
import 'package:kfon_subscriber/features/ticket/data/repository/railwire_ticket_repository_imp.dart';
import 'package:kfon_subscriber/features/ticket/domain/repository/ticket_repository.dart';
import 'package:kfon_subscriber/features/tranasactions/data/repository/transaction_repository_imp.dart';
import 'package:kfon_subscriber/features/tranasactions/data/repository/railwire_transaction_repository_imp.dart';
import 'package:kfon_subscriber/features/tranasactions/domain/repository/transaction_repository.dart';

import 'features/autopay/data/repository/autopay_repository_imp.dart';
import 'features/autopay/domain/repository/autopay_repository.dart';
import 'features/auth/data/repository/auth_repository_imp.dart';
import 'features/auth/domain/repository/auth_repository.dart';

final sl = GetIt.instance;

/// Bumped by [resetServiceLocator]; the app root rebuilds its blocs on it.
final apiModeVersion = ValueNotifier<int>(0);

/// Registers everything again after the selected circle switched the APIs
/// between PHP and Java ([ApiUrls.isRailwire]). [DioClient] and the
/// repositories are built once, so otherwise they'd keep the previous
/// circle's base URL, interceptor and implementations.
Future<void> resetServiceLocator() async {
  await sl.reset();
  setUpServiceLocator();
  apiModeVersion.value++;
}

void setUpServiceLocator() {
  // main() runs again in the same process when the activity is recreated
  // (e.g. reopening after a back-press exit). GetIt would throw on the
  // duplicate registrations and leave the native splash stuck.
  if (sl.isRegistered<DioClient>()) return;

  // DioClient is needed immediately — keep eager
  sl.registerSingleton<DioClient>(DioClient());

  // RailWire only: shared by its Home and Change plan repositories.
  if (ApiUrls.isRailwire) {
    sl.registerLazySingleton<RailwireOnlineAmountSource>(
      () => RailwireOnlineAmountSource(),
    );
    // Plan change without a payment step, as the old RailWire app.
    sl.registerLazySingleton<RailwirePlanChangeRepository>(
      () => RailwirePlanChangeRepositoryImp(),
    );
  }

  // Repositories — DioClient injected via constructor, not looked up inside methods
  sl.registerLazySingleton<AuthRepository>(() => AuthRepositoryImp());
  sl.registerLazySingleton<RailwireAuthRepository>(
    () => RailwireAuthRepositoryImp(),
  );
  sl.registerLazySingleton<HomeRepository>(
    () =>
        ApiUrls.isRailwire
            ? RailwireHomeRepositoryImp(onlineAmount: sl())
            : HomeRepositoryImp(),
  );
  sl.registerLazySingleton<DataUsageRepository>(
    () =>
        ApiUrls.isRailwire
            ? RailwireDataUsageRepositoryImp()
            : DataUsageRepositoryImp(),
  );
  sl.registerLazySingleton<ChangePlanRepository>(
    () =>
        ApiUrls.isRailwire
            ? RailwireChangePlanRepositoryImp(onlineAmount: sl())
            : ChangePlanRepositoryImp(),
  );
  sl.registerLazySingleton<ProfileRepository>(
    () =>
        ApiUrls.isRailwire
            ? RailwireProfileRepositoryImp()
            : ProfileRepositoryImp(),
  );
  sl.registerLazySingleton<TransactionRepository>(
    () =>
        ApiUrls.isRailwire
            ? RailwireTransactionRepositoryImp()
            : TransactionRepositoryImp(),
  );
  sl.registerLazySingleton<PackageDetailsRepository>(
    () =>
        ApiUrls.isRailwire
            ? RailwirePackageDetailsRepositoryImp()
            : PackageDetailsRepositoryImp(),
  );
  sl.registerSingleton<TicketRepository>(
    ApiUrls.isRailwire ? RailwireTicketRepositoryImp() : TicketRepositoryImp(),
  );
  sl.registerSingleton<FutureRechargeRepository>(FutureRechargeRepositoryImp());
  sl.registerLazySingleton<InvoiceRepository>(
    () =>
        ApiUrls.isRailwire
            ? RailwireInvoiceRepositoryImp()
            : InvoiceRepositoryImp(),
  );
  sl.registerLazySingleton<TenantRepository>(() => TenantRepositoryImpl());
  sl.registerLazySingleton<AutopayRepository>(() => AutopayRepositoryImp());
  sl.registerLazySingleton<SpeedTestRepository>(() => SpeedTestRepositoryImp());
  sl.registerLazySingleton<ConnectedDevicesRepository>(
    () => ConnectedDevicesRepositoryImp(),
  );
  sl.registerLazySingleton<NotificationRepository>(
    () =>
        ApiUrls.isRailwire
            ? RailwireNotificationRepositoryImp()
            : NotificationRepositoryImpl(),
  );
}
