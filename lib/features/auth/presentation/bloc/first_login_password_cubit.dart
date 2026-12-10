import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kfon_subscriber/core/util/preference_util.dart';
import 'package:kfon_subscriber/features/auth/domain/params/reset_password_params.dart';
import 'package:kfon_subscriber/features/auth/domain/params/verify_otp_params.dart';
import 'package:kfon_subscriber/features/auth/domain/repository/auth_repository.dart';
import 'package:kfon_subscriber/l10n/l10n_ext.dart';

enum FirstLoginPasswordStatus {
  idle,
  sendingOtp,
  otpSent,
  otpResent,
  verifying,
  otpVerified,
  resetting,
  success,
  failure,
}

class FirstLoginPasswordState extends Equatable {
  final FirstLoginPasswordStatus status;
  final String mobileNumber;

  /// OTP step done: the new-password form can be shown.
  final bool isOtpVerified;
  final String? errorMessage;

  const FirstLoginPasswordState({
    this.status = FirstLoginPasswordStatus.idle,
    this.mobileNumber = '',
    this.isOtpVerified = false,
    this.errorMessage,
  });

  FirstLoginPasswordState copyWith({
    required FirstLoginPasswordStatus status,
    String? mobileNumber,
    bool? isOtpVerified,
    String? errorMessage,
  }) {
    return FirstLoginPasswordState(
      status: status,
      mobileNumber: mobileNumber ?? this.mobileNumber,
      isOtpVerified: isOtpVerified ?? this.isOtpVerified,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [
    status,
    mobileNumber,
    isOtpVerified,
    errorMessage,
  ];
}

/// Mandatory first-login password change, same order as the web portal:
/// OTP first, then the new password.
///
/// `mobile/change-password` needs the old password, so this reuses the
/// forgot-password APIs instead: send OTP → verify OTP (gives a reset token)
/// → reset. Kept apart from `AuthBloc` so its states don't swap the app's
/// home screen.
class FirstLoginPasswordCubit extends Cubit<FirstLoginPasswordState> {
  FirstLoginPasswordCubit({required this.repository})
    : super(const FirstLoginPasswordState());

  final AuthRepository repository;

  /// Saved at OTP login with the "password change required" flag.
  String _username = '';
  String? _otpRefId;
  String? _resetToken;

  bool get _busy => switch (state.status) {
    FirstLoginPasswordStatus.sendingOtp ||
    FirstLoginPasswordStatus.verifying ||
    FirstLoginPasswordStatus.resetting => true,
    _ => false,
  };

  void _fail(String message) => emit(
    state.copyWith(
      status: FirstLoginPasswordStatus.failure,
      errorMessage: message,
    ),
  );

  /// Sends (or, with [isResend], resends) the confirmation OTP.
  Future<void> sendOtp({bool isResend = false}) async {
    if (_busy) return;
    emit(state.copyWith(status: FirstLoginPasswordStatus.sendingOtp));
    _username = await PreferenceUtils.getPasswordChangeUsername();
    if (isClosed) return;
    if (_username.isEmpty) {
      _fail(appL10n.yourSessionHasExpiredPleaseLogIn);
      return;
    }
    final result = await repository.sendForgotPasswordOtp(_username);
    if (isClosed) return;
    result.fold((failure) => _fail(failure.message), (otp) {
      _otpRefId = otp.otpRefId;
      emit(
        state.copyWith(
          status:
              isResend
                  ? FirstLoginPasswordStatus.otpResent
                  : FirstLoginPasswordStatus.otpSent,
          mobileNumber: otp.mobileNumber,
        ),
      );
    });
  }

  Future<void> verifyOtp(String otp) async {
    if (_busy) return;
    final otpRefId = _otpRefId;
    if (otpRefId == null) {
      _fail(appL10n.otpSessionExpiredPleaseRequestANew);
      return;
    }
    emit(state.copyWith(status: FirstLoginPasswordStatus.verifying));
    final result = await repository.verifyForgotPasswordOtp(
      VerifyOtpParams(otpRefId: otpRefId, otp: otp),
    );
    if (isClosed) return;
    result.fold((failure) => _fail(failure.message), (verified) {
      _resetToken = verified.otpRefId;
      _otpRefId = null;
      emit(
        state.copyWith(
          status: FirstLoginPasswordStatus.otpVerified,
          isOtpVerified: true,
        ),
      );
    });
  }

  Future<void> resetPassword({
    required String newPassword,
    required String confirmPassword,
  }) async {
    if (_busy) return;
    final resetToken = _resetToken;
    if (resetToken == null) {
      _fail(appL10n.verificationExpiredPleaseVerifyTheOtpAgain);
      return;
    }
    emit(state.copyWith(status: FirstLoginPasswordStatus.resetting));
    final result = await repository.resetForgotPassword(
      ResetPasswordParams(
        username: _username,
        newPassword: newPassword,
        confirmPassword: confirmPassword,
        token: resetToken,
      ),
    );
    if (isClosed) return;
    result.fold(
      (failure) => _fail(failure.message),
      (_) => emit(state.copyWith(status: FirstLoginPasswordStatus.success)),
    );
  }
}
