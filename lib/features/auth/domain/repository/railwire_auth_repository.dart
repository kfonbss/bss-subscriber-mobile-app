import 'package:dartz/dartz.dart';
import 'package:kfon_subscriber/core/constant/api_urls.dart';
import 'package:kfon_subscriber/core/error/failure.dart';
import 'package:kfon_subscriber/features/auth/domain/entity/railwire_user_entity.dart';

abstract class RailwireAuthRepository {
  /// With false, [login] saves the user itself and the OTP step is skipped.
  static const loginOtpEnabled = !ApiUrls.skipRailwireLoginOtp;

  /// Checks the password. With [loginOtpEnabled], the user is only saved once
  /// [verifyLoginOtp] succeeds; otherwise [login] saves it.
  Future<Either<Failure, RailwireUserEntity>> login({
    required String username,
    required String password,
  });

  /// Sends the login OTP and returns the mobile number it went to.
  Future<Either<Failure, String>> sendLoginOtp();

  /// The `current_otp` the last [sendLoginOtp] returned, or empty. Only for
  /// prefilling the OTP screen in debug builds.
  String get lastSentOtp;

  /// Sign in with OTP (no password), as in the old RailWire app: sends the
  /// login OTP to [mobile]. [verifyLoginOtp] then saves the user that
  /// `verifyotplogin` returns.
  Future<Either<Failure, String>> sendOtpLogin(String mobile);

  /// Verifies [otp] and saves the user: the one from the last successful
  /// [login], or after [sendOtpLogin] the one `verifyotplogin` returns.
  Future<Either<Failure, Unit>> verifyLoginOtp(String otp);
}
