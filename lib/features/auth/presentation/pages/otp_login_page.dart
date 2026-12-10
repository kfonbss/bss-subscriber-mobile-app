import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kfon_subscriber/core/constant/constant_colors.dart';
import 'package:kfon_subscriber/core/routes/app_routes.dart';
import 'package:kfon_subscriber/core/util/dialog_util.dart';
import 'package:kfon_subscriber/core/util/sizer.dart';
import 'package:kfon_subscriber/core/validator/validators.dart';
import 'package:kfon_subscriber/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:kfon_subscriber/features/auth/presentation/bloc/auth_event.dart';
import 'package:kfon_subscriber/features/auth/presentation/bloc/auth_state.dart';
import 'package:kfon_subscriber/features/auth/presentation/components/auth_header.dart';
import 'package:kfon_subscriber/features/auth/presentation/components/login_text_field.dart';
import 'package:kfon_subscriber/features/auth/presentation/components/website_pill.dart';
import 'package:kfon_subscriber/l10n/l10n_ext.dart';
import 'package:kfon_subscriber/shared/widgets/login_background.dart';
import 'package:kfon_subscriber/shared/widgets/white_button.dart';

/// Sign in with OTP (RailWire PHP circles), as in the old RailWire app:
/// registered mobile number -> `sendotplogin` -> OTP screen, which verifies
/// with `verifyotplogin` and logs in.
class OtpLoginPage extends StatefulWidget {
  const OtpLoginPage({super.key});

  @override
  State<OtpLoginPage> createState() => _OtpLoginPageState();
}

class _OtpLoginPageState extends State<OtpLoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _mobileController = TextEditingController();

  @override
  void dispose() {
    _mobileController.dispose();
    super.dispose();
  }

  void _sendOtp() {
    if (!_formKey.currentState!.validate()) return;
    context.read<AuthBloc>().add(
      OtpLoginRequested(mobile: _mobileController.text.trim()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.bssSubL10n;
    return AnnotatedRegion(
      value: SystemUiOverlayStyle(
        statusBarBrightness: Brightness.dark,
        statusBarColor: AppColor.kPrimaryColor,
      ),
      child: BlocListener<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is OtpLoginSent) {
            Navigator.pushNamed(
              context,
              AppRoutes.otpVerification,
              arguments: {'mobileNumber': state.mobileNumber},
            );
          } else if (state is OtpLoginFailed) {
            DialogUtil().showCustomSnackbar(
              context: context,
              content: state.errorMessage,
              isError: true,
            );
          }
        },
        child: Scaffold(
          backgroundColor: AppColor.kPrimaryColor,
          resizeToAvoidBottomInset: false,
          body: Stack(
            children: [
              LoginBackground(),
              Column(
                children: [
                  AuthHeader(
                    topSpacing: 104.5.h,
                    heading: l10n.signInWithOtp,
                    description: l10n.signInWithOtpDescription,
                  ),
                  Form(
                    key: _formKey,
                    child: Container(
                      margin: EdgeInsets.symmetric(horizontal: 24.w),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Padding(
                        // 48 field + 8 = 56 input area.
                        padding: EdgeInsets.symmetric(
                          horizontal: 14.w,
                          vertical: 4.h,
                        ),
                        child: LoginTextField(
                          hintText: l10n.enterMobileNumber,
                          textEditingController: _mobileController,
                          textInputType: TextInputType.phone,
                          maxLength: 10,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                          ],
                          validator: Validators.validateMobileNumber,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 60.h),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 24.w),
                    child: BlocBuilder<AuthBloc, AuthState>(
                      buildWhen:
                          (previous, current) =>
                              (previous is AuthLoading) !=
                              (current is AuthLoading),
                      builder: (context, state) {
                        return WhiteButton(
                          isLoading: state is AuthLoading,
                          label: l10n.sendOtp,
                          borderRadius: 10,
                          textColor: AppColor.kPrimaryColor,
                          onClicked: _sendOtp,
                        );
                      },
                    ),
                  ),
                ],
              ),
              const BottomWebsitePill(),
              Positioned(
                top: 50,
                child: BackButton(
                  color: Colors.white,
                  onPressed: () => Navigator.pop(context),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
