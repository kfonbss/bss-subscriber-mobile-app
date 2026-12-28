// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'bss_sub_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class BssSubLocalizationsEn extends BssSubLocalizations {
  BssSubLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String otpSentMessage(Object mobileNumber) {
    return 'We have sent you 6 digits verification code to \n $mobileNumber';
  }

  @override
  String get areYouSureLogout => 'Are you sure you want to logout?';

  @override
  String get willReturnToLoginScreen =>
      'This will return you to the log in screen.';

  @override
  String get downloadPdf => 'Download PDF';

  @override
  String get close => 'Close';

  @override
  String get stayConnectedAlways => 'Stay Connected, Always';

  @override
  String experienceLightningFast(String appName) {
    return 'Experience lightning-fast internet with $appName\'s reliable fiber network, keeping you online anytime, anywhere.';
  }

  @override
  String get bridgingDigitalDivide => 'Bridging the Digital Divide';

  @override
  String appEmpowersCitizen(String appName) {
    return '$appName empowers every citizen with affordable internet, supporting education, business, and government services.';
  }

  @override
  String get internetWorksForYou => 'Internet That Works for You';

  @override
  String get enjoyHighSpeed =>
      'Enjoy high-speed, secure, and cost-effective internet designed for every household and business.';

  @override
  String welcomeText(Object name) {
    return 'Welcome to $name';
  }

  @override
  String get enterUsername => 'Enter Your Username';

  @override
  String get enterPassword => 'Enter Your Password';

  @override
  String get forgotPassword => 'Forgot Password?';

  @override
  String get signIn => 'Sign In';

  @override
  String get signInWithOtp => 'Sign in with OTP';

  @override
  String get signInWithOtpDescription =>
      'Enter your registered mobile number to receive an OTP';

  @override
  String get sendOtp => 'Send OTP';

  @override
  String get selectSubjectKey => 'Select Subject';

  @override
  String resolvedIn(String time) {
    return 'Resolved in $time';
  }

  @override
  String get selectPriorityKey => 'Select Priority';

  @override
  String get priority => 'Priority';

  @override
  String get ticketCategory => 'Ticket Category';

  @override
  String get fileSizeMustBeLess => 'File size must be less than 5MB';

  @override
  String get pleaseAttachDocument => 'Please attach at least one document';

  @override
  String get attachments => 'Attachments';

  @override
  String get ticketFileInstructions =>
      '*Please upload files in the following format :\nGIF, JPG, JPEG, PNG, PDF, MP4. The maximum allowed file\nsize is 5MB.';

  @override
  String get selectCategory => 'Select category';

  @override
  String get open => 'Open';

  @override
  String get progress => 'Progress';

  @override
  String get closed => 'Closed';

  @override
  String get enquiryForms => 'Enquiry Forms';

  @override
  String get kerlaInternetWebsite => 'www.kerlainternet.com';

  @override
  String get forgotPasswordDescription =>
      'Don\'t worry! Enter your registered username to reset your password.';

  @override
  String get ticketIdCopied => 'Ticket ID copied to clipboard';

  @override
  String get getOtp => 'Get OTP';

  @override
  String get passwordUpdatedSuccessfully => 'Password updated successfully';

  @override
  String get passwordChangedLoginAgain =>
      'Password updated successfully. Please log in with your new password.';

  @override
  String get enterNewPassword => 'Enter New Password';

  @override
  String get enterConfirmPassword => 'Enter Confirm Password';

  @override
  String get resetPassword => 'Reset Password';

  @override
  String get otpResentSuccessfully => 'OTP resent successfully';

  @override
  String get verifyYourAccount => 'Verify Your Account';

  @override
  String weHaveSentOtpTo(String mobileNumber) {
    return 'We have sent you 6 digits verification code to $mobileNumber';
  }

  @override
  String get yourTicketHasBeenCreated =>
      'Your ticket has been created successfully!';

  @override
  String get ourSupportTeamWillGetBack =>
      'Our support team will get back to you shortly';

  @override
  String get success => 'Success  🎉';

  @override
  String get filter => 'Filter';

  @override
  String get verifyNow => 'Verify Now';

  @override
  String get resendOtp => 'Resend OTP';

  @override
  String get all => 'All';

  @override
  String get attachment => 'Attachment';

  @override
  String get recharge => 'Recharge';

  @override
  String get walletBalance => 'Wallet Balance';

  @override
  String updatedDate(String date) {
    return 'Updated $date';
  }

  @override
  String get topUp => 'Top up';

  @override
  String activeUntilDate(String date) {
    return 'Active until $date';
  }

  @override
  String daysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days Days left',
      one: '1 Day left',
    );
    return '$_temp0';
  }

  @override
  String get planExpired => 'Expired';

  @override
  String get planExpiresToday => 'Expires today';

  @override
  String expiredOnDate(String date) {
    return 'Expired on $date';
  }

  @override
  String get amount => 'Amount';

  @override
  String get speed => 'Speed';

  @override
  String get fpu => 'FPU';

  @override
  String get usage => 'Usage';

  @override
  String packsActive(String count) {
    return '$count Pack Active';
  }

  @override
  String get viewUsage => 'View Usage';

  @override
  String get transactions => 'Transactions';

  @override
  String get invoice => 'Invoice';

  @override
  String get planChange => 'Plan Change';

  @override
  String get seeAll => 'See all';

  @override
  String get data => 'Data';

  @override
  String get validity => 'Validity';

  @override
  String get choosePlan => 'Choose Plan';

  @override
  String get fiberToHome => 'Fiber to Home\n(FTTH)';

  @override
  String get internetLeasedLine => 'Internet Leased\nline (IIL)';

  @override
  String get darkFiber => 'Dark Fiber for\nLeased (DFL)';

  @override
  String get coLocation => 'Co-Location';

  @override
  String get wifiServices => 'WiFi Services';

  @override
  String get ott => 'Over-the-Top\n(OTT)';

  @override
  String get servicesOffered => 'Services Offered';

  @override
  String get activePackageTitle => 'Active Package';

  @override
  String get activeAddOns => 'Active Add-ons';

  @override
  String addonServiceTitle(String serviceTypeName, String amount) {
    return '+$serviceTypeName   $amount';
  }

  @override
  String get activeStatus => 'Active';

  @override
  String get inactiveStatus => 'Inactive';

  @override
  String get sessionInformation => 'Session Information';

  @override
  String get startTime => 'Start Time';

  @override
  String get endTime => 'End Time';

  @override
  String get ongoing => 'Ongoing';

  @override
  String get duration => 'Duration';

  @override
  String get dataUsage => 'Data Usage';

  @override
  String get upload => 'Upload';

  @override
  String get download => 'Download';

  @override
  String get total => 'Total';

  @override
  String valueInMb(String value) {
    return '$value MB';
  }

  @override
  String get networkDetails => 'Network Details';

  @override
  String get mac => 'MAC';

  @override
  String get framedIp => 'Framed-IP';

  @override
  String get framedIpv6Prefix => 'Framed-IPv6 Prefix';

  @override
  String get framedIpv6Delegated => 'Framed-IPv6 Delegated';

  @override
  String get weekly => 'Weekly';

  @override
  String get day => 'Day';

  @override
  String get week => 'Week';

  @override
  String get month => 'Month';

  @override
  String valueInGb(String value) {
    return '$value GB';
  }

  @override
  String get sessionHistory => 'Session History';

  @override
  String durationValue(String duration) {
    return 'Duration : $duration';
  }

  @override
  String totalValueMb(String totalMb) {
    return 'Total : $totalMb MB';
  }

  @override
  String get somethingWentWrong => 'Something went wrong';

  @override
  String get retry => 'Retry';

  @override
  String get restartModem => 'Restart Modem';

  @override
  String get noDataFound => 'No Data Found';

  @override
  String get modemRestartedSuccessfully => 'Modem Restarted Successfully!';

  @override
  String get modemRestartedDescription =>
      'Your modem has been restarted. Connection restored and ready to use.';

  @override
  String get ok => 'Ok';

  @override
  String get restartFailed => 'Restart Failed';

  @override
  String get restartFailedDescription =>
      'We couldn\'t restart your modem. Please try again or contact support.';

  @override
  String get cancel => 'Cancel';

  @override
  String get restartYourModem => 'Restart Your Modem';

  @override
  String get restartYourModemDescription =>
      'Restarting your modem helps fix connection issues and improve performance.\nThis will take about 2-3 minutes.';

  @override
  String get restartNow => 'Restart Now';

  @override
  String get restartingModem => 'Restarting Modem';

  @override
  String get restartingModemDescription =>
      'Restarting your modem... please wait.';

  @override
  String get restartingDots => 'Restarting.....';

  @override
  String get rechargeSuccess => 'Recharge Success';

  @override
  String get lastPaid => 'Last Paid';

  @override
  String get rechargeCountLabel => 'Recharge Count';

  @override
  String rechargeCountTimes(String count) {
    return '$count Times';
  }

  @override
  String get lastPlan => 'Last Plan';

  @override
  String get topupTo => 'Topup To';

  @override
  String get topupAmount => 'Topup Amount';

  @override
  String get accountBalance => 'Account Balance';

  @override
  String get topupMessage => 'Topup Message';

  @override
  String get no => 'No';

  @override
  String get yes => 'Yes';

  @override
  String get rechargeCompletedSuccessfully =>
      'Your recharge has been completed Successfully';

  @override
  String get transactionDetailsTitle => 'Transaction Details';

  @override
  String get orderTime => 'Order Time';

  @override
  String get orderAmount => 'Order Amount';

  @override
  String appReference(String appName) {
    return '$appName Reference';
  }

  @override
  String appStatus(String appName) {
    return '$appName Status';
  }

  @override
  String get txnReference => 'Txn. Reference';

  @override
  String get responseMessage => 'Response Message   ';

  @override
  String get paymentGateway => 'Payment Gateway';

  @override
  String get closeButton => 'Close';

  @override
  String get noTransactionsFound => 'No transactions found';

  @override
  String transactionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transactions',
      one: '1 transaction',
    );
    return '$_temp0';
  }

  @override
  String appNo(String appName) {
    return '$appName No';
  }

  @override
  String get package => 'Package';

  @override
  String get expireDate => 'Expire Date';

  @override
  String get status => 'Status';

  @override
  String get paidOn => 'Paid On';

  @override
  String get paidBy => 'Paid By';

  @override
  String get downloadInvoice => 'Download Invoice';

  @override
  String get faqs => 'FAQs';

  @override
  String get faqSectionAccount => 'Account';

  @override
  String get faqSectionPayments => 'Payments';

  @override
  String get faqAccountQ1 => 'How can I pay my bill online?';

  @override
  String get faqAccountA1 =>
      'Go to \"Wallet / Payments\" → Choose payment method → Proceed to Pay.';

  @override
  String get faqAccountQ2 => 'What payment modes are accepted?';

  @override
  String get faqAccountA2 =>
      'We accept various payment methods including credit cards, debit cards, UPI, and net banking.';

  @override
  String get faqAccountQ3 => 'My internet speed is slow. What should I do?';

  @override
  String get faqAccountA3 =>
      'Please check your connection, restart your router, or contact our support team for assistance.';

  @override
  String get faqPaymentsQ1 => 'How can I pay my bill online?';

  @override
  String get faqPaymentsA1 =>
      'Go to \"Wallet / Payments\" → Choose payment method → Proceed to Pay.';

  @override
  String get faqPaymentsQ2 => 'What payment modes are accepted?';

  @override
  String get faqPaymentsA2 =>
      'We accept various payment methods including credit cards, debit cards, UPI, and net banking.';

  @override
  String get faqPaymentsQ3 => 'My internet speed is slow. What should I do?';

  @override
  String get faqPaymentsA3 =>
      'Please check your connection, restart your router, or contact our support team for assistance.';

  @override
  String get notification => 'Notification';

  @override
  String get promoAndOffer => 'Promo & Offer';

  @override
  String get recently => 'Recently';

  @override
  String get yesterday => 'Yesterday';

  @override
  String get clearAll => 'Clear All';

  @override
  String get accountVerification => 'Account Verification';

  @override
  String get accountVerificationMessage =>
      'Please verify your account to gift an package to your friend.';

  @override
  String get bestDealTitle => 'Best Deal Unlimited Call! 🥰';

  @override
  String get bestDealMessage =>
      'Don\'t miss out on this incredible deal! We\'re excited to offer you unlimited calling to any operator, 24 hours a day. That\'s right, you can chat with your loved ones or colleagues anytime you want without worrying about time or cost limitations.';

  @override
  String get getItNow => 'Get it Now';

  @override
  String get chatWithUs => 'Chat with Us';

  @override
  String get chatwithAI => 'Chat with AI';

  @override
  String aboutBrand(Object brandName) {
    return 'About $brandName';
  }

  @override
  String get notifications => 'Notifications';

  @override
  String get youDontHaveAnyNotificationsYet =>
      'You don\'t have any notifications yet.';

  @override
  String get appInformation => 'App Information';

  @override
  String get appVersion => 'App Version';

  @override
  String get copyright => 'Copyright';

  @override
  String get legal => 'Legal';

  @override
  String get termsOfService => 'Terms of Service';

  @override
  String get privacyPolicy => 'Privacy Policy';

  @override
  String get support => 'Support';

  @override
  String get contactUs => 'Contact Us';

  @override
  String get aboutApp => 'About App';

  @override
  String get appDescription =>
      'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting';

  @override
  String get mission => 'Mission';

  @override
  String get missionDescription =>
      'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting';

  @override
  String get achievements => 'Achievements';

  @override
  String get achievementsDescription =>
      'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting';

  @override
  String get appUpdateCheck => 'App Update Check';

  @override
  String get currentVersion => 'Current Version';

  @override
  String get updateStatus => 'Update Status';

  @override
  String get upToDate => 'Up to Date';

  @override
  String get noNewUpdatesAvailable => 'No new updates available';

  @override
  String get appIsUpToDateMessage =>
      'Your app is up to date. We will notify you when a new version is avaliable.';

  @override
  String get checkForUpdate => 'Check For Update';

  @override
  String versionLabel(String version) {
    return 'Version $version';
  }

  @override
  String get securitySettings => 'Security Settings';

  @override
  String get changeYourPassword => 'Change Your Password';

  @override
  String get otpVerifiedSuccessfully => 'OTP verified successfully';

  @override
  String get verifyOtp => 'Verify OTP';

  @override
  String get mandatoryPasswordChangeDescription =>
      'For your security, please change your password before continuing.';

  @override
  String changeAppPortalPassword(String appName) {
    return 'Change $appName Portal Password';
  }

  @override
  String get changeInternetPassword => 'Change Internet Password';

  @override
  String get changeSsidPassword => 'Change SSID Password';

  @override
  String get changeWifiPassword => 'Change WiFi Password';

  @override
  String get currentPassword => 'Current Password';

  @override
  String get newPassword => 'New Password';

  @override
  String get confirmNewPassword => 'Confirm New Password';

  @override
  String get enterYourPassword => 'Enter your password';

  @override
  String get enterNewPasswordHint => 'Enter new password';

  @override
  String get confirmNewPasswordHint => 'Confirm New Password';

  @override
  String get updatePassword => 'Update Password';

  @override
  String get forgotPasswordLower => 'Forgot password';

  @override
  String get passwordUpdatedSuccessfullyTitle =>
      'Password Updated\n Successfully 🎉';

  @override
  String get passwordUpdatedSuccessfullyDescription =>
      'Your password has been changed. You\'ll be redirected to Security Settings.';

  @override
  String get loginNow => 'Login Now';

  @override
  String get changePassword => 'Change Password';

  @override
  String get didntReceiveCode => 'Didn\'t receive code?';

  @override
  String get language => 'Language';

  @override
  String get searchLanguage => 'Search language';

  @override
  String get languageChoice => 'Language Choice';

  @override
  String get settings => 'Settings';

  @override
  String get notificationsSettings => 'Notifications Settings';

  @override
  String get accountInformation => 'Account Information';

  @override
  String get personalInformation => 'Personal Information';

  @override
  String get subscriberId => 'Subscriber ID';

  @override
  String get username => 'Username';

  @override
  String get name => 'Name';

  @override
  String get mobileNo => 'Mobile No.';

  @override
  String get address => 'Address';

  @override
  String get accountDetails => 'Account Details';

  @override
  String get kycIdProof => 'KYC/ID Proof';

  @override
  String get subscription => 'Subscription';

  @override
  String get accountStatus => 'Account Status';

  @override
  String get onlineStatus => 'Online Status';

  @override
  String get taxInformation => 'Tax Information';

  @override
  String get pan => 'PAN';

  @override
  String get gst => 'GST';

  @override
  String get notAvailable => 'Not available';

  @override
  String get lnpContactDetails => 'LNP Contact Details';

  @override
  String get lnpName => 'LNP Name';

  @override
  String get email => 'Email';

  @override
  String get lnpAddress => 'LNP Address';

  @override
  String get myProfile => 'My Profile';

  @override
  String get account => 'Account';

  @override
  String get myTickets => 'My Tickets';

  @override
  String get logout => 'Logout';

  @override
  String get logoutConfirmTitle => 'Are you sure you want to logout?';

  @override
  String get logoutConfirmDescription =>
      'This will return you to the log in screen.';

  @override
  String idLabel(String id) {
    return 'ID : $id';
  }

  @override
  String get loadingText => 'Loading...';

  @override
  String get deviceManagement => 'Device Management';

  @override
  String get connectedDevices => 'Connected Devices';

  @override
  String lastSync(String time) {
    return 'last sync: $time';
  }

  @override
  String get justNow => 'just now';

  @override
  String minutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mins ago',
      one: '1 min ago',
    );
    return '$_temp0';
  }

  @override
  String hoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hours ago',
      one: '1 hour ago',
    );
    return '$_temp0';
  }

  @override
  String daysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days ago',
      one: '1 day ago',
    );
    return '$_temp0';
  }

  @override
  String get noConnectedDevices => 'No devices are connected right now';

  @override
  String get selfCareTools => 'Self-Care/Tools';

  @override
  String get restartModemRefreshConnection =>
      'Restart Modem/Refresh Connection';

  @override
  String get networkHealthCheck => 'Network Health Check';

  @override
  String get pingSpeedTest => 'Ping / Speed Test';

  @override
  String get manageYourConnectedDevices => 'Manage your connected devices';

  @override
  String get changeSsidWifiPassword => 'Change SSID / Wi-Fi Password';

  @override
  String get speedTest => 'Speed Test';

  @override
  String get server => 'Server';

  @override
  String get location => 'Location';

  @override
  String get uploadSpeed => 'Upload';

  @override
  String get downloadSpeed => 'Download';

  @override
  String get ping => 'Ping';

  @override
  String get startSpeedTest => 'Start Speed Test';

  @override
  String get selectPriority => 'Select Priority';

  @override
  String get errorLoadingPriorities => 'Error loading priorities';

  @override
  String get noPrioritiesAvailable => 'No priorities available';

  @override
  String get selectSubject => 'Select subject';

  @override
  String get selectSubjectHint => 'Select Subject';

  @override
  String get errorLoadingSubjects => 'Error loading subjects';

  @override
  String get noMatchingItemsFound => 'No matching items found';

  @override
  String get noSubjectsAvailable => 'No subjects available';

  @override
  String get selectSubscriber => 'Select Subscriber';

  @override
  String get searchSubscriber => 'Search Subscriber';

  @override
  String get noSubscribersAvailable => 'No subscribers available';

  @override
  String get addNote => 'Add Note';

  @override
  String get visibilityPermission => 'Visibility Permission';

  @override
  String get note => 'Note';

  @override
  String get enterYourNoteHere => 'Enter your note here...';

  @override
  String get remarksMustBeAtLeast10Characters =>
      'Remarks must be at least 10 characters';

  @override
  String get saveNote => 'Save Note';

  @override
  String get successTitle => 'Success  🎉';

  @override
  String get ticketCreatedSuccessfully =>
      'Your ticket has been created successfully!';

  @override
  String get supportTeamWillGetBack =>
      'Our support team will get back to you shortly';

  @override
  String get ticketIdCopiedToClipboard => 'Ticket ID copied to clipboard';

  @override
  String get returnToHomepage => 'Return to Homepage';

  @override
  String get createTicket => 'Create Ticket';

  @override
  String get ticketCategoryLabel => 'Ticket Category *';

  @override
  String get complaintRegistration => 'Complaint Registration';

  @override
  String get request => 'Request';

  @override
  String get selectSubjectLabel => 'Select Subject *';

  @override
  String get selectSubjectHintText => 'Select subject';

  @override
  String get selectPriorityLabel => 'Select Priority *';

  @override
  String get selectPriorityHintText => 'Select Priority';

  @override
  String get remarks => 'Remarks';

  @override
  String get remarksHint => 'Remarks';

  @override
  String get attachmentsLabel => 'Attachments *';

  @override
  String get pleaseAttachAtLeastOneDocument =>
      'Please attach at least one document';

  @override
  String get fileFormatInstructions =>
      '*Please upload files in the following format :\nGIF, JPG, JPEG, PNG, PDF, MP4. The maximum allowed file\nsize is 5MB.';

  @override
  String get fileSizeMustBeLessThan5MB => 'File size must be less than 5MB';

  @override
  String errorPickingFile(String error) {
    return 'Error picking file: $error';
  }

  @override
  String get submit => 'Submit';

  @override
  String ticketIdTitle(String ticketId) {
    return 'Ticket ID #$ticketId';
  }

  @override
  String get noSubject => 'No Subject';

  @override
  String get noteSavedSuccessfully => 'Note saved successfully';

  @override
  String get routerImage => 'Router Image';

  @override
  String get document => 'Document';

  @override
  String get video => 'Video';

  @override
  String get youSender => 'You';

  @override
  String get supportSender => 'Support';

  @override
  String get searchTickets => 'Search Tickets';

  @override
  String get noTickets => 'No Tickets';

  @override
  String ticketIdFormat(String id) {
    return 'Ticket ID #$id';
  }

  @override
  String get ticketIdEmpty => 'Ticket ID #--';

  @override
  String get priorityLabel => 'Priority';

  @override
  String get priorityInstant => 'Instant';

  @override
  String get priorityHigh => 'High';

  @override
  String get priorityMedium => 'Medium';

  @override
  String get priorityLow => 'Low';

  @override
  String get statusOpen => 'Open';

  @override
  String get statusProgress => 'Progress';

  @override
  String get statusClosed => 'Closed';

  @override
  String get statusResolved => 'Resolved';

  @override
  String get amountTopUp => 'Amount Top-Up';

  @override
  String get enterAmount => 'Enter Amount';

  @override
  String get accountBalanceLabel => 'Account Balance : ';

  @override
  String get quickRecharge => 'Quick Recharge';

  @override
  String get selectPaymentGateway => 'Select Payment Gateway';

  @override
  String get processToPay => 'Process to Pay';

  @override
  String get pleaseEnterAnAmount => 'Please enter an amount';

  @override
  String get pleaseEnterAValidAmount => 'Please enter a valid amount';

  @override
  String get noPaymentGatewaysAvailable =>
      'No payment gateways available right now';

  @override
  String get pleaseSelectAPaymentGateway => 'Please select a payment gateway';

  @override
  String get paymentCancelled => 'Payment was cancelled';

  @override
  String get topUpSuccessful => 'Top-Up Successful!';

  @override
  String get topUpSuccessMessage =>
      'Thank you. your payment has been successfully received with the following details. Please quote you transaction reference number for any quueries relating to this request.';

  @override
  String get topUpNote =>
      'Note : Paymnet will be creadited to your Rconverge Billing acoount within 3 Working Days';

  @override
  String get topUpFailed => 'Top-Up Failed';

  @override
  String topUpFailedMessage(String amount) {
    return 'Your recharge of $amount could not be completed.';
  }

  @override
  String get topUpFailedRetryMessage =>
      'Please check your payment method or network connection and try again.';

  @override
  String get transactionDate => 'Transaction Date';

  @override
  String get paymentAmountRs => 'Payment Amount (Rs)';

  @override
  String get payment => 'Payment';

  @override
  String get cancelPaymentTitle => 'Cancel Payment?';

  @override
  String get cancelPaymentMessage =>
      'Are you sure you want to cancel this payment?';

  @override
  String get filterBySpeed => 'Filter By Speed';

  @override
  String get clear => 'Clear';

  @override
  String get search => 'Search';

  @override
  String mbps(int speed) {
    return '$speed Mbps';
  }

  @override
  String get changePlan => 'Change Plan';

  @override
  String get allPlans => 'All';

  @override
  String get ottPlans => 'OTT Plans';

  @override
  String get searchPlan => 'Search Plan';

  @override
  String get changePackage => 'Change Package';

  @override
  String get updatePackage => 'Update Package';

  @override
  String get noPackagesAvailable => 'No packages available';

  @override
  String get payNow => 'Pay Now';

  @override
  String get rechargeSuccessful => 'Recharge Successful!';

  @override
  String rechargeSuccessMessage(String amount) {
    return 'Your recharge of $amount has been completed successfully.';
  }

  @override
  String transactionId(String txnId) {
    return 'Transaction ID: $txnId';
  }

  @override
  String get rechargeFailed => 'Recharge Failed';

  @override
  String rechargeFailedMessage(String amount) {
    return 'Your recharge of $amount could not be completed.';
  }

  @override
  String get rechargePaymentCancelled => 'Recharge payment is cancelled';

  @override
  String rechargeFailedError(String error) {
    return 'Recharge failed: $error';
  }

  @override
  String get paymentMethod => 'Payment Method';

  @override
  String get next => 'Next';

  @override
  String get noInvoicesFound => 'No invoices found';

  @override
  String get invoiceNo => 'Invoice No : ';

  @override
  String get amountLabel => 'Amount : ';

  @override
  String get dateLabel => 'Date : ';

  @override
  String introducingApp(String appName) {
    return 'Introducing $appName';
  }

  @override
  String get getStarted => 'Get Started';

  @override
  String get back => 'Back';

  @override
  String get saveAndContinue => 'Save & Continue';

  @override
  String get agnpEnquiry => 'AGNP Enquiry';

  @override
  String get previewStep => '3. Preview';

  @override
  String get companyInformation => 'Company Information';

  @override
  String get geographicInformation => 'Geographic Information';

  @override
  String get companyInformationStep => '1. Company Information';

  @override
  String get geographicInformationStep => '2. Geographic Information';

  @override
  String get currentlyAssociatedWithISP =>
      'Currently associated with any other ISP?';

  @override
  String get agnpName => 'AGNP Name*';

  @override
  String get enterAgnpName => 'Enter AGNP Name';

  @override
  String get agnpContactName => 'AGNP Contact Name*';

  @override
  String get enterAgnpContactName => 'Enter AGNP Contact Name';

  @override
  String get agnpMobileNumber => 'AGNP Mobile Number*';

  @override
  String get enterAgnpMobileNumber => 'Enter AGNP Mobile Number';

  @override
  String get agnpAlternativeMobileNumber => 'AGNP Alternative Mobile Number';

  @override
  String get enterAgnpAlternativeMobileNumber =>
      'Enter AGNP Alternative Mobile Number';

  @override
  String get landlineNumber => 'Landline Number';

  @override
  String get enterLandlineNumber => 'Enter Landline Number';

  @override
  String get agnpEmail => 'AGNP Email*';

  @override
  String get enterAgnpEmail => 'Enter AGNP Email';

  @override
  String get agnpFullAddress => 'AGNP Full Address*';

  @override
  String get enterAgnpFullAddress => 'Enter AGNP Full Address';

  @override
  String get agnpLocation => 'AGNP Location';

  @override
  String get enterAgnpLocation => 'Enter AGNP Location';

  @override
  String get agnpLocationLatitude => 'AGNP Location Latitude';

  @override
  String get enterAgnpLocationLatitude => 'Enter AGNP Location Latitude';

  @override
  String get agnpLocationLongitude => 'AGNP Location Longitude';

  @override
  String get enterAgnpLocationLongitude => 'Enter AGNP Location Longitude';

  @override
  String get agnpPincode => 'AGNP Pincode*';

  @override
  String get enterAgnpPincode => 'Enter AGNP Pincode';

  @override
  String get successMessage => 'Success';

  @override
  String get bplSubscriptionEnquiry => 'BPL Subscription Enquiry';

  @override
  String get personalInformationStep => '1. Personal Information';

  @override
  String get addressInformationStep => '2. Address Information';

  @override
  String get addressInformation => 'Address Information';

  @override
  String get rationCardHolderName => 'Ration Card Holder\'s Name*';

  @override
  String get enterRationCardHolderName => 'Enter Ration Card Holder\'s Name';

  @override
  String get aadharLinkedMobileNumber =>
      'Aadhar linked mobile number of the ration card holder*';

  @override
  String get enterMobileNumber => 'Enter Mobile Number';

  @override
  String get ksebConsumerNo => 'KSEB Consumer No*';

  @override
  String get subscriptionType => 'Subscription Type';

  @override
  String get sme => 'SME';

  @override
  String get ews => 'EWS';

  @override
  String get planType => 'Plan Type';

  @override
  String get searchPackage => 'Search Package';

  @override
  String get fup => 'FUP';

  @override
  String get unlimited => 'Unlimited';

  @override
  String get upgradePlan => 'Upgrade Plan';

  @override
  String get enterKsebConsumerNo => 'Enter KSEB Consumer No';

  @override
  String get aadharNumberOfRationCardHolder =>
      'Aadhar number of the ration card holder*';

  @override
  String get enterAadharNumberOfRationCardHolder =>
      'Enter Aadhar number of the ration card holder';

  @override
  String get installationAddress => 'Installation Address*';

  @override
  String get enterInstallationAddress => 'Enter Installation Address';

  @override
  String get pincode => 'Pincode*';

  @override
  String get enterPincode => 'Enter Pincode';

  @override
  String get referralCode => 'Referral Code';

  @override
  String get enterReferralCode => 'Enter Referral Code';

  @override
  String declarationConsent(String appName) {
    return 'I hereby give my consent to receive calls, texts, WhatsApp and emails regarding updates, newsletters, and other important information from or on behalf of $appName at the mobile number provided above.';
  }

  @override
  String get darkFibreEnquiry => 'Dark Fibre Enquiry';

  @override
  String get darkFibrePreviewStep => '2. Preview';

  @override
  String get documentsCollection => 'Documents Collection';

  @override
  String get documentsCollectionStep => '2. Documents Collection';

  @override
  String get uploadInternetServiceLicense =>
      'Upload Internet Service License *';

  @override
  String get selectFileHere => 'Select File here';

  @override
  String get areaTelecomServiceProvided =>
      'Area/Circle where Telecom service is provided';

  @override
  String get enterAreaTelecomServiceProvided =>
      'Enter Area/Circle where Telecom service is provided';

  @override
  String get uploadExperienceCertificate =>
      'Upload Certificate in support of Experience';

  @override
  String get behalfLeaseCompany => 'For and on behalf Lease Company M/S';

  @override
  String get enterBehalfLeaseCompany =>
      'Enter - For and on behalf Lease Company M/S';

  @override
  String get uploadCoveringLetter => 'Upload Covering Letter';

  @override
  String get downloadCoveringLetterFormat => 'Download Covering Letter Format';

  @override
  String get uploadRouteLeaseCopy => 'Upload Details Of the RouteLease copy';

  @override
  String get downloadRouteLeaseFormat => 'Download Route Lease Format';

  @override
  String get nameOfTheFirm => 'Name Of The Firm*';

  @override
  String get enterNameOfTheFirm => 'Enter Name Of The Firm';

  @override
  String get fullAddress => 'Full Address';

  @override
  String get enterFullAddress => 'Enter Full Address';

  @override
  String get firmPhoneNumber => 'Firm Phone Number*';

  @override
  String get enterFirmPhoneNumber => 'Enter Firm Phone Number';

  @override
  String get firmEmail => 'Firm Email*';

  @override
  String get enterFirmEmail => 'Enter Firm Email';

  @override
  String get contactPersonName => 'Contact Person Name*';

  @override
  String get enterContactPersonName => 'Enter Contact Person Name';

  @override
  String get contactPersonPhoneNumber => 'Contact Person Phone Number*';

  @override
  String get enterContactPersonPhoneNumber =>
      'Enter Contact Person Phone Number';

  @override
  String get contactPersonEmail => 'Contact Person Email*';

  @override
  String get enterContactPersonEmail => 'Enter Contact Person Email';

  @override
  String get purposeOfLeasing => 'Purpose Of Leasing';

  @override
  String get enterPurposeOfLeasing => 'Enter Purpose Of Leasing';

  @override
  String get home => 'Home';

  @override
  String get corporate => 'Corporate';

  @override
  String get government => 'Government';

  @override
  String get bplEnquiry => 'BPL Enquiry';

  @override
  String get lnpEnquiry => 'LNP Enquiry';

  @override
  String get governmentEnquiry => 'Government Enquiry';

  @override
  String get corporateEnquiry => 'Corporate Enquiry';

  @override
  String get letsGetToKnowYouStep => '1. Let\'s get to know you';

  @override
  String get whereShouldWeBringInternetStep =>
      '2. Where should we bring the internet?';

  @override
  String get firstName => 'First Name*';

  @override
  String get enterFirstName => 'Enter First Name';

  @override
  String get lastName => 'Last Name*';

  @override
  String get enterLastName => 'Enter Last Name';

  @override
  String get mobileNumber => 'Mobile Number*';

  @override
  String get enterMobileNumber2 => 'Enter Mobile Number';

  @override
  String get emailId => 'Email ID*';

  @override
  String get enterEmailId => 'Enter Email ID';

  @override
  String get companyName => 'Company Name';

  @override
  String get enterCompanyName => 'Enter Company Name';

  @override
  String get industry => 'Industry*';

  @override
  String get selectIndustry => 'Select Industry';

  @override
  String get service => 'Service*';

  @override
  String get selectService => 'Select Service';

  @override
  String get homeEnquiry => 'Home Enquiry';

  @override
  String get homePreviewStep => '4. Preview';

  @override
  String get howCanWeReachYouStep => '3. How can we reach you?';

  @override
  String get locationLabel => 'Location*';

  @override
  String get enterLocation => 'Enter Location';

  @override
  String get lnpEnquiryHeading => 'Local Connectivity Network Partner Enquiry';

  @override
  String get partnerMobileNumber => 'Partner Mobile Number*';

  @override
  String get partnerEmail => 'Partner Email*';

  @override
  String get enterPartnerEmail => 'Enter Partner Email';

  @override
  String get partnerFullAddress => 'Partner Full Address*';

  @override
  String get enterPartnerFullAddress => 'Enter Partner Full Address';

  @override
  String get partnerLocation => 'Partner Location';

  @override
  String get enterPartnerLocation => 'Enter Partner Location';

  @override
  String get partnerLocationLatitude => 'Partner Location Latitude';

  @override
  String get enterPartnerLocationLatitude => 'Enter Partner Location Latitude';

  @override
  String get partnerLocationLongitude => 'Partner Location Longitude';

  @override
  String get enterPartnerLocationLongitude =>
      'Enter Partner Location Longitude';

  @override
  String get partnerPincode => 'Partner Pincode*';

  @override
  String get enterPartnerPincode => 'Enter Partner Pincode';

  @override
  String get uploadCableTvRegistrationLicense =>
      'Upload CableTV Registration License*';

  @override
  String get totalCableTvSubscriber =>
      'Total No of existing CableTV Subscriber*';

  @override
  String get enterTotalCableTvSubscriber =>
      'Enter Total No of existing CableTV Subscriber';

  @override
  String get totalInternetSubscriber =>
      'Total No of existing Internet Subscriber*';

  @override
  String get enterTotalInternetSubscriber =>
      'Enter Total No of existing Internet Subscribe';

  @override
  String get totalFibreAvailable =>
      'Total quantity of Fibre Available (in KM)*';

  @override
  String get enterTotalFibreAvailable =>
      'Enter Total quantity of Fibre Available (in KM)';

  @override
  String get createdBy => 'Created By*';

  @override
  String get chooseCreatedBy => 'Choose Created By';

  @override
  String get partnerCompanyName => 'Partner Company Name*';

  @override
  String get enterPartnerCompanyName => 'Enter Partner Company Name';

  @override
  String get partnerContactName => 'Partner Contact Name*';

  @override
  String get enterPartnerContactName => 'Enter Partner Contact Name';

  @override
  String get orderSummary => 'Order Summary';

  @override
  String get packageDetails => 'Package Details';

  @override
  String get volume => 'Volume';

  @override
  String get referralCodeLabel => 'Referral Code';

  @override
  String get referralCodeHint => 'ENTER CODE (E.G. ONAM8F3A)';

  @override
  String get referralHelperText =>
      'Have a referral code? Enter it for an additional discount.';

  @override
  String get priceBreakdown => 'Price Breakdown';

  @override
  String packageBreakdownLabel(String packageName) {
    return 'Package — $packageName';
  }

  @override
  String get seasonDiscount => 'Season Discount';

  @override
  String seasonDiscountRule(String ruleName, String discountValue) {
    return '$ruleName - $discountValue% OFF via Rule Engine';
  }

  @override
  String get gstLabel => 'GST (18%)';

  @override
  String get totalPayable => 'Total Payable';

  @override
  String get billingDetails => 'Billing Details';

  @override
  String get paymentMode => 'Payment Mode';

  @override
  String get subscriberCategory => 'Subscriber Category';

  @override
  String get subPackage => 'Sub-Package';

  @override
  String get rechargeDays => 'Recharge Days';

  @override
  String confirmAndPay(String amount) {
    return 'Confirm & Pay $amount';
  }

  @override
  String discountAppliedHeader(String ruleName, String discountValue) {
    return '$ruleName — $discountValue% OFF Applied!';
  }

  @override
  String get discountAppliedSubtitle =>
      'Discount resolved via Rule Engine - auto-applied';

  @override
  String get referralCodeApplied => 'Referral Code Applied Successfully!';

  @override
  String get remove => 'Remove';

  @override
  String get apply => 'Apply';

  @override
  String get futureRecharges => 'Future Recharges';

  @override
  String get wallet => 'Wallet';

  @override
  String get direct => 'Direct';

  @override
  String get today => 'Today';

  @override
  String get thisWeek => 'This week';

  @override
  String get thisMonth => 'This month';

  @override
  String rechargeCount(int count) {
    return '$count Recharge';
  }

  @override
  String get date => 'Date';

  @override
  String get failedToLoadPdf => 'Failed to load PDF.';

  @override
  String get downloading => 'Downloading...';

  @override
  String get selectedCircle => 'Selected Circle';

  @override
  String get accountVerified => 'Account Verified! 🎉';

  @override
  String get accountVerifiedMessage =>
      'Congratulations! your account has been verified from our system. Please login first before enjoy our amazing experience. We hope you enjoy it!';

  @override
  String get startNow => 'Start Now';

  @override
  String get rememberMe => 'Remember Me';

  @override
  String get yourSessionHasExpiredPleaseLogIn =>
      'Your session has expired. Please log in again.';

  @override
  String get chooseYourCircle => 'Choose Your Circle';

  @override
  String get youDoNotHaveAccessToThis =>
      'You do not have access to this app. Please contact support.';

  @override
  String get unableToLoadYourProfilePleaseTry =>
      'Unable to load your profile. Please try again.';

  @override
  String get otpSessionExpiredPleaseRequestANew =>
      'OTP session expired. Please request a new OTP.';

  @override
  String get selectStateToContinue =>
      'Select your state to continue with the login';

  @override
  String get verificationExpiredPleaseVerifyTheOtpAgain =>
      'Verification expired. Please verify the OTP again.';

  @override
  String get searchState => 'Search state';

  @override
  String get searchStateOrCircle => 'Search state or circle';

  @override
  String get noStatesFound => 'No states found';

  @override
  String get continueText => 'Continue';

  @override
  String get failedToLoadTapToRetry => 'Failed to load. Tap to retry';

  @override
  String insufficientWalletBalance(String amount) {
    return 'Insufficient wallet balance. $amount will be charged online. Please select an online payment method also.';
  }

  @override
  String percentOff(String percent) {
    return '$percent% OFF';
  }

  @override
  String amountOff(String amount) {
    return '₹$amount OFF';
  }

  @override
  String saveAmount(String amount) {
    return 'Save ₹$amount';
  }

  @override
  String get selectServiceType => 'Select Service Type';

  @override
  String usageOfTotalGb(String available, String total) {
    return '$available GB / $total GB';
  }

  @override
  String daysValue(String days) {
    return '$days Days';
  }

  @override
  String get invoiceFileNotAvailable => 'Invoice file is not available';

  @override
  String get rechargeType => 'Recharge type';

  @override
  String get online => 'Online';

  @override
  String get offline => 'Offline';

  @override
  String get filterByDate => 'Filter by date';

  @override
  String get monthly => 'Monthly';

  @override
  String get yearly => 'Yearly';

  @override
  String get dateSelected => 'Date selected';

  @override
  String get selected => 'Selected';

  @override
  String get enterASearchTerm => 'Enter a search term';

  @override
  String get needHelp => 'Need Help?';

  @override
  String get hereToAssistAnytime => 'We’re Here to assist you Anytime.';

  @override
  String get callBack => 'Call Back';

  @override
  String get talkToOurAgent => 'Talk to our Agent';

  @override
  String get confirmCallBackRequest =>
      'Are you sure want to create call back request?';

  @override
  String get notificationSoundDefault => 'Default';

  @override
  String get notificationSettingsTitle => 'Notification Settings';

  @override
  String get general => 'General';

  @override
  String get paymentReminders => 'Payment Reminders';

  @override
  String get paymentRemindersDesc =>
      'Get notified about upcoming payment due dates.';

  @override
  String get packageExpiryAlerts => 'Package Expiry Alerts';

  @override
  String get packageExpiryAlertsDesc =>
      'Receive alerts when your package is about to expire.';

  @override
  String get promotionsAndOffers => 'Promotions & Offers';

  @override
  String get promotionsAndOffersDesc =>
      'Stay updated on the latest deals and discounts.';

  @override
  String get dataExhaustionWarnings => 'Data Exhaustion Warnings';

  @override
  String get dataExhaustionWarningsDesc =>
      'Know when your data is nearing its limit.';

  @override
  String get soundAndVibration => 'Sound & Vibration';

  @override
  String get notificationSound => 'Notification Sound';

  @override
  String get vibration => 'Vibration';

  @override
  String labelPreviews(String label) {
    return '$label Previews';
  }

  @override
  String get errorLoadingCategories => 'Error loading categories';

  @override
  String get noCategoriesAvailable => 'No categories available';

  @override
  String get searchSubject => 'Search Subject';

  @override
  String get selectDate => 'Select date';

  @override
  String get createdDateFrom => 'Created Date From';

  @override
  String get createdDateTo => 'Created Date To';

  @override
  String get successfullyCompletedReceiptGenerated =>
      'Successfully completed\nand Receipt generated';

  @override
  String plusPackCount(String count) {
    return '+ $count Pack';
  }

  @override
  String gbAvailableOfTotal(String available, String total) {
    return '$available Available / $total';
  }

  @override
  String get preview => 'Preview';

  @override
  String get documentPreview => 'Document Preview';

  @override
  String get viewPdfDocument => 'View PDF Document';

  @override
  String get previewNotAvailable => 'Preview not available';

  @override
  String get selfCare => 'Self care';

  @override
  String get faq => 'FAQ';

  @override
  String get profile => 'Profile';

  @override
  String get errorLoadingVideo => 'Error loading video';

  @override
  String get currentPackage => 'CURRENT PACKAGE';

  @override
  String daysValidity(String days) {
    return '$days Days Validity';
  }

  @override
  String get speedCaps => 'SPEED';

  @override
  String get dataCaps => 'DATA';

  @override
  String get packageFee => 'Package Fee';

  @override
  String get cgstSgst => 'CGST+SGST';

  @override
  String get specialDiscount => 'Special Discount';

  @override
  String get appliedCaps => 'APPLIED';

  @override
  String get inclusiveOfAllTaxes => 'Inclusive of all applicable taxes';

  @override
  String get viewServiceChargesAndTaxes => 'View Service Charges & Taxes';

  @override
  String get serviceChargesAndTaxes => 'SERVICE CHARGES & TAXES';

  @override
  String get transactionStatutorySchedule => 'TRANSACTION STATUTORY SCHEDULE';

  @override
  String get serviceChargeApplicable => 'SERVICE CHARGE APPLICABLE';

  @override
  String get statutoryNoticeTitle => 'STATUTORY NOTICE & REFUND POLICY';

  @override
  String get statutoryNoticeText =>
      'All transactions are governed by Indian Laws. Failed or reversed transactions are refunded within 5–8 working days to the source account.';

  @override
  String helplineNumber(String number) {
    return 'Helpline: $number';
  }

  @override
  String get closeDetails => 'Close Details';

  @override
  String get referralCodeOptionalHint => 'ENTER REFERRAL CODE (OPTIONAL)';

  @override
  String get walletCaps => 'WALLET';

  @override
  String get myWallet => 'My Wallet';

  @override
  String get balanceLabel => 'Balance:';

  @override
  String get sufficient => 'Sufficient';

  @override
  String get insufficient => 'Insufficient';

  @override
  String get orPayViaGateway => 'OR PAY VIA GATEWAY';

  @override
  String get atomPayDescription => 'All cards, UPI & Net Banking';

  @override
  String get razorpayDescription => 'Cards, UPI, Wallets & Net Banking';

  @override
  String get paymentSecureNote =>
      'Your payment is 100% secure & encrypted via 256-bit SSL standard.';

  @override
  String get termsAndConditionsTitle => 'Terms & Conditions';

  @override
  String get termsAndConditionsText =>
      'The terms and condition shall be governed by Indian Laws. Any and all disputes, controversies and conflicts (\"Disputes\") arising out of the Program shall be settled through regular judicial process and the court of Delhi shall have exclusive jurisdiction to any matter arising hereof and RailTel / KFON liability shall be limited to the extent of registration fees charged and received from the customers.';

  @override
  String get privacyPolicyCaps => 'PRIVACY POLICY';

  @override
  String get privacyPolicyText =>
      'Entity website considers the protection of your personal information a top priority when you use our services. All data transmitted through this portal is safeguarded through standard compliance protocols.';

  @override
  String get agreeToTerms => 'I agree to the terms and conditions';

  @override
  String get proceedToPay => 'Proceed to Pay';

  @override
  String get unableToStartPayment =>
      'Unable to start payment. Please try again or contact support.';

  @override
  String get autoPay => 'Auto Pay';

  @override
  String get autopayEnrollIn => 'Enroll in';

  @override
  String get upiAutopay => 'UPI Autopay';

  @override
  String get autopayEnrollSuffix =>
      'to renew your plan automatically on every due date with zero manual intervention.';

  @override
  String get chargeSummary => 'Charge Summary';

  @override
  String get renewalChargeInclGst => 'Renewal Charge (incl. GST)';

  @override
  String get platformChargeInclGst => 'Platform Charge (incl. GST)';

  @override
  String get totalRenewalCharge => 'Total Renewal Charge';

  @override
  String get setUpAutopay => 'Set Up Autopay';

  @override
  String get enterUpiId => 'Enter UPI ID';

  @override
  String get upiIdHint => 'example@upi';

  @override
  String get upiLabel => 'UPI';

  @override
  String get invalidUpiId => 'Enter a valid UPI ID (e.g. name@okaxis)';

  @override
  String get autopayAgreePrefix => 'I agree to the';

  @override
  String get autopayAgreeMiddle => 'and authorize automatic debit of';

  @override
  String get autopayAgreeSuffix => 'from my UPI account.';

  @override
  String get platformChargePolicy => 'Platform Charge Policy';

  @override
  String get platformChargePolicyText =>
      'If the renewal fee (incl. GST) is between ₹1 and ₹800, a platform charge of ₹10 plus applicable GST applies. If it exceeds ₹800, a platform charge of ₹20 plus applicable GST applies. The platform charge is non-refundable under any circumstances.';

  @override
  String get refundCancellationPolicy => 'Refund / Cancellation Policy';

  @override
  String get refundCancellationPolicyText =>
      'If a payment fails, the amount will be reverted within 5–8 working days.';

  @override
  String get contactUsPrefix =>
      'For any support, please call our toll-free number';

  @override
  String get tollFreeNumber => '1800 1039';

  @override
  String get contactUsSuffix => 'or contact your local cable operator or MSP.';

  @override
  String get process => 'Process';

  @override
  String get autopayNotEligible =>
      'Autopay isn\'t available for your plan right now.';

  @override
  String get broadbandPlan => 'BROADBAND PLAN';

  @override
  String get baseRate => 'Base Rate';

  @override
  String get perMonth => '/mo';

  @override
  String get nextAutoDebitDate => 'Next Auto-Debit Date:';

  @override
  String dueInDays(String days) {
    return '(Due in $days days)';
  }

  @override
  String get dueToday => '(Due today)';

  @override
  String get totalScheduledDebit => 'Total Scheduled Debit:';

  @override
  String get inclGst => '(incl. GST)';

  @override
  String get paymentInstrument => 'Payment Instrument';

  @override
  String get mandateUmn => 'Mandate UMN';

  @override
  String get maxAutoDebitCap => 'Max Auto-Debit Cap';

  @override
  String upToPerMonth(String amount) {
    return 'Up to $amount / Monthly';
  }

  @override
  String get removeFromAutoPay => 'Remove from Auto-Pay';

  @override
  String get goBack => 'Go Back';

  @override
  String get autopayPendingApproval =>
      'Waiting for approval in your UPI app. Approve the mandate request to activate Autopay.';

  @override
  String get removeFromAutoPayQuestion => 'Remove from auto-pay?';

  @override
  String get removeAutopayMessage =>
      'Auto-pay will be permanently removed for this plan. Your active mandate will be revoked and you will need to re-authenticate to set up auto-pay again.';

  @override
  String get yesRemove => 'Yes, remove';

  @override
  String get autopayRequestSent =>
      'Autopay request sent. Approve it in your UPI app.';

  @override
  String get autopayRemoved => 'Autopay removed.';

  @override
  String get panNumberLabel => 'PAN Number';

  @override
  String get enterPanNumber => 'ENTER PAN NUMBER';

  @override
  String get gstinLabel => 'GSTIN';

  @override
  String get serviceDescriptionLabel => 'Service Description';

  @override
  String get enterServiceDescription => 'Enter Service Description';

  @override
  String get sacCodeLabel => 'SAC Code';

  @override
  String get enterSacCode => 'Enter SAC Code';

  @override
  String get taxPayerTypeLabel => 'TAX-PAYER Type';

  @override
  String get selectTaxPayerType => 'Select TAX-PAYER Type';

  @override
  String get legalBusinessName => 'Legal Business Name';

  @override
  String get tradeName => 'Trade Name';

  @override
  String get gstinSupportingDocument => 'GSTIN Supporting Document';

  @override
  String get panCardCopy => 'PAN Card Copy';

  @override
  String get acceptedDocFormatsInfo =>
      'Accepted formats: PDF, JPEG, PNG, JPG. Max file size: 5MB.';

  @override
  String get invalidPanNumber => 'Enter a valid PAN number (e.g. ABCDE1234F)';

  @override
  String get invalidGstin => 'Enter a valid GSTIN';

  @override
  String get invalidSacCode => 'Enter a valid 6-digit SAC code';

  @override
  String get taxPayerRegular => 'Regular';

  @override
  String get taxPayerComposite => 'Composite';

  @override
  String get taxPayerCasual => 'Casual Taxable Person';

  @override
  String get taxPayerNonResident => 'Non-Resident Taxable Person';

  @override
  String get taxPayerSezUnit => 'SEZ Unit';

  @override
  String get taxPayerSezDeveloper => 'SEZ Developer';

  @override
  String get taxPayerIsd => 'Input Service Distributor';

  @override
  String get taxPayerUnBody => 'UN Body / Embassy';

  @override
  String get ticketTypeLabel => 'Type';

  @override
  String get rateYourExperience => 'Rate your experience';

  @override
  String get rateTicketSubtitle =>
      'How satisfied are you with how this ticket was handled?';

  @override
  String get rateAppSubtitle =>
      'How satisfied are you with your experience using the app?';

  @override
  String get feedback => 'Feedback';

  @override
  String get ratingVeryPoor => 'Very poor';

  @override
  String get ratingPoor => 'Poor';

  @override
  String get ratingAverage => 'Average';

  @override
  String get ratingGood => 'Good';

  @override
  String get ratingExcellent => 'Excellent';

  @override
  String get ratingCommentHint =>
      'Tell us more about your experience (optional)';

  @override
  String get submitRating => 'Submit Rating';

  @override
  String get thanksForFeedback => 'Thanks for your feedback!';

  @override
  String get yourRating => 'Your rating';

  @override
  String get ratingSubmitted => 'Rating submitted successfully';

  @override
  String fieldIsRequired(String fieldName) {
    return '$fieldName is required';
  }

  @override
  String get pleaseEnterMobileNumber => 'Please enter mobile number';

  @override
  String get pleaseEnterValidMobileNumber =>
      'Please enter valid 10-digit mobile number';

  @override
  String get pleaseEnterPassword => 'Please enter password';

  @override
  String get passwordMinLength => 'Password must be at least 6 characters';

  @override
  String get newPasswordMinLength =>
      'Password must be at least 8 characters long';

  @override
  String get passwordUppercaseRequired =>
      'Password must contain at least one uppercase letter (A-Z)';

  @override
  String get pleaseEnterEmailAddress => 'Please enter email address';

  @override
  String get pleaseEnterValidEmailAddress =>
      'Please enter a valid email address';

  @override
  String get pleaseConfirmPassword => 'Please confirm your password';

  @override
  String get noInternetConnection => 'No internet connection';

  @override
  String get cacheErrorOccurred => 'Cache error occurred';

  @override
  String get requestTimedOut => 'Request timed out';

  @override
  String get anUnexpectedErrorOccurred => 'An unexpected error occurred';

  @override
  String get connectionTimeoutPleaseTryAgain =>
      'Connection timeout, please try again.';

  @override
  String get sendTimeoutPleaseCheckInternet =>
      'Send timeout, please check your internet.';

  @override
  String get receiveTimeoutPleaseTryAgain =>
      'Receive timeout, please try again.';

  @override
  String get requestWasCancelled => 'Request was cancelled.';

  @override
  String get unknownErrorOccurred => 'Unknown error occurred';

  @override
  String get noResponseFromServer => 'No response from server';

  @override
  String get anErrorOccurred => 'An error occurred.';

  @override
  String get downloadSuccessful => 'Download successful';

  @override
  String downloadFailedWithStatus(String status) {
    return 'Download failed with status $status';
  }

  @override
  String failedToSavePdf(String error) {
    return 'Failed to save PDF: $error';
  }

  @override
  String get howCanIPayMyBillOnline => 'How can I pay my bill online?';

  @override
  String get goToWalletPaymentsChoosePaymentMethod =>
      'Go to \"Wallet / Payments\" → Choose payment method → Proceed to Pay.';

  @override
  String get whatPaymentModesAreAccepted => 'What payment modes are accepted?';

  @override
  String get weAcceptVariousPaymentMethodsIncludingCredit =>
      'We accept various payment methods including credit cards, debit cards, UPI, and net banking.';

  @override
  String get myInternetSpeedIsSlowWhatShould =>
      'My internet speed is slow. What should I do?';

  @override
  String get pleaseCheckYourConnectionRestartYourRouter =>
      'Please check your connection, restart your router, or contact our support team for assistance.';

  @override
  String get updateAvailable => 'Update Available';

  @override
  String get updateNow => 'Update Now';

  @override
  String get checkingForUpdate => 'Checking for update...';

  @override
  String get pleaseWait => 'Please wait...';

  @override
  String get yourAppIsUpToDateWeWillNotifyYouWhenANewVersionIsAvailable =>
      'Your app is up to date. We will notify you when a new version is available.';

  @override
  String get instant => 'Instant';

  @override
  String get high => 'High';

  @override
  String get medium => 'Medium';

  @override
  String get low => 'Low';

  @override
  String get resolved => 'Resolved';

  @override
  String version(String version) {
    return 'Version $version';
  }

  @override
  String get payments => 'Payments';

  @override
  String get failedToLoadPreview => 'Failed to load preview';

  @override
  String get noAccessContactSupport =>
      'You do not have access to this app. Please contact support.';

  @override
  String get noRegisteredMobileNumber =>
      'No mobile number is registered for this account. Please contact support.';

  @override
  String get paymentNotConfirmed =>
      'the payment status could not be confirmed yet. If money was debited, please check Transactions after a few minutes.';

  @override
  String get previousPaymentPending =>
      'your previous payment is still being processed. Please check Transactions after a few minutes before paying again.';

  @override
  String get checkStatus => 'Check Status';

  @override
  String get paymentStatusUpdated => 'Payment status updated.';

  @override
  String get paymentStillProcessing =>
      'Your payment is still being processed. Please check again after some time.';

  @override
  String get orderNumberNotFound => 'Order number not found.';

  @override
  String get paymentStatusCheckFailed =>
      'Unable to check the payment status. Please try again.';

  @override
  String get rechargeNotAvailable => 'Recharge is not available right now.';

  @override
  String get rechargeDetailsLoadFailed =>
      'Couldn\'t load recharge details. Please try again.';

  @override
  String get rechargeNotAvailableYet => 'Recharge not available yet';

  @override
  String get previousPaymentProcessingCheckStatus =>
      'Your previous payment is being processed. Tap Check Status to update it.';

  @override
  String get paymentInProgressTitle => 'Payment in progress';

  @override
  String get paymentInProgressMessage =>
      'If you go back now, your payment may not complete. Do you want to go back?';

  @override
  String get stay => 'Stay';

  @override
  String get rechargeSuccessPlanUpdated =>
      'Recharge successful. Your plan has been updated.';

  @override
  String get paymentProcessingOpenRecharge =>
      'Your payment is being processed. Open Recharge and tap Check Status to update it.';

  @override
  String get currentPasswordIncorrect => 'Current password is incorrect.';

  @override
  String get changePlanPaymentUnavailable =>
      'a plan change can only be paid from your balance. Select the wallet, or contact support if your balance isn\'t enough.';

  @override
  String get invalidResponse => 'Invalid response';

  @override
  String get fileUrlNotFound => 'File URL not found';

  @override
  String get customerTypeCouldNotBeResolved =>
      'Customer type could not be resolved. Please try again.';

  @override
  String get selectedFileNotAvailable => 'Selected file is not available';

  @override
  String get fileUploadSucceededNoId =>
      'File upload succeeded but no fileId returned';

  @override
  String get txnStatusSuccess => 'Success';

  @override
  String get txnStatusFailed => 'Failed';

  @override
  String get txnStatusPending => 'Pending';

  @override
  String get txnStatusInitiated => 'Initiated';

  @override
  String get txnStatusCancelled => 'Cancelled';

  @override
  String get txnStatusRefunded => 'Refunded';

  @override
  String get allTransactions => 'All Transactions';

  @override
  String get last30Days => 'Last 30 Days';

  @override
  String get customDate => 'Custom Date';

  @override
  String get pdfSavedToDownloads => 'PDF saved to Downloads';

  @override
  String get invoicePdf => 'Invoice PDF';

  @override
  String get thisField => 'This field';

  @override
  String fieldMaxLength(String fieldName, int maxLength) {
    return '$fieldName must be at most $maxLength characters';
  }

  @override
  String fieldMinLength(String fieldName, int minLength) {
    return '$fieldName must be at least $minLength characters';
  }

  @override
  String get mobileNumberOnlyDigits => 'Mobile number must contain only digits';

  @override
  String get passwordsDoNotMatch => 'Passwords do not match';

  @override
  String get pressBackAgainToExit => 'Press back again to exit';

  @override
  String get newVersionAvailableToUpdate =>
      'A new version is available to update.';

  @override
  String get checkingForUpdatesOnPlayStore =>
      'Checking for updates on Google Play Store...';

  @override
  String get newUpdateReadyForDownload => 'A new update is ready for download.';

  @override
  String get unableToReachServerWeb =>
      'Unable to reach the server. This may be a CORS issue when running on web.';

  @override
  String mbpsValue(String speed) {
    return '$speed Mbps';
  }

  @override
  String mbPerSecond(String value) {
    return '$value MB/s';
  }

  @override
  String msValue(String value) {
    return '$value ms';
  }

  @override
  String get unableToCheckForUpdates =>
      'Unable to check for updates. Please install the app from Google Play to get updates.';

  @override
  String get updateCancelled => 'Update cancelled';

  @override
  String get updateFailedTryAgain => 'Update failed. Please try again.';

  @override
  String get updatesViaAppStore =>
      'Updates for this app are available on the App Store.';

  @override
  String get sessionExpired => 'Session Expired';

  @override
  String get login => 'Login';

  @override
  String get insufficientBalance => 'Insufficient Balance';

  @override
  String get lastTransaction => 'Last transaction';

  @override
  String gbUsedOfTotal(String total) {
    return 'used of $total';
  }

  @override
  String gbLeft(String value) {
    return '$value remaining';
  }

  @override
  String get planLabel => 'Plan';

  @override
  String plusPacks(String count) {
    return '+$count Pack';
  }

  @override
  String get homeServices => 'Services';

  @override
  String get viewAll => 'View all';

  @override
  String get rwPlay => 'RW Play';

  @override
  String get secure => 'Secure';

  @override
  String get myRouter => 'My Router';

  @override
  String get addOns => 'Add-ons';

  @override
  String get complaint => 'Complaint';

  @override
  String get refer => 'Refer';

  @override
  String get more => 'More';

  @override
  String get restart => 'Restart';

  @override
  String get wifi => 'Wi-Fi';

  @override
  String get referEarnTitle => 'Friends Join, You Earn!';

  @override
  String referEarnSubtitle(String amount) {
    return 'You both get ₹$amount wallet credit';
  }

  @override
  String get inviteNow => 'Invite Now';

  @override
  String daysLowercase(String days) {
    return '$days days';
  }

  @override
  String get newApiNeeded => 'New API needed';

  @override
  String get appeal => 'Appeal';

  @override
  String get appealFor => 'Appeal for';

  @override
  String get reason => 'Reason';

  @override
  String get enterReason => 'Enter Reason';

  @override
  String get pleaseEnterReason => 'Please enter reason';

  @override
  String get done => 'Done';

  @override
  String get planChangeDetails => 'Plan Change Details';

  @override
  String get newPlan => 'New Plan';

  @override
  String get currentBalance => 'Current Balance';

  @override
  String get advanceBalance => 'Advance Balance';

  @override
  String get currentValidity => 'Current Validity';

  @override
  String get newValidity => 'New Validity';

  @override
  String get agreeToPlanChange =>
      'I agree to change to this plan and its validity';

  @override
  String get confirmPlanChange => 'Confirm Plan Change';

  @override
  String get planChangedSuccessfully =>
      'Your plan has been changed successfully.';

  @override
  String get planNoLongerAvailable =>
      'This plan is no longer available. Please choose another plan.';

  @override
  String get agreeToPlanChangeOnly => 'I agree to change to this plan';

  @override
  String get planChangeExpiredNote =>
      'Your current plan has expired. After the change, recharge to activate the new plan.';

  @override
  String get railwireCallTollFree => 'Call Toll Free';

  @override
  String get railwireStillNotResolved => 'Still not resolved?';

  @override
  String get railwireAppellateHint =>
      'Write to or call the Appellate Authority.';

  @override
  String get railwireTicketImageInstructions =>
      '*You can attach one image in JPG, JPEG or PNG format. The maximum allowed file size is 2MB.';

  @override
  String get railwireTicketImageTypeError =>
      'Please select a JPG, JPEG or PNG image.';

  @override
  String get imagePreview => 'Image Preview';

  @override
  String get railwireFileSizeMustBeLess => 'File size must be less than 2MB';

  @override
  String get railwireSelfCareTitle => 'Self Care';

  @override
  String get railwireResetRouter => 'How to reset router';

  @override
  String get railwireClearSession => 'Clear your session';

  @override
  String get railwireTollFreeHelpline => 'Toll free helpline';

  @override
  String get railwireResetGuideTitle => 'How to Reset Your Wi-Fi Router';

  @override
  String get railwireResetGuideIntro =>
      'Resetting your Wi-Fi router can resolve connectivity issues and restore original settings. Here\'s a guide:';

  @override
  String get railwireHardResetTitle => '1. Hard Reset:';

  @override
  String get railwireHardResetPurpose =>
      'Purpose: Forgotten passwords or starting fresh.';

  @override
  String get railwireHardResetSteps =>
      'Steps: Turn on the router, press and hold the reset button (back or bottom) for 30 seconds, release and wait for the router to reboot.';

  @override
  String get railwirePowerCycleTitle => '2. Power Cycling:';

  @override
  String get railwirePowerCyclePurpose =>
      'Purpose: Fixes glitches like overheating or memory issues without erasing settings.';

  @override
  String get railwirePowerCycleSteps =>
      'Steps: Turn off the router, remove the battery if applicable, wait a few seconds, then reconnect power.';

  @override
  String get railwireSoftResetTitle => '3. Soft Reset:';

  @override
  String get railwireSoftResetPurpose =>
      'Purpose: Troubleshoots connectivity without rebooting the router.';

  @override
  String get railwireSoftResetSteps =>
      'Steps: Unplug the cable connecting the router to the modem, wait a few seconds, then reconnect. Alternatively, use the router console to restore factory settings or reset security.';

  @override
  String get railwireFactoryResetTitle => 'When to Perform a Factory Reset';

  @override
  String get railwireFactoryResetContent =>
      'A factory reset wipes all custom settings and restores the router to default. It\'s useful for malfunctions or malware but should be a last resort after simpler fixes like a reboot or firmware update. Always perform a factory reset before selling or disposing of your router to protect your private information.';

  @override
  String get railwireUsageSession => 'Usage Session';

  @override
  String get railwireSessionActive => 'Active';

  @override
  String get railwireSessionStartTime => 'Start Time';

  @override
  String get railwireSessionEndTime => 'End Time';

  @override
  String get railwireSessionUpload => 'Upload';

  @override
  String get railwireSessionDownload => 'Download';

  @override
  String get railwireSessionMac => 'MAC';

  @override
  String get railwireSessionFramedIp => 'Framed-IP';

  @override
  String get railwireSessionFramedIpv6 => 'Framed-IPv6';

  @override
  String get railwireSessionFramedIpv6Delegated => 'Framed-IPv6 Delegated';

  @override
  String get railwireSessionId => 'Session ID';

  @override
  String get railwireSessionNasIp => 'NAS IP';

  @override
  String get railwireSessionNasPort => 'NAS Port';

  @override
  String get railwireEndSession => 'End Session';

  @override
  String get railwireEndSessionConfirmTitle => 'End this session?';

  @override
  String get railwireEndSessionConfirmBody =>
      'Your internet connection will be disconnected. Your router will connect again with a new session.';

  @override
  String get railwireNoSessions => 'No sessions found';

  @override
  String get railwireAboutUs => 'About us';

  @override
  String get railwireAppNameLabel => 'App Name';

  @override
  String get railwireAppNameValue => 'RailWire Subscriber';

  @override
  String get railwireWebsiteLabel => 'Website';

  @override
  String get railwireViewTermsAndPrivacy => 'View Terms and Privacy';
}
