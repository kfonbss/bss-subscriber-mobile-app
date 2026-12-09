import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:kfon_subscriber/core/constant/api_urls.dart';
import 'package:kfon_subscriber/core/constant/app_brand.dart';
import 'package:kfon_subscriber/core/constant/mis_constant.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:kfon_subscriber/core/rating/rating_prompt_coordinator.dart';
import 'package:kfon_subscriber/features/home/presentation/bloc/home_bloc.dart';
import 'package:kfon_subscriber/features/home/presentation/bloc/home_state.dart';
import 'package:kfon_subscriber/core/constant/constant_colors.dart';
import 'package:kfon_subscriber/features/home/presentation/components/callback_confirmation_sheet.dart';
import 'package:kfon_subscriber/features/home/presentation/pages/home_page.dart';
import 'package:kfon_subscriber/features/pages/chat_page.dart';
import 'package:kfon_subscriber/features/pages/faq/faq_page.dart';
import 'package:kfon_subscriber/features/profile/presentation/profile/pages/profile_page.dart';
import 'package:kfon_subscriber/features/self_care/presentation/pages/self_care_page.dart';
import 'package:kfon_subscriber/features/ticket/presentation/pages/create_ticket_page.dart';
import 'package:kfon_subscriber/l10n/l10n_ext.dart';
import 'package:kfon_subscriber/shared/widgets/common_bottom_sheet.dart';
import 'package:kfon_subscriber/shared/widgets/help_option_card.dart';
import 'package:kfon_subscriber/shared/widgets/railwire_help_contacts.dart';
import 'package:kfon_subscriber/shared/widgets/tabbar_material_widget.dart';
import 'package:kfon_subscriber/core/constant/app_assets.dart';
import 'package:kfon_subscriber/core/util/dialog_util.dart';
import 'package:kfon_subscriber/core/util/sizer.dart';
import 'package:kfon_subscriber/shared/widgets/primary_button.dart';
import 'package:kfon_subscriber/shared/widgets/secondary_button.dart';

/// [FloatingActionButtonLocation.centerDocked] lifted by [lift] pixels.
class _RaisedCenterDockedLocation extends FloatingActionButtonLocation {
  const _RaisedCenterDockedLocation(this.lift);

  final double lift;

