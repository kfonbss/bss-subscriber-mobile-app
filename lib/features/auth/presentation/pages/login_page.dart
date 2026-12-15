import 'package:kfon_subscriber/features/auth/presentation/components/website_pill.dart';
import 'package:kfon_subscriber/core/constant/app_brand.dart';
import 'package:kfon_subscriber/shared/widgets/common_text_button.dart';
import 'package:kfon_subscriber/shared/widgets/secondary_button.dart';
import 'package:kfon_subscriber/core/constant/api_urls.dart';
import 'package:kfon_subscriber/core/routes/app_routes.dart';
import 'package:kfon_subscriber/core/constant/app_styles.dart';
import 'package:kfon_subscriber/core/util/preference_util.dart';
import 'package:kfon_subscriber/core/util/railwire_new_api.dart';
import 'package:kfon_subscriber/core/validator/validators.dart';
import 'package:kfon_subscriber/features/auth/domain/entity/tenant_entity.dart';
import 'package:kfon_subscriber/features/auth/presentation/components/circle_dropdown.dart';
import 'package:kfon_subscriber/features/auth/presentation/pages/otp_login_page.dart';
import 'package:kfon_subscriber/features/auth/presentation/components/remember_me.dart';
import 'package:kfon_subscriber/shared/widgets/login_background.dart';
import 'package:kfon_subscriber/shared/widgets/shimmer/shimmer_box.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kfon_subscriber/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:kfon_subscriber/features/auth/presentation/bloc/auth_event.dart';
import 'package:kfon_subscriber/features/auth/presentation/bloc/auth_state.dart';
import 'package:kfon_subscriber/core/constant/constant_colors.dart';
import 'package:kfon_subscriber/features/auth/presentation/components/auth_header.dart';
import 'package:kfon_subscriber/features/auth/presentation/components/login_text_field.dart';
import 'package:kfon_subscriber/shared/widgets/login_password_text_field.dart';
import 'package:kfon_subscriber/shared/widgets/white_button.dart';
import 'package:kfon_subscriber/core/util/dialog_util.dart';
import 'package:kfon_subscriber/core/util/sizer.dart';
import 'package:kfon_subscriber/l10n/l10n_ext.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _usernameTextFieldController = TextEditingController();
  final _passwordTextFieldController = TextEditingController();
  final DialogUtil _dialogUtil = DialogUtil();
  String tenantName = '';
  String tenantId = '';
  bool rememberMe = false;

  /// What was typed for each circle (by code) while on this screen, so
  /// switching back to a circle brings its username and password back.
  final _credentialsByCircle = <String, ({String username, String password})>{};

  @override
  void initState() {
    super.initState();
    context.read<AuthBloc>().add(LoadSelectedTenant());
    _loadSavedCredentials();
  }

  Future<void> _loadSavedCredentials() async {
    final username = await PreferenceUtils.getUsername();
    final password = await PreferenceUtils.getPassword();
    if (username != null && password != null) rememberMe = true;
    if (mounted) {
      _usernameTextFieldController.text = username ?? '';
      _passwordTextFieldController.text = password ?? '';
    }
  }

  @override
  void dispose() {
    _usernameTextFieldController.dispose();
    _passwordTextFieldController.dispose(); 
    super.dispose();
  }

  /// RailWire chooses its circle here (no circle screen at launch); the
  /// dropdown saves and applies it as soon as it's picked, so Forgot password
  /// and the login itself use the right API.
  void _onCircleChanged(TenantEntity tenant) {
    // A different circle: credentials typed for the old one must not be
    // reused, so keep them aside (tenantId still holds the old circle here)
    // and show what was typed for the new one, if anything. reset() first,
    // as it restores each field's last-built text.
    if (tenant.code != tenantId) {
      _credentialsByCircle[tenantId] = (
        username: _usernameTextFieldController.text,
        password: _passwordTextFieldController.text,
      );
      final saved = _credentialsByCircle[tenant.code];
      _formKey.currentState?.reset();
      _usernameTextFieldController.text = saved?.username ?? '';
      _passwordTextFieldController.text = saved?.password ?? '';
    }
    context.read<AuthBloc>().add(LoadSelectedTenant());
    // Lakshadweep has its own primary colour.
    setState(() {});
  }

  /// Sign in with OTP (mobile number -> OTP), as in the old RailWire app.
  void _signInWithOtp() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const OtpLoginPage()),
    );
  }

  void _doLogin() {
    if (!AppBrand.isKfon && tenantId.isEmpty) {
      _dialogUtil.showCustomSnackbar(
        context: context,
        content: context.bssSubL10n.selectStateToContinue,
        isError: true,
      );
      return;
    }
    if (!_formKey.currentState!.validate()) {
      return;
    }

    String username = _usernameTextFieldController.text.trim();
    String password = _passwordTextFieldController.text.trim();
    context.read<AuthBloc>().add(
      LoginRequested(
        username: username,
        password: password,
        tenantId: AppBrand.isKfon ? AppBrand.kfonTenantId : tenantId,
        rememberMe: rememberMe,
      ),
    );
  }

  Future<void> _openEnquiryForms() async {
    await launchUrl(
      Uri.parse(ApiUrls.enquiryFormsWebURL),
      mode: LaunchMode.externalApplication,
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion(
      value: SystemUiOverlayStyle(
        statusBarBrightness: Brightness.dark,
        statusBarColor: AppColor.kPrimaryColor,
      ),
      child: BlocListener<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is LoginFailure) {
            _dialogUtil.showCustomSnackbar(
              context: context,
              content: state.errorMessage,
              isError: true,
            );
          } else if (state is RailwireLoginSuccess) {
            Navigator.pushReplacementNamed(context, AppRoutes.mainPage);
          } else if (state is LoginSuccess) {
            Navigator.pushReplacementNamed(
              context,
              AppRoutes.otpVerification,
              arguments: {
                'mobileNumber': state.user.mobile,
                'token': state.user.loginSessionToken,
              },
            );
          }
        },
        child: Scaffold(
          backgroundColor: AppColor.kPrimaryColor,
          resizeToAvoidBottomInset: false,
          body: Stack(
            children: [
              Positioned.fill(child: LoginBackground()),
              // Bottom-only SafeArea on the foreground so the LNP / website
              // buttons clear the system navigation bar; the background
              // above stays full-bleed.
              SafeArea(
                top: false,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      // Scrolls instead of overflowing on short screens.
                      child: SingleChildScrollView(
                        child: Column(
                          children: [
                            AuthHeader(
                              description: '',
                              topSpacing: 74.h,
                              bottomSpacing: 24.h,
                            ),
                            // KFON has one fixed tenant: no circle card.
                            if (!AppBrand.isKfon)
                              Padding(
                                padding: EdgeInsets.fromLTRB(
                                  24.w,
                                  0,
                                  24.w,
                                  24.h,
                                ),
                                child: BlocBuilder<AuthBloc, AuthState>(
                                  buildWhen:
                                      (previous, current) =>
                                          current is LoadSelectedTenantSuccess,
                                  builder: (context, state) {
                                    if (state is LoadSelectedTenantSuccess) {
                                      tenantName = state.tenantName;
                                      tenantId = state.tenantId;
                                      return CircleDropdown(
                                        circleName: tenantName,
                                        onChanged: _onCircleChanged,
                                      );
                                    }
                                    return ShimmerBox(
                                      width: double.infinity,
                                      height: 60.h,
                                    );
                                  },
                                ),
                              ),
                            Form(
                              key: _formKey,
                              child: Container(
                                margin: EdgeInsets.symmetric(
                                  horizontal: 24.w, // Proportional scaling
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  boxShadow: AppStyles.boxShadowForWhite,
                                  borderRadius: BorderRadius.circular(10.0),
                                ),
                                child: Column(
                                  children: [
                                    Padding(
                                      padding: EdgeInsets.symmetric(
                                        horizontal:
                                            14.w, // Proportional scaling
                                        vertical: 4.h, // 48 field + 8 = 56 row
                                      ),
                                      child: LoginTextField(
                                        hintText:
                                            context.bssSubL10n.enterUsername,
                                        textEditingController:
                                            _usernameTextFieldController,
                                        textInputType: TextInputType.text,
                                        textCapitalization:
                                            TextCapitalization.none,
                                        validator:
                                            (v) => Validators.validateRequired(
                                              v,
                                              fieldName:
                                                  context.bssSubL10n.username,
                                            ),
                                      ),
                                    ),
                                    Divider(
                                      color: AppColor.kFieldBorder,
                                      thickness: 1,
                                      height: 1.h,
                                    ),
                                    Padding(
                                      padding: EdgeInsets.only(
                                        left: 14.w, // Proportional scaling
                                        top: 4.h,
                                        bottom: 4.h,
                                      ),
                                      child: LoginPasswordTextField(
                                        textEditingController:
                                            _passwordTextFieldController,
                                        hintText:
                                            context.bssSubL10n.enterPassword,
                                        validator: Validators.validatePassword,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.fromLTRB(
                                24.w,
                                16.h,
                                24.w,
                                28.h,
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: RememberMe(
                                      onChanged: (value) => rememberMe = value,
                                    ),
                                  ),
                                  CommonTextButton(
                                    label: context.bssSubL10n.forgotPassword,
                                    onPressed: () async {
                                      if (RailwireNewApi.blocked(context)) {
                                        return;
                                      }
                                      await Navigator.pushNamed(
                                        context,
                                        AppRoutes.forgotPassword,
                                      );
                                      // Back from Forgot password: make the
                                      // subscriber enter the details again.
                                      // reset() first: it restores each
                                      // field's last-built text, so clearing
                                      // after it is what leaves them empty.
                                      if (!mounted) return;
                                      _formKey.currentState?.reset();
                                      _usernameTextFieldController.clear();
                                      _passwordTextFieldController.clear();
                                    },
                                    textStyle: TextStyle(
                                      fontSize: 14.0.sp,
                                      fontWeight: FontWeight.w500,
                                      color: Colors.white,
                                      fontFamily: 'GeneralSans',
                                      height: 1.30.h,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: 24.w, // Proportional scaling
                              ),
                              child: BlocBuilder<AuthBloc, AuthState>(
                                builder: (context, state) {
                                  return WhiteButton(
                                    isLoading: state is AuthLoading,
                                    label: context.bssSubL10n.signIn,
                                    borderRadius: 10,
                                    textColor: AppColor.kPrimaryColor,
                                    onClicked: () => _doLogin(),
                                    //Navigator.pushNamed(context, AppRoutes.mainPage),
                                  );
                                },
                              ),
                            ),
                            // RailWire PHP circles only, as in the old
                            // RailWire app: Lakshadweep (Java API) and KFON
                            // have no OTP-only login.
                            if (ApiUrls.isRailwire)
                              Padding(
                                padding: EdgeInsets.only(top: 16.h),
                                child: CommonTextButton(
                                  label: context.bssSubL10n.signInWithOtp,
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 16.w,
                                    vertical: 8.h,
                                  ),
                                  onPressed: _signInWithOtp,
                                  textStyle: TextStyle(
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                    fontFamily: 'GeneralSans',
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.fromLTRB(24.w, 0.h, 24.w, 30.h),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          SecondaryButton(
                            label:
                                AppBrand.isKfon
                                    ? context.bssSubL10n.lnpEnquiry
                                    : context.bssSubL10n.enquiryForms,
                            borderRadius: 10,
                            backgroundColor: AppColor.kPrimaryColor,
                            borderColor: Colors.white,
                            foregroundColor: Colors.white,
                            padding: EdgeInsets.symmetric(
                              vertical: Sizer.isTablet ? 18.0 : 17.0,
                              horizontal: Sizer.isTablet ? 30.0 : 28.0,
                            ),
                            onClicked:
                                AppBrand.isKfon ? () {} : _openEnquiryForms,
                            textStyle: TextStyle(
                              fontSize: Sizer.isTablet ? 15.0.sp : 14.0.sp,
                              fontWeight: FontWeight.w600,
                              fontFamily: 'GeneralSans',
                              height: 1.30.h,
                            ),
                          ),
                          if (AppBrand.isKfon) ...[
                            SizedBox(height: 11.h),
                            const WebsitePill(),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
