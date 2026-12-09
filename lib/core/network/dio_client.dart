import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:kfon_subscriber/l10n/l10n_ext.dart';
import 'package:kfon_subscriber/core/constant/api_urls.dart';
import 'package:kfon_subscriber/core/network/api_response.dart';
import 'package:kfon_subscriber/core/network/interceptors/auth_interceptor.dart';
import 'package:kfon_subscriber/core/network/interceptors/logger_interceptor.dart';
import 'package:kfon_subscriber/core/network/interceptors/railwire_auth_interceptor.dart';

class DioClient {
  late final Dio _dio;

  static Duration get _timeout =>
      ApiUrls.isRailwire ? RailwireAuth.timeout : const Duration(seconds: 10);

  DioClient()
    : _dio = Dio(
          BaseOptions(
            baseUrl: ApiUrls.baseURL,
            // contentType: 'multipart/form-data',
            // headers: {'Content-Type': 'application/json; charset=UTF-8'},
            responseType: ResponseType.json,
            sendTimeout: _timeout,
            receiveTimeout: _timeout,
          ),
        )
        ..interceptors.addAll([
          if (ApiUrls.isRailwire)
            RailwireAuthInterceptor()
          else
            AuthInterceptor(), // Add auth token and auto-refresh
          LoggerInterceptor(),
        ]);

  // GET METHOD
  Future<APIResponse> get(
    String url, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onReceiveProgress,
  }) async {
    try {
      final Response response = await _dio.get(
        url,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
        onReceiveProgress: onReceiveProgress,
      );
      return APIResponse.fromJson(response.data);
    } catch (e) {
      return APIResponse.fromError(e);
    }
  }

  // RAILWIRE GET METHOD
  // RailWire sends JSON as text/html in its own shape, so it's decoded here
  // rather than through [APIResponse]. Errors are left to the caller.
  Future<Map<String, dynamic>> getRailwire(
    String url, {
    Map<String, dynamic>? queryParameters,
    dynamic data,
  }) async {
    final Response<String> response = await _dio.get<String>(
      url,
      queryParameters: queryParameters,
      data: data,
      options: Options(
        responseType: ResponseType.plain,
        contentType: data == null ? null : Headers.jsonContentType,
      ),
    );
    return jsonDecode(response.data ?? '') as Map<String, dynamic>;
  }

  // RAILWIRE POST METHOD
  Future<Map<String, dynamic>> postRailwire(
    String url, {
    dynamic data,
    bool sensitive = false,
  }) async {
    final Response<String> response = await _dio.post<String>(
      url,
      data: data,
      options: Options(
        responseType: ResponseType.plain,
        contentType: Headers.jsonContentType,
        extra: {LoggerInterceptor.sensitiveKey: sensitive},
      ),
    );
    return jsonDecode(response.data ?? '') as Map<String, dynamic>;
  }

  // POST METHOD
  Future<APIResponse> post(
    String url, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    try {
      final Response response = await _dio.post(
        url,
        data: data,
        queryParameters: queryParameters,
        options: options,
        onSendProgress: onSendProgress,
        onReceiveProgress: onReceiveProgress,
      );
      return APIResponse.fromJson(response.data);
    } catch (e) {
      return APIResponse.fromError(e);
    }
  }

  // PUT METHOD
  Future<APIResponse> put(
    String url, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    try {
      final Response response = await _dio.put(
        url,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
        onSendProgress: onSendProgress,
        onReceiveProgress: onReceiveProgress,
      );
      return APIResponse.fromJson(response.data);
    } catch (e) {
      return APIResponse.fromError(e);
    }
  }

  // DELETE METHOD
  Future<APIResponse> delete(
    String url, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      final Response response = await _dio.delete(
        url,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
      return APIResponse.fromJson(response.data);
    } catch (e) {
      return APIResponse.fromError(e);
    }
  }

  // PATCH METHOD
  Future<APIResponse> patch(
    String url, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    try {
      final Response response = await _dio.patch(
        url,
        data: data,
        queryParameters: queryParameters,
        options: options,
        onSendProgress: onSendProgress,
        onReceiveProgress: onReceiveProgress,
      );
      return APIResponse.fromJson(response.data);
    } catch (e) {
      return APIResponse.fromError(e);
    }
  }

  // DOWNLOAD METHOD
  Future<APIResponse> download(
    String url,
    String downloadPath, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onReceiveProgress,
  }) async {
    try {
      final Response response = await _dio.download(
        url,
        downloadPath,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
        onReceiveProgress: onReceiveProgress,
      );
      // Dio streams bytes to disk; response.data is null for downloads.
      // Treat any 2xx status as success instead of trying to parse a body.
      final statusCode = response.statusCode ?? 0;
      if (statusCode >= 200 && statusCode < 300) {
        return APIResponse(message: appL10n.downloadSuccessful, error: '');
      }
      return APIResponse(
        message: '',
        error: 'Download failed with status $statusCode',
      );
    } catch (e) {
      return APIResponse.fromError(e);
    }
  }
}