  @override
  Offset getOffset(ScaffoldPrelayoutGeometry geometry) {
    final docked = FloatingActionButtonLocation.centerDocked.getOffset(
      geometry,
    );
    return Offset(docked.dx, docked.dy - lift);
  }
}

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  static const homeTab = 0;
  static const selfCareTab = 1;

  /// Switches the bottom-nav tab from a screen inside [MainPage].
  static void openTab(BuildContext context, int index) =>
      context.findAncestorStateOfType<_MainPageState>()?._selectTab(index);

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  final _currentIndex = ValueNotifier<int>(0);

  // Double-back-to-exit (Home tab only).
  static const _exitWindow = Duration(seconds: 2);
  DateTime? _lastBackPress;

  void _onHomeBack() {
    final now = DateTime.now();
    final last = _lastBackPress;
    if (last != null && now.difference(last) <= _exitWindow) {
      SystemNavigator.pop();
      return;
    }
    _lastBackPress = now;
    DialogUtil().showCustomSnackbar(
      context: context,
      content: context.bssSubL10n.pressBackAgainToExit,
      duration: _exitWindow,
    );
  }

  void _selectTab(int i) {
    _currentIndex.value = i;
    // Returning to Home is a calm point to ask for feedback.
    if (i == 0) {
      RatingPromptCoordinator.maybeShow(
        context,
        isBusy: () => context.read<HomeBloc>().state is HomeLoading,
      );
    }
  }

  static const _pages = <Widget>[
    HomePage(),
    SelfCarePage(),
    FaqPage(),
    ProfilePage(),
  ];

  // ── Static decorations ────────────────────────────────────────────────────
  static const _homeIndicatorDecoration = BoxDecoration(
    color: AppColor.kNearBlack,
    borderRadius: BorderRadius.all(Radius.circular(100)),
  );

  static get _buttonLabelStyle => TextStyle(
    color: AppColor.kPrimaryColor,
    fontSize: 14,
    fontWeight: FontWeight.w600,
    height: 1.3,
    fontFamily: 'GeneralSans',
  );
  static const _filledButtonLabelStyle = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    height: 1.3,
    fontFamily: 'GeneralSans',
  );
  static const _callbackTitleStyle = TextStyle(
    color: AppColor.kNearBlack,
    fontSize: 18,
    fontWeight: FontWeight.w600,
    height: 1.4,
  );
  static const _callbackBodyStyle = TextStyle(
    color: AppColor.kTextSecondaryDark,
    fontSize: 14,
    fontWeight: FontWeight.w500,
    height: 1.6,
  );

  @override
  void dispose() {
    _currentIndex.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<int>(
      valueListenable: _currentIndex,
      // System back never leaves MainPage directly: on other tabs it returns
      // to Home; on Home it runs double-back-to-exit.
      builder:
          (_, index, child) => PopScope(
            canPop: false,
            onPopInvokedWithResult: (didPop, _) {
              if (didPop) return;
              if (index == MainPage.homeTab) {
                _onHomeBack();
              } else {
                _selectTab(MainPage.homeTab);
              }
            },
            child: child!,
          ),
      child: _buildScaffold(context),
    );
  }

  Widget _buildScaffold(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.kMainBackgroundColor,
      bottomNavigationBar: ValueListenableBuilder<int>(
        valueListenable: _currentIndex,
        builder:
            (_, index, __) => TabBarMaterialWidget(
              selectedIndex: index,
              onChangedTab: _selectTab,
            ),
      ),
      floatingActionButton: DecoratedBox(
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: AppColor.kTealOverlay,
              blurRadius: 8.721,
              offset: Offset(0, 6.977),
            ),
          ],
        ),
        child: FloatingActionButton(
          shape: const CircleBorder(),
          backgroundColor: AppColor.kPrimaryColor,
          elevation: 0,
          focusElevation: 0,
          hoverElevation: 0,
          highlightElevation: 0,
          onPressed: () => _showHelpOptions(context),
          child: SvgPicture.asset(AppAssets.helpdesk, width: 28, height: 28),
        ),
      ),
      floatingActionButtonLocation: const _RaisedCenterDockedLocation(9),
      body: ValueListenableBuilder<int>(
        valueListenable: _currentIndex,
        builder: (_, index, __) => IndexedStack(index: index, children: _pages),
      ),
    );
  }

  void _showHelpOptions(BuildContext context) {
    // Background, top radius, drag handle and bottom safe area come from
    // showAppModalBottomSheet.
    showAppModalBottomSheet<void>(
      context: context,
      builder: (BuildContext sheetContext) {
        final sheet = Container(
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Title and Subtitle — inlined; no redundant Column wrapper
              Text(
                context.bssSubL10n.needHelp,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColor.kTextSecondaryDark,
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w600,
                  height: 1.3,
                  fontFamily: 'GeneralSans',
                ),
              ),
              SizedBox(height: 4.h),
              Text(
                context.bssSubL10n.hereToAssistAnytime,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColor.kDarkBlue,
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w500,
                  height: 20.h / 13.h,
                  fontFamily: 'GeneralSans',
                ),
              ),
              // RailWire has no chat or callback, so it skips these three.
              if (!ApiUrls.isRailwire) ...[
                SizedBox(height: 30.h),
                // Three Action Buttons
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: HelpOptionCard(
                        icon: AppAssets.chat,
                        label: context.bssSubL10n.chatWithUs,
                        containerWidth: 98.w,
                        onTap: () {
                          Navigator.pop(sheetContext);
                          _gotoChatPage(context.bssSubL10n.chatWithUs);
                        },
                      ),
                    ),
                    SizedBox(width: 20.w),
                    Flexible(
                      child: HelpOptionCard(
                        icon: AppAssets.chatWithAi,
                        label: context.bssSubL10n.chatwithAI,
                        containerWidth: 99.w,
                        onTap: () {
                          Navigator.pop(sheetContext);
                          _gotoChatPage(context.bssSubL10n.chatwithAI);
                        },
                      ),
                    ),
                    SizedBox(width: 20.w),
                    Flexible(
                      child: HelpOptionCard(
                        icon: AppAssets.callback,
                        label: context.bssSubL10n.callBack,
                        containerWidth: 98.w,
                        onTap: () {
                          Navigator.pop(sheetContext);
                          showCallbackConfirmation(context);
                        },
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 24.h),
              ] else
                SizedBox(height: 24.h),
              // Create Ticket Button (Outlined)
              SecondaryButton(
                label: context.bssSubL10n.createTicket,
                borderRadius: 10,
                height: 52.h,
                backgroundColor: Colors.white,
                borderColor: AppColor.kPrimaryColor,
                foregroundColor: AppColor.kPrimaryColor,
                textStyle: _buttonLabelStyle,
                onClicked: () {
                  Navigator.pop(sheetContext);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const CreateTicketPage(),
                    ),
                  );
                },
              ),
              SizedBox(height: 13.h),
              // RailWire: the toll-free line (as in the old app), then the
              // Appellate Authority for escalations.
              if (ApiUrls.isRailwire) ...[
                PrimaryButton(
                  label:
                      '${context.bssSubL10n.railwireCallTollFree} · '
                      '${RailwireContacts.tollFreeDisplay}',
                  isLoading: false,
                  borderRadius: 10,
                  height: 52.h,
                  textStyle: _filledButtonLabelStyle,
                  onClicked: () {
                    Navigator.pop(sheetContext);
                    RailwireContacts.call(RailwireContacts.tollFree);
                  },
                ),
                SizedBox(height: 20.h),
                RailwireAppellateContacts(
                  onOpen: () => Navigator.pop(sheetContext),
                ),
              ] else
                // Talk to our Agent Button (Filled)
                PrimaryButton(
                  label: context.bssSubL10n.talkToOurAgent,
                  isLoading: false,
                  borderRadius: 10,
                  height: 52.h,
                  textStyle: _filledButtonLabelStyle,
                  onClicked: () async {
                    Navigator.pop(sheetContext);
                    final phoneNumber = AppBrand.isRailWire
                        ? MisConstant.kRailWireTalkAgent
                        : MisConstant.kKfonTalkAgent;
                    final uri = Uri(scheme: 'tel', path: phoneNumber);
                    if (await canLaunchUrl(uri)) {
                      await launchUrl(uri, mode: LaunchMode.externalApplication);
                    }
                  },
                ),
            ],
          ),
        );
        // RailWire's sheet is taller, so it scrolls on small screens.
        return ApiUrls.isRailwire
            ? SingleChildScrollView(child: sheet)
            : sheet;
      },
    );
  }

  void _gotoChatPage(String heading) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (context) => ChatPage(pageHeading: heading)),
    );
  }

}
