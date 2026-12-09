import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:kfon_subscriber/core/constant/api_urls.dart';
import 'package:kfon_subscriber/core/network/api_response.dart';
import 'package:dartz/dartz.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../service_locator.dart';
import '../../domain/entity/tenant_entity.dart';
import '../../domain/repository/tenant_repository.dart';
import '../model/tenant_model.dart';

class TenantRepositoryImpl implements TenantRepository {
  @override
  Future<Either<Failure, List<TenantEntity>>> getTenants() async {
    final response = await _fetchTenants(
      ApiUrls.baseURL == 'https://rwbssdev.sritindia.com/api/'
          ? ApiUrls.lDTenantsURL
          : ApiUrls.tenantsURL,
    );

    if (response.isSuccess) {
      final list =
          (response.data as List<dynamic>)
              .map(
                (e) =>
                    TenantModel.fromJson(e as Map<String, dynamic>).toEntity(),
              )
              .toList();
      // filter only active
      return Right(list.where((e) => e.isActive).toList());
    } else {
      return Left(response.failure);
    }
  }

  /// States always come from the Java APIs, RailWire included. With a PHP
  /// circle selected, [DioClient] points at PHP, so the Java base URL is
  /// called directly (the list needs no login).
  Future<APIResponse> _fetchTenants(String url) async {
    if (!ApiUrls.isRailwire) return sl<DioClient>().get(url);
    try {
      final response = await Dio(
        BaseOptions(
          baseUrl: dotenv.env['BASE_URL'] ?? '',
          responseType: ResponseType.json,
          sendTimeout: const Duration(seconds: 10),
          receiveTimeout: const Duration(seconds: 10),
        ),
      ).get(url);
      return APIResponse.fromJson(response.data);
    } catch (e) {
      return APIResponse.fromError(e);
    }
  }
}
