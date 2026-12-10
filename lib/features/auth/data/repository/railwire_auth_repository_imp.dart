import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:kfon_subscriber/core/constant/api_urls.dart';
import 'package:kfon_subscriber/core/error/failure.dart';
import 'package:kfon_subscriber/core/network/api_response.dart';
import 'package:kfon_subscriber/core/network/dio_client.dart';
import 'package:kfon_subscriber/core/util/preference_util.dart';
import 'package:kfon_subscriber/features/auth/data/model/login_req_params.dart';
import 'package:kfon_subscriber/features/auth/data/model/railwire_user_model.dart';
import 'package:kfon_subscriber/features/auth/domain/entity/railwire_user_entity.dart';
import 'package:kfon_subscriber/features/auth/domain/repository/railwire_auth_repository.dart';
import 'package:kfon_subscriber/l10n/l10n_ext.dart';
import 'package:kfon_subscriber/service_locator.dart';

class RailwireAuthRepositoryImp extends RailwireAuthRepository {
  /// The `userlogin` data, saved once the OTP is verified.
  Map<String, dynamic>? _pendingUser;

  /// The `mobileno` from `userlogin`, which the login OTP is sent to.
  String _otpMobile = '';

  String _lastSentOtp = '';

  @override
  String get lastSentOtp => _lastSentOtp;

  /// `verifyotplogin` needs the state `sendotplogin` reported for the number.
  String _otpStateCode = '';

  /// Sign in with OTP: no password login, so the user comes from
  /// `verifyotplogin`.
  bool _otpOnlyLogin = false;

  @override
  Future<Either<Failure, RailwireUserEntity>> login({
    required String username,
    required String password,
  }) async {
    _pendingUser = null;
    _otpOnlyLogin = false;
    _otpMobile = '';
    _lastSentOtp = '';
    try {
      final json = await sl<DioClient>().postRailwire(
        ApiUrls.railwireUserLoginURL,
        data:
            LoginRequestParams(userName: username, password: password).toMap(),
        sensitive: true,
      );

      return _data(json).fold(Left.new, (data) async {
        final user = RailwireUserModel.fromJson(data).toEntity();
        // Calls such as `lastrechhistory` need it, so a login without it
        // isn't saved.
        if (user.subscriberId.trim().isEmpty) {
          return Left(ServerFailure(appL10n.invalidResponse));
        }

        if (RailwireAuthRepository.loginOtpEnabled) {
          if (user.mobileNo.trim().isEmpty) {
            return Left(ValidationFailure(appL10n.noRegisteredMobileNumber));
          }
          _pendingUser = data;
          _otpMobile = user.mobileNo.trim();
        } else {
          await PreferenceUtils.setRailwireUser(jsonEncode(data));
        }
        return Right(user);
      });
    } catch (e) {
      return Left(APIResponse.fromError(e).failure);
    }
  }

  @override
  Future<Either<Failure, String>> sendOtpLogin(String mobile) {
    _pendingUser = null;
    _otpOnlyLogin = true;
    _otpMobile = mobile.trim();
    _lastSentOtp = '';
    return sendLoginOtp();
  }

  @override
  Future<Either<Failure, String>> sendLoginOtp() async {
    if (_pendingUser == null && !_otpOnlyLogin) return Left(_sessionExpired);
    try {
      final json = await sl<DioClient>().postRailwire(
        ApiUrls.railwireSendLoginOtpURL,
        data: {'mblno': _otpMobile},
      );
      return _data(json).fold(Left.new, (data) async {
        _lastSentOtp = data['current_otp']?.toString().trim() ?? '';
        // `verifyotplogin` needs `stcode` (e.g. ka.railwire.co.in); with
        // `state_code` (e.g. KA) it fails with "check given URL".
        final stcode = data['stcode']?.toString().trim() ?? '';
        final stateCode =
            stcode.isNotEmpty ? stcode : data['state_code']?.toString() ?? '';
        _otpStateCode =
            stateCode.isNotEmpty
                ? stateCode
                : await PreferenceUtils.getTenantId() ?? '';
        return Right(_otpMobile);
      });
    } catch (e) {
      return Left(APIResponse.fromError(e).failure);
    }
  }

  @override
  Future<Either<Failure, Unit>> verifyLoginOtp(String otp) async {
    final user = _pendingUser;
    if (user == null && !_otpOnlyLogin) return Left(_sessionExpired);
    try {
      final json = await sl<DioClient>().postRailwire(
        ApiUrls.railwireVerifyLoginOtpURL,
        data: {
          'eamil_or_mblno': _otpMobile,
          'stcode': _otpStateCode,
          'otp_number': otp,
        },
        sensitive: true,
      );
      return _data(json).fold(Left.new, (data) async {
        // Sign in with OTP: the user comes with the OTP check.
        final saved = user ?? _userIn(data);
        if (saved == null) return Left(ServerFailure(appL10n.invalidResponse));
        await PreferenceUtils.setRailwireUser(jsonEncode(saved));
        _pendingUser = null;
        _otpOnlyLogin = false;
        return const Right(unit);
      });
    } catch (e) {
      return Left(APIResponse.fromError(e).failure);
    }
  }

  /// The `userlogin`-shaped user in a `verifyotplogin` response: [data]
  /// itself or a map (or first list item) inside it, with a `subscriberid`.
  /// Calls such as `lastrechhistory` need that id, so without it: null.
  Map<String, dynamic>? _userIn(Map<String, dynamic> data) {
    bool hasId(Object? m) =>
        m is Map<String, dynamic> &&
        (m['subscriberid']?.toString().trim() ?? '').isNotEmpty;
    if (hasId(data)) return data;
    for (final value in data.values) {
      final item = value is List && value.isNotEmpty ? value.first : value;
      if (hasId(item)) return item as Map<String, dynamic>;
    }
    return null;
  }

  Failure get _sessionExpired =>
      AuthFailure(appL10n.yourSessionHasExpiredPleaseLogIn);

  /// The `data` of a `{STATUS, data: {status, Message}}` response.
  Either<Failure, Map<String, dynamic>> _data(Map<String, dynamic> json) {
    final data = json['data'];
    if (json['STATUS'] != true) return Left(_failure(json['msg']));
    if (data is! Map<String, dynamic>) {
      return Left(ServerFailure(appL10n.invalidResponse));
    }
    if (data['status'] != true) return Left(_failure(data['Message']));
    return Right(data);
  }

  Failure _failure(dynamic message) {
    final text = message?.toString() ?? '';
    return ServerFailure(text.isNotEmpty ? text : appL10n.somethingWentWrong);
  }
}
