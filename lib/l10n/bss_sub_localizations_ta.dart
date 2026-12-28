// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'bss_sub_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Tamil (`ta`).
class BssSubLocalizationsTa extends BssSubLocalizations {
  BssSubLocalizationsTa([String locale = 'ta']) : super(locale);

  @override
  String otpSentMessage(Object mobileNumber) {
    return '$mobileNumber என்ற எண்ணுக்கு 6 இலக்க \n சரிபார்ப்புக் குறியீட்டை அனுப்பியுள்ளோம்';
  }

  @override
  String get areYouSureLogout => 'நிச்சயமாக வெளியேற விரும்புகிறீர்களா?';

  @override
  String get willReturnToLoginScreen =>
      'இது உங்களை உள்நுழைவுத் திரைக்குத் திருப்பி அனுப்பும்.';

  @override
  String get downloadPdf => 'PDF பதிவிறக்கு';

  @override
  String get close => 'மூடு';

  @override
  String get stayConnectedAlways => 'எப்போதும் இணைந்திருங்கள்';

  @override
  String experienceLightningFast(String appName) {
    return '$appName-இன் நம்பகமான ஃபைபர் நெட்வொர்க் மூலம் மின்னல் வேக இணையத்தை அனுபவியுங்கள், எப்போதும் எங்கும் ஆன்லைனில் இருங்கள்.';
  }

  @override
  String get bridgingDigitalDivide => 'டிஜிட்டல் இடைவெளியைக் குறைக்கிறோம்';

  @override
  String appEmpowersCitizen(String appName) {
    return 'கல்வி, வணிகம் மற்றும் அரசு சேவைகளுக்காக $appName ஒவ்வொரு குடிமகனுக்கும் மலிவு விலையில் இணையத்தை வழங்குகிறது.';
  }

  @override
  String get internetWorksForYou => 'உங்களுக்காக இயங்கும் இணையம்';

  @override
  String get enjoyHighSpeed =>
      'ஒவ்வொரு வீட்டிற்கும் வணிகத்திற்கும் வடிவமைக்கப்பட்ட அதிவேக, பாதுகாப்பான, குறைந்த செலவிலான இணையத்தை அனுபவியுங்கள்.';

  @override
  String welcomeText(Object name) {
    return '$name-க்கு வரவேற்கிறோம்';
  }

  @override
  String get enterUsername => 'உங்கள் பயனர்பெயரை உள்ளிடவும்';

  @override
  String get enterPassword => 'உங்கள் கடவுச்சொல்லை உள்ளிடவும்';

  @override
  String get forgotPassword => 'கடவுச்சொல் மறந்துவிட்டதா?';

  @override
  String get signIn => 'உள்நுழை';

  @override
  String get signInWithOtp => 'OTP மூலம் உள்நுழையவும்';

  @override
  String get signInWithOtpDescription =>
      'OTP பெற உங்கள் பதிவுசெய்த மொபைல் எண்ணை உள்ளிடவும்';

  @override
  String get sendOtp => 'OTP அனுப்பு';

  @override
  String get selectSubjectKey => 'தலைப்பைத் தேர்ந்தெடுக்கவும்';

  @override
  String resolvedIn(String time) {
    return '$time-இல் தீர்க்கப்பட்டது';
  }

  @override
  String get selectPriorityKey => 'முன்னுரிமையைத் தேர்ந்தெடுக்கவும்';

  @override
  String get priority => 'முன்னுரிமை';

  @override
  String get ticketCategory => 'டிக்கெட் வகை';

  @override
  String get fileSizeMustBeLess =>
      'கோப்பின் அளவு 5MB-க்குக் குறைவாக இருக்க வேண்டும்';

  @override
  String get pleaseAttachDocument => 'குறைந்தது ஒரு ஆவணத்தையாவது இணைக்கவும்';

  @override
  String get attachments => 'இணைப்புகள்';

  @override
  String get ticketFileInstructions =>
      '*பின்வரும் வடிவங்களில் கோப்புகளைப் பதிவேற்றவும்:\nGIF, JPG, JPEG, PNG, PDF, MP4. அனுமதிக்கப்பட்ட அதிகபட்ச கோப்பு\nஅளவு 5MB.';

  @override
  String get selectCategory => 'வகையைத் தேர்ந்தெடுக்கவும்';

  @override
  String get open => 'திறந்தவை';

  @override
  String get progress => 'செயல்பாட்டில்';

  @override
  String get closed => 'மூடப்பட்டவை';

  @override
  String get enquiryForms => 'விசாரணைப் படிவங்கள்';

  @override
  String get kerlaInternetWebsite => 'www.kerlainternet.com';

  @override
  String get forgotPasswordDescription =>
      'கவலை வேண்டாம்! கடவுச்சொல்லை மீட்டமைக்க உங்கள் பதிவுசெய்த பயனர்பெயரை உள்ளிடவும்.';

  @override
  String get ticketIdCopied => 'டிக்கெட் ID கிளிப்போர்டுக்கு நகலெடுக்கப்பட்டது';

  @override
  String get getOtp => 'OTP பெறு';

  @override
  String get passwordUpdatedSuccessfully =>
      'கடவுச்சொல் வெற்றிகரமாகப் புதுப்பிக்கப்பட்டது';

  @override
  String get passwordChangedLoginAgain =>
      'கடவுச்சொல் வெற்றிகரமாகப் புதுப்பிக்கப்பட்டது. புதிய கடவுச்சொல்லுடன் உள்நுழையவும்.';

  @override
  String get enterNewPassword => 'புதிய கடவுச்சொல்லை உள்ளிடவும்';

  @override
  String get enterConfirmPassword => 'கடவுச்சொல்லை மீண்டும் உள்ளிடவும்';

  @override
  String get resetPassword => 'கடவுச்சொல்லை மீட்டமை';

  @override
  String get otpResentSuccessfully => 'OTP மீண்டும் அனுப்பப்பட்டது';

  @override
  String get verifyYourAccount => 'உங்கள் கணக்கைச் சரிபார்க்கவும்';

  @override
  String weHaveSentOtpTo(String mobileNumber) {
    return '$mobileNumber என்ற எண்ணுக்கு 6 இலக்க சரிபார்ப்புக் குறியீட்டை அனுப்பியுள்ளோம்';
  }

  @override
  String get yourTicketHasBeenCreated =>
      'உங்கள் டிக்கெட் வெற்றிகரமாக உருவாக்கப்பட்டது!';

  @override
  String get ourSupportTeamWillGetBack =>
      'எங்கள் ஆதரவுக் குழு விரைவில் உங்களைத் தொடர்புகொள்ளும்';

  @override
  String get success => 'வெற்றி  🎉';

  @override
  String get filter => 'வடிகட்டு';

  @override
  String get verifyNow => 'இப்போது சரிபார்';

  @override
  String get resendOtp => 'OTP மீண்டும் அனுப்பு';

  @override
  String get all => 'அனைத்தும்';

  @override
  String get attachment => 'இணைப்பு';

  @override
  String get recharge => 'ரீசார்ஜ்';

  @override
  String get walletBalance => 'வாலெட் இருப்பு';

  @override
  String updatedDate(String date) {
    return '$date அன்று புதுப்பிக்கப்பட்டது';
  }

  @override
  String get topUp => 'டாப் அப்';

  @override
  String activeUntilDate(String date) {
    return '$date வரை செயலில்';
  }

  @override
  String daysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days நாட்கள் மீதம்',
      one: '1 நாள் மீதம்',
    );
    return '$_temp0';
  }

  @override
  String get planExpired => 'காலாவதியானது';

  @override
  String get planExpiresToday => 'இன்று காலாவதியாகும்';

  @override
  String expiredOnDate(String date) {
    return '$date அன்று காலாவதியானது';
  }

  @override
  String get amount => 'தொகை';

  @override
  String get speed => 'வேகம்';

  @override
  String get fpu => 'FPU';

  @override
  String get usage => 'பயன்பாடு';

  @override
  String packsActive(String count) {
    return '$count பேக் செயலில்';
  }

  @override
  String get viewUsage => 'பயன்பாட்டைக் காண்க';

  @override
  String get transactions => 'பரிவர்த்தனைகள்';

  @override
  String get invoice => 'விலைப்பட்டியல்';

  @override
  String get planChange => 'திட்ட மாற்றம்';

  @override
  String get seeAll => 'அனைத்தையும் காண்க';

  @override
  String get data => 'டேட்டா';

  @override
  String get validity => 'செல்லுபடி';

  @override
  String get choosePlan => 'திட்டத்தைத் தேர்ந்தெடுக்கவும்';

  @override
  String get fiberToHome => 'ஃபைபர் டு ஹோம்\n(FTTH)';

  @override
  String get internetLeasedLine => 'இன்டர்நெட் லீஸ்டு\nலைன் (IIL)';

  @override
  String get darkFiber => 'லீஸுக்கான டார்க்\nஃபைபர் (DFL)';

  @override
  String get coLocation => 'கோ-லொகேஷன்';

  @override
  String get wifiServices => 'WiFi சேவைகள்';

  @override
  String get ott => 'ஓவர்-தி-டாப்\n(OTT)';

  @override
  String get servicesOffered => 'வழங்கப்படும் சேவைகள்';

  @override
  String get activePackageTitle => 'செயலில் உள்ள பேக்கேஜ்';

  @override
  String get activeAddOns => 'செயலில் உள்ள ஆட்-ஆன்கள்';

  @override
  String addonServiceTitle(String serviceTypeName, String amount) {
    return '+$serviceTypeName   $amount';
  }

  @override
  String get activeStatus => 'செயலில்';

  @override
  String get inactiveStatus => 'செயலற்றது';

  @override
  String get sessionInformation => 'அமர்வு விவரங்கள்';

  @override
  String get startTime => 'தொடக்க நேரம்';

  @override
  String get endTime => 'முடிவு நேரம்';

  @override
  String get ongoing => 'நடப்பில்';

  @override
  String get duration => 'கால அளவு';

  @override
  String get dataUsage => 'டேட்டா பயன்பாடு';

  @override
  String get upload => 'பதிவேற்றம்';

  @override
  String get download => 'பதிவிறக்கம்';

  @override
  String get total => 'மொத்தம்';

  @override
  String valueInMb(String value) {
    return '$value MB';
  }

  @override
  String get networkDetails => 'நெட்வொர்க் விவரங்கள்';

  @override
  String get mac => 'MAC';

  @override
  String get framedIp => 'Framed-IP';

  @override
  String get framedIpv6Prefix => 'Framed-IPv6 Prefix';

  @override
  String get framedIpv6Delegated => 'Framed-IPv6 Delegated';

  @override
  String get weekly => 'வாராந்திர';

  @override
  String get day => 'நாள்';

  @override
  String get week => 'வாரம்';

  @override
  String get month => 'மாதம்';

  @override
  String valueInGb(String value) {
    return '$value GB';
  }

  @override
  String get sessionHistory => 'அமர்வு வரலாறு';

  @override
  String durationValue(String duration) {
    return 'கால அளவு : $duration';
  }

  @override
  String totalValueMb(String totalMb) {
    return 'மொத்தம் : $totalMb MB';
  }

  @override
  String get somethingWentWrong => 'ஏதோ தவறு நடந்துவிட்டது';

  @override
  String get retry => 'மீண்டும் முயற்சி';

  @override
  String get restartModem => 'மோடத்தை மறுதொடக்கம் செய்';

  @override
  String get noDataFound => 'தரவு எதுவும் இல்லை';

  @override
  String get modemRestartedSuccessfully =>
      'மோடம் வெற்றிகரமாக மறுதொடக்கம் செய்யப்பட்டது!';

  @override
  String get modemRestartedDescription =>
      'உங்கள் மோடம் மறுதொடக்கம் செய்யப்பட்டது. இணைப்பு மீட்டமைக்கப்பட்டு பயன்படுத்தத் தயாராக உள்ளது.';

  @override
  String get ok => 'சரி';

  @override
  String get restartFailed => 'மறுதொடக்கம் தோல்வியடைந்தது';

  @override
  String get restartFailedDescription =>
      'உங்கள் மோடத்தை மறுதொடக்கம் செய்ய முடியவில்லை. மீண்டும் முயற்சிக்கவும் அல்லது ஆதரவைத் தொடர்புகொள்ளவும்.';

  @override
  String get cancel => 'ரத்துசெய்';

  @override
  String get restartYourModem => 'உங்கள் மோடத்தை மறுதொடக்கம் செய்யுங்கள்';

  @override
  String get restartYourModemDescription =>
      'மோடத்தை மறுதொடக்கம் செய்வது இணைப்புச் சிக்கல்களைச் சரிசெய்து செயல்திறனை மேம்படுத்த உதவும்.\nஇதற்கு சுமார் 2-3 நிமிடங்கள் ஆகும்.';

  @override
  String get restartNow => 'இப்போது மறுதொடக்கம் செய்';

  @override
  String get restartingModem => 'மோடம் மறுதொடக்கம் செய்யப்படுகிறது';

  @override
  String get restartingModemDescription =>
      'உங்கள் மோடம் மறுதொடக்கம் செய்யப்படுகிறது... காத்திருக்கவும்.';

  @override
  String get restartingDots => 'மறுதொடக்கம் செய்யப்படுகிறது.....';

  @override
  String get rechargeSuccess => 'ரீசார்ஜ் வெற்றி';

  @override
  String get lastPaid => 'கடைசியாகச் செலுத்தியது';

  @override
  String get rechargeCountLabel => 'ரீசார்ஜ் எண்ணிக்கை';

  @override
  String rechargeCountTimes(String count) {
    return '$count முறை';
  }

  @override
  String get lastPlan => 'கடைசி திட்டம்';

  @override
  String get topupTo => 'டாப் அப் செய்யப்பட்டது';

  @override
  String get topupAmount => 'டாப் அப் தொகை';

  @override
  String get accountBalance => 'கணக்கு இருப்பு';

  @override
  String get topupMessage => 'டாப் அப் செய்தி';

  @override
  String get no => 'இல்லை';

  @override
  String get yes => 'ஆம்';

  @override
  String get rechargeCompletedSuccessfully =>
      'உங்கள் ரீசார்ஜ் வெற்றிகரமாக முடிந்தது';

  @override
  String get transactionDetailsTitle => 'பரிவர்த்தனை விவரங்கள்';

  @override
  String get orderTime => 'ஆர்டர் நேரம்';

  @override
  String get orderAmount => 'ஆர்டர் தொகை';

  @override
  String appReference(String appName) {
    return '$appName குறிப்பு';
  }

  @override
  String appStatus(String appName) {
    return '$appName நிலை';
  }

  @override
  String get txnReference => 'பரிவர்த்தனைக் குறிப்பு';

  @override
  String get responseMessage => 'பதில் செய்தி   ';

  @override
  String get paymentGateway => 'பேமெண்ட் கேட்வே';

  @override
  String get closeButton => 'மூடு';

  @override
  String get noTransactionsFound => 'பரிவர்த்தனைகள் எதுவும் இல்லை';

  @override
  String transactionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count பரிவர்த்தனைகள்',
      one: '1 பரிவர்த்தனை',
    );
    return '$_temp0';
  }

  @override
  String appNo(String appName) {
    return '$appName எண்';
  }

  @override
  String get package => 'பேக்கேஜ்';

  @override
  String get expireDate => 'காலாவதி தேதி';

  @override
  String get status => 'நிலை';

  @override
  String get paidOn => 'செலுத்திய தேதி';

  @override
  String get paidBy => 'செலுத்தியவர்';

  @override
  String get downloadInvoice => 'விலைப்பட்டியலைப் பதிவிறக்கு';

  @override
  String get faqs => 'அடிக்கடி கேட்கப்படும் கேள்விகள்';

  @override
  String get faqSectionAccount => 'கணக்கு';

  @override
  String get faqSectionPayments => 'கட்டணங்கள்';

  @override
  String get faqAccountQ1 => 'எனது பில்லை ஆன்லைனில் எப்படிச் செலுத்துவது?';

  @override
  String get faqAccountA1 =>
      '\"வாலெட் / கட்டணங்கள்\" என்பதற்குச் செல்லவும் → கட்டண முறையைத் தேர்ந்தெடுக்கவும் → செலுத்தத் தொடரவும்.';

  @override
  String get faqAccountQ2 => 'எந்தெந்த கட்டண முறைகள் ஏற்கப்படுகின்றன?';

  @override
  String get faqAccountA2 =>
      'கிரெடிட் கார்டு, டெபிட் கார்டு, UPI மற்றும் நெட் பேங்கிங் உள்ளிட்ட பல்வேறு கட்டண முறைகளை நாங்கள் ஏற்கிறோம்.';

  @override
  String get faqAccountQ3 =>
      'எனது இணைய வேகம் குறைவாக உள்ளது. நான் என்ன செய்ய வேண்டும்?';

  @override
  String get faqAccountA3 =>
      'உங்கள் இணைப்பைச் சரிபார்க்கவும், ரூட்டரை மறுதொடக்கம் செய்யவும், அல்லது உதவிக்கு எங்கள் ஆதரவுக் குழுவைத் தொடர்புகொள்ளவும்.';

  @override
  String get faqPaymentsQ1 => 'எனது பில்லை ஆன்லைனில் எப்படிச் செலுத்துவது?';

  @override
  String get faqPaymentsA1 =>
      '\"வாலெட் / கட்டணங்கள்\" என்பதற்குச் செல்லவும் → கட்டண முறையைத் தேர்ந்தெடுக்கவும் → செலுத்தத் தொடரவும்.';

  @override
  String get faqPaymentsQ2 => 'எந்தெந்த கட்டண முறைகள் ஏற்கப்படுகின்றன?';

  @override
  String get faqPaymentsA2 =>
      'கிரெடிட் கார்டு, டெபிட் கார்டு, UPI மற்றும் நெட் பேங்கிங் உள்ளிட்ட பல்வேறு கட்டண முறைகளை நாங்கள் ஏற்கிறோம்.';

  @override
  String get faqPaymentsQ3 =>
      'எனது இணைய வேகம் குறைவாக உள்ளது. நான் என்ன செய்ய வேண்டும்?';

  @override
  String get faqPaymentsA3 =>
      'உங்கள் இணைப்பைச் சரிபார்க்கவும், ரூட்டரை மறுதொடக்கம் செய்யவும், அல்லது உதவிக்கு எங்கள் ஆதரவுக் குழுவைத் தொடர்புகொள்ளவும்.';

  @override
  String get notification => 'அறிவிப்பு';

  @override
  String get promoAndOffer => 'ப்ரோமோ & ஆஃபர்';

  @override
  String get recently => 'சமீபத்தில்';

  @override
  String get yesterday => 'நேற்று';

  @override
  String get clearAll => 'அனைத்தையும் அழி';

  @override
  String get accountVerification => 'கணக்குச் சரிபார்ப்பு';

  @override
  String get accountVerificationMessage =>
      'உங்கள் நண்பருக்கு ஒரு பேக்கேஜைப் பரிசளிக்க உங்கள் கணக்கைச் சரிபார்க்கவும்.';

  @override
  String get bestDealTitle => 'சிறந்த டீல் அன்லிமிடெட் கால்! 🥰';

  @override
  String get bestDealMessage =>
      'இந்த அற்புதமான டீலைத் தவறவிடாதீர்கள்! எந்த ஆபரேட்டருக்கும் 24 மணி நேரமும் அன்லிமிடெட் அழைப்புகளை வழங்குவதில் மகிழ்ச்சி அடைகிறோம். நேரம் அல்லது செலவு பற்றிக் கவலைப்படாமல் உங்கள் அன்புக்குரியவர்களுடனோ சக ஊழியர்களுடனோ எப்போது வேண்டுமானாலும் பேசலாம்.';

  @override
  String get getItNow => 'இப்போதே பெறுங்கள்';

  @override
  String get chatWithUs => 'எங்களுடன் அரட்டையடிக்கவும்';

  @override
  String get chatwithAI => 'AI உடன் அரட்டையடிக்கவும்';

  @override
  String aboutBrand(Object brandName) {
    return '$brandName பற்றி';
  }

  @override
  String get notifications => 'அறிவிப்புகள்';

  @override
  String get youDontHaveAnyNotificationsYet =>
      'உங்களுக்கு இதுவரை அறிவிப்புகள் எதுவும் இல்லை.';

  @override
  String get appInformation => 'ஆப் விவரங்கள்';

  @override
  String get appVersion => 'ஆப் பதிப்பு';

  @override
  String get copyright => 'பதிப்புரிமை';

  @override
  String get legal => 'சட்டம்';

  @override
  String get termsOfService => 'சேவை விதிமுறைகள்';

  @override
  String get privacyPolicy => 'தனியுரிமைக் கொள்கை';

  @override
  String get support => 'ஆதரவு';

  @override
  String get contactUs => 'எங்களைத் தொடர்புகொள்ள';

  @override
  String get aboutApp => 'ஆப் பற்றி';

  @override
  String get appDescription =>
      'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting';

  @override
  String get mission => 'நோக்கம்';

  @override
  String get missionDescription =>
      'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting';

  @override
  String get achievements => 'சாதனைகள்';

  @override
  String get achievementsDescription =>
      'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting';

  @override
  String get appUpdateCheck => 'ஆப் புதுப்பிப்புச் சரிபார்ப்பு';

  @override
  String get currentVersion => 'தற்போதைய பதிப்பு';

  @override
  String get updateStatus => 'புதுப்பிப்பு நிலை';

  @override
  String get upToDate => 'புதுப்பித்த நிலையில்';

  @override
  String get noNewUpdatesAvailable => 'புதிய புதுப்பிப்புகள் எதுவும் இல்லை';

  @override
  String get appIsUpToDateMessage =>
      'உங்கள் ஆப் புதுப்பித்த நிலையில் உள்ளது. புதிய பதிப்பு கிடைக்கும்போது உங்களுக்குத் தெரிவிப்போம்.';

  @override
  String get checkForUpdate => 'புதுப்பிப்பைச் சரிபார்';

  @override
  String versionLabel(String version) {
    return 'பதிப்பு $version';
  }

  @override
  String get securitySettings => 'பாதுகாப்பு அமைப்புகள்';

  @override
  String get changeYourPassword => 'உங்கள் கடவுச்சொல்லை மாற்றவும்';

  @override
  String get otpVerifiedSuccessfully => 'OTP வெற்றிகரமாகச் சரிபார்க்கப்பட்டது';

  @override
  String get verifyOtp => 'OTP சரிபார்';

  @override
  String get mandatoryPasswordChangeDescription =>
      'உங்கள் பாதுகாப்பிற்காக, தொடர்வதற்கு முன் கடவுச்சொல்லை மாற்றவும்.';

  @override
  String changeAppPortalPassword(String appName) {
    return '$appName போர்ட்டல் கடவுச்சொல்லை மாற்று';
  }

  @override
  String get changeInternetPassword => 'இணையக் கடவுச்சொல்லை மாற்று';

  @override
  String get changeSsidPassword => 'SSID கடவுச்சொல்லை மாற்று';

  @override
  String get changeWifiPassword => 'WiFi கடவுச்சொல்லை மாற்று';

  @override
  String get currentPassword => 'தற்போதைய கடவுச்சொல்';

  @override
  String get newPassword => 'புதிய கடவுச்சொல்';

  @override
  String get confirmNewPassword => 'புதிய கடவுச்சொல்லை உறுதிப்படுத்து';

  @override
  String get enterYourPassword => 'உங்கள் கடவுச்சொல்லை உள்ளிடவும்';

  @override
  String get enterNewPasswordHint => 'புதிய கடவுச்சொல்லை உள்ளிடவும்';

  @override
  String get confirmNewPasswordHint => 'புதிய கடவுச்சொல்லை உறுதிப்படுத்து';

  @override
  String get updatePassword => 'கடவுச்சொல்லைப் புதுப்பி';

  @override
  String get forgotPasswordLower => 'கடவுச்சொல் மறந்துவிட்டது';

  @override
  String get passwordUpdatedSuccessfullyTitle =>
      'கடவுச்சொல் வெற்றிகரமாகப்\n புதுப்பிக்கப்பட்டது 🎉';

  @override
  String get passwordUpdatedSuccessfullyDescription =>
      'உங்கள் கடவுச்சொல் மாற்றப்பட்டது. நீங்கள் பாதுகாப்பு அமைப்புகளுக்குத் திருப்பி அனுப்பப்படுவீர்கள்.';

  @override
  String get loginNow => 'இப்போது உள்நுழை';

  @override
  String get changePassword => 'கடவுச்சொல்லை மாற்று';

  @override
  String get didntReceiveCode => 'குறியீடு கிடைக்கவில்லையா?';

  @override
  String get language => 'மொழி';

  @override
  String get searchLanguage => 'மொழியைத் தேடு';

  @override
  String get languageChoice => 'மொழித் தேர்வு';

  @override
  String get settings => 'அமைப்புகள்';

  @override
  String get notificationsSettings => 'அறிவிப்பு அமைப்புகள்';

  @override
  String get accountInformation => 'கணக்கு விவரங்கள்';

  @override
  String get personalInformation => 'தனிப்பட்ட விவரங்கள்';

  @override
  String get subscriberId => 'சந்தாதாரர் ID';

  @override
  String get username => 'பயனர்பெயர்';

  @override
  String get name => 'பெயர்';

  @override
  String get mobileNo => 'மொபைல் எண்';

  @override
  String get address => 'முகவரி';

  @override
  String get accountDetails => 'கணக்கு விவரங்கள்';

  @override
  String get kycIdProof => 'KYC/ID சான்று';

  @override
  String get subscription => 'சந்தா';

  @override
  String get accountStatus => 'கணக்கு நிலை';

  @override
  String get onlineStatus => 'ஆன்லைன் நிலை';

  @override
  String get taxInformation => 'வரி விவரங்கள்';

  @override
  String get pan => 'PAN';

  @override
  String get gst => 'GST';

  @override
  String get notAvailable => 'கிடைக்கவில்லை';

  @override
  String get lnpContactDetails => 'LNP தொடர்பு விவரங்கள்';

  @override
  String get lnpName => 'LNP பெயர்';

  @override
  String get email => 'மின்னஞ்சல்';

  @override
  String get lnpAddress => 'LNP முகவரி';

  @override
  String get myProfile => 'எனது சுயவிவரம்';

  @override
  String get account => 'கணக்கு';

  @override
  String get myTickets => 'எனது டிக்கெட்டுகள்';

  @override
  String get logout => 'வெளியேறு';

  @override
  String get logoutConfirmTitle => 'நிச்சயமாக வெளியேற விரும்புகிறீர்களா?';

  @override
  String get logoutConfirmDescription =>
      'இது உங்களை உள்நுழைவுத் திரைக்குத் திருப்பி அனுப்பும்.';

  @override
  String idLabel(String id) {
    return 'ID : $id';
  }

  @override
  String get loadingText => 'ஏற்றப்படுகிறது...';

  @override
  String get deviceManagement => 'சாதன மேலாண்மை';

  @override
  String get connectedDevices => 'இணைக்கப்பட்ட சாதனங்கள்';

  @override
  String lastSync(String time) {
    return 'கடைசி ஒத்திசைவு: $time';
  }

  @override
  String get justNow => 'இப்போது';

  @override
  String minutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count நிமிடங்கள் முன்பு',
      one: '1 நிமிடம் முன்பு',
    );
    return '$_temp0';
  }

  @override
  String hoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count மணி நேரம் முன்பு',
      one: '1 மணி நேரம் முன்பு',
    );
    return '$_temp0';
  }

  @override
  String daysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count நாட்கள் முன்பு',
      one: '1 நாள் முன்பு',
    );
    return '$_temp0';
  }

  @override
  String get noConnectedDevices => 'தற்போது சாதனங்கள் எதுவும் இணைக்கப்படவில்லை';

  @override
  String get selfCareTools => 'சுய சேவை/கருவிகள்';

  @override
  String get restartModemRefreshConnection =>
      'மோடம் மறுதொடக்கம்/இணைப்பைப் புதுப்பி';

  @override
  String get networkHealthCheck => 'நெட்வொர்க் நிலைச் சோதனை';

  @override
  String get pingSpeedTest => 'பிங் / வேகச் சோதனை';

  @override
  String get manageYourConnectedDevices =>
      'இணைக்கப்பட்ட சாதனங்களை நிர்வகிக்கவும்';

  @override
  String get changeSsidWifiPassword => 'SSID / Wi-Fi கடவுச்சொல்லை மாற்று';

  @override
  String get speedTest => 'வேகச் சோதனை';

  @override
  String get server => 'சர்வர்';

  @override
  String get location => 'இடம்';

  @override
  String get uploadSpeed => 'பதிவேற்றம்';

  @override
  String get downloadSpeed => 'பதிவிறக்கம்';

  @override
  String get ping => 'பிங்';

  @override
  String get startSpeedTest => 'வேகச் சோதனையைத் தொடங்கு';

  @override
  String get selectPriority => 'முன்னுரிமையைத் தேர்ந்தெடுக்கவும்';

  @override
  String get errorLoadingPriorities => 'முன்னுரிமைகளை ஏற்றுவதில் பிழை';

  @override
  String get noPrioritiesAvailable => 'முன்னுரிமைகள் எதுவும் இல்லை';

  @override
  String get selectSubject => 'தலைப்பைத் தேர்ந்தெடுக்கவும்';

  @override
  String get selectSubjectHint => 'தலைப்பைத் தேர்ந்தெடுக்கவும்';

  @override
  String get errorLoadingSubjects => 'தலைப்புகளை ஏற்றுவதில் பிழை';

  @override
  String get noMatchingItemsFound => 'பொருந்தும் உருப்படிகள் எதுவும் இல்லை';

  @override
  String get noSubjectsAvailable => 'தலைப்புகள் எதுவும் இல்லை';

  @override
  String get selectSubscriber => 'சந்தாதாரரைத் தேர்ந்தெடுக்கவும்';

  @override
  String get searchSubscriber => 'சந்தாதாரரைத் தேடு';

  @override
  String get noSubscribersAvailable => 'சந்தாதாரர்கள் எவரும் இல்லை';

  @override
  String get addNote => 'குறிப்பைச் சேர்';

  @override
  String get visibilityPermission => 'பார்வை அனுமதி';

  @override
  String get note => 'குறிப்பு';

  @override
  String get enterYourNoteHere => 'உங்கள் குறிப்பை இங்கே உள்ளிடவும்...';

  @override
  String get remarksMustBeAtLeast10Characters =>
      'கருத்துகள் குறைந்தது 10 எழுத்துகள் இருக்க வேண்டும்';

  @override
  String get saveNote => 'குறிப்பைச் சேமி';

  @override
  String get successTitle => 'வெற்றி  🎉';

  @override
  String get ticketCreatedSuccessfully =>
      'உங்கள் டிக்கெட் வெற்றிகரமாக உருவாக்கப்பட்டது!';

  @override
  String get supportTeamWillGetBack =>
      'எங்கள் ஆதரவுக் குழு விரைவில் உங்களைத் தொடர்புகொள்ளும்';

  @override
  String get ticketIdCopiedToClipboard =>
      'டிக்கெட் ID கிளிப்போர்டுக்கு நகலெடுக்கப்பட்டது';

  @override
  String get returnToHomepage => 'முகப்புப் பக்கத்திற்குத் திரும்பு';

  @override
  String get createTicket => 'டிக்கெட் உருவாக்கு';

  @override
  String get ticketCategoryLabel => 'டிக்கெட் வகை *';

  @override
  String get complaintRegistration => 'புகார் பதிவு';

  @override
  String get request => 'கோரிக்கை';

  @override
  String get selectSubjectLabel => 'தலைப்பைத் தேர்ந்தெடுக்கவும் *';

  @override
  String get selectSubjectHintText => 'தலைப்பைத் தேர்ந்தெடுக்கவும்';

  @override
  String get selectPriorityLabel => 'முன்னுரிமையைத் தேர்ந்தெடுக்கவும் *';

  @override
  String get selectPriorityHintText => 'முன்னுரிமையைத் தேர்ந்தெடுக்கவும்';

  @override
  String get remarks => 'கருத்துகள்';

  @override
  String get remarksHint => 'கருத்துகள்';

  @override
  String get attachmentsLabel => 'இணைப்புகள் *';

  @override
  String get pleaseAttachAtLeastOneDocument =>
      'குறைந்தது ஒரு ஆவணத்தையாவது இணைக்கவும்';

  @override
  String get fileFormatInstructions =>
      '*பின்வரும் வடிவங்களில் கோப்புகளைப் பதிவேற்றவும்:\nGIF, JPG, JPEG, PNG, PDF, MP4. அனுமதிக்கப்பட்ட அதிகபட்ச கோப்பு\nஅளவு 5MB.';

  @override
  String get fileSizeMustBeLessThan5MB =>
      'கோப்பின் அளவு 5MB-க்குக் குறைவாக இருக்க வேண்டும்';

  @override
  String errorPickingFile(String error) {
    return 'கோப்பைத் தேர்ந்தெடுப்பதில் பிழை: $error';
  }

  @override
  String get submit => 'சமர்ப்பி';

  @override
  String ticketIdTitle(String ticketId) {
    return 'டிக்கெட் ID #$ticketId';
  }

  @override
  String get noSubject => 'தலைப்பு இல்லை';

  @override
  String get noteSavedSuccessfully => 'குறிப்பு வெற்றிகரமாகச் சேமிக்கப்பட்டது';

  @override
  String get routerImage => 'ரூட்டர் படம்';

  @override
  String get document => 'ஆவணம்';

  @override
  String get video => 'வீடியோ';

  @override
  String get youSender => 'நீங்கள்';

  @override
  String get supportSender => 'ஆதரவு';

  @override
  String get searchTickets => 'டிக்கெட்டுகளைத் தேடு';

  @override
  String get noTickets => 'டிக்கெட்டுகள் இல்லை';

  @override
  String ticketIdFormat(String id) {
    return 'டிக்கெட் ID #$id';
  }

  @override
  String get ticketIdEmpty => 'டிக்கெட் ID #--';

  @override
  String get priorityLabel => 'முன்னுரிமை';

  @override
  String get priorityInstant => 'உடனடி';

  @override
  String get priorityHigh => 'உயர்';

  @override
  String get priorityMedium => 'நடுத்தர';

  @override
  String get priorityLow => 'குறைந்த';

  @override
  String get statusOpen => 'திறந்தவை';

  @override
  String get statusProgress => 'செயல்பாட்டில்';

  @override
  String get statusClosed => 'மூடப்பட்டவை';

  @override
  String get statusResolved => 'தீர்க்கப்பட்டது';

  @override
  String get amountTopUp => 'தொகை டாப் அப்';

  @override
  String get enterAmount => 'தொகையை உள்ளிடவும்';

  @override
  String get accountBalanceLabel => 'கணக்கு இருப்பு : ';

  @override
  String get quickRecharge => 'விரைவு ரீசார்ஜ்';

  @override
  String get selectPaymentGateway => 'பேமெண்ட் கேட்வேயைத் தேர்ந்தெடுக்கவும்';

  @override
  String get processToPay => 'செலுத்தத் தொடரவும்';

  @override
  String get pleaseEnterAnAmount => 'ஒரு தொகையை உள்ளிடவும்';

  @override
  String get pleaseEnterAValidAmount => 'சரியான தொகையை உள்ளிடவும்';

  @override
  String get noPaymentGatewaysAvailable =>
      'தற்போது பேமெண்ட் கேட்வேகள் எதுவும் இல்லை';

  @override
  String get pleaseSelectAPaymentGateway =>
      'ஒரு பேமெண்ட் கேட்வேயைத் தேர்ந்தெடுக்கவும்';

  @override
  String get paymentCancelled => 'கட்டணம் ரத்துசெய்யப்பட்டது';

  @override
  String get topUpSuccessful => 'டாப் அப் வெற்றி!';

  @override
  String get topUpSuccessMessage =>
      'நன்றி. பின்வரும் விவரங்களுடன் உங்கள் கட்டணம் வெற்றிகரமாகப் பெறப்பட்டது. இந்தக் கோரிக்கை தொடர்பான எந்தக் கேள்விக்கும் உங்கள் பரிவர்த்தனைக் குறிப்பு எண்ணைக் குறிப்பிடவும்.';

  @override
  String get topUpNote =>
      'குறிப்பு : 3 வேலை நாட்களுக்குள் தொகை உங்கள் Rconverge பில்லிங் கணக்கில் வரவு வைக்கப்படும்';

  @override
  String get topUpFailed => 'டாப் அப் தோல்வியடைந்தது';

  @override
  String topUpFailedMessage(String amount) {
    return 'உங்கள் $amount ரீசார்ஜை முடிக்க முடியவில்லை.';
  }

  @override
  String get topUpFailedRetryMessage =>
      'உங்கள் கட்டண முறை அல்லது நெட்வொர்க் இணைப்பைச் சரிபார்த்து மீண்டும் முயற்சிக்கவும்.';

  @override
  String get transactionDate => 'பரிவர்த்தனை தேதி';

  @override
  String get paymentAmountRs => 'கட்டணத் தொகை (ரூ)';

  @override
  String get payment => 'கட்டணம்';

  @override
  String get cancelPaymentTitle => 'கட்டணத்தை ரத்துசெய்யவா?';

  @override
  String get cancelPaymentMessage =>
      'இந்தக் கட்டணத்தை நிச்சயமாக ரத்துசெய்ய விரும்புகிறீர்களா?';

  @override
  String get filterBySpeed => 'வேகத்தின்படி வடிகட்டு';

  @override
  String get clear => 'அழி';

  @override
  String get search => 'தேடு';

  @override
  String mbps(int speed) {
    return '$speed Mbps';
  }

  @override
  String get changePlan => 'திட்டத்தை மாற்று';

  @override
  String get allPlans => 'அனைத்தும்';

  @override
  String get ottPlans => 'OTT திட்டங்கள்';

  @override
  String get searchPlan => 'திட்டத்தைத் தேடு';

  @override
  String get changePackage => 'பேக்கேஜை மாற்று';

  @override
  String get updatePackage => 'பேக்கேஜைப் புதுப்பி';

  @override
  String get noPackagesAvailable => 'பேக்கேஜ்கள் எதுவும் இல்லை';

  @override
  String get payNow => 'இப்போது செலுத்து';

  @override
  String get rechargeSuccessful => 'ரீசார்ஜ் வெற்றி!';

  @override
  String rechargeSuccessMessage(String amount) {
    return 'உங்கள் $amount ரீசார்ஜ் வெற்றிகரமாக முடிந்தது.';
  }

  @override
  String transactionId(String txnId) {
    return 'பரிவர்த்தனை ID: $txnId';
  }

  @override
  String get rechargeFailed => 'ரீசார்ஜ் தோல்வியடைந்தது';

  @override
  String rechargeFailedMessage(String amount) {
    return 'உங்கள் $amount ரீசார்ஜை முடிக்க முடியவில்லை.';
  }

  @override
  String get rechargePaymentCancelled => 'ரீசார்ஜ் கட்டணம் ரத்துசெய்யப்பட்டது';

  @override
  String rechargeFailedError(String error) {
    return 'ரீசார்ஜ் தோல்வியடைந்தது: $error';
  }

  @override
  String get paymentMethod => 'கட்டண முறை';

  @override
  String get next => 'அடுத்து';

  @override
  String get noInvoicesFound => 'விலைப்பட்டியல்கள் எதுவும் இல்லை';

  @override
  String get invoiceNo => 'விலைப்பட்டியல் எண் : ';

  @override
  String get amountLabel => 'தொகை : ';

  @override
  String get dateLabel => 'தேதி : ';

  @override
  String introducingApp(String appName) {
    return '$appName அறிமுகம்';
  }

  @override
  String get getStarted => 'தொடங்குவோம்';

  @override
  String get back => 'பின்செல்';

  @override
  String get saveAndContinue => 'சேமித்துத் தொடர்';

  @override
  String get agnpEnquiry => 'AGNP விசாரணை';

  @override
  String get previewStep => '3. முன்னோட்டம்';

  @override
  String get companyInformation => 'நிறுவன விவரங்கள்';

  @override
  String get geographicInformation => 'புவியியல் விவரங்கள்';

  @override
  String get companyInformationStep => '1. நிறுவன விவரங்கள்';

  @override
  String get geographicInformationStep => '2. புவியியல் விவரங்கள்';

  @override
  String get currentlyAssociatedWithISP =>
      'தற்போது வேறு ஏதேனும் ISP உடன் தொடர்பு உள்ளதா?';

  @override
  String get agnpName => 'AGNP பெயர்*';

  @override
  String get enterAgnpName => 'AGNP பெயரை உள்ளிடவும்';

  @override
  String get agnpContactName => 'AGNP தொடர்பு நபர் பெயர்*';

  @override
  String get enterAgnpContactName => 'AGNP தொடர்பு நபர் பெயரை உள்ளிடவும்';

  @override
  String get agnpMobileNumber => 'AGNP மொபைல் எண்*';

  @override
  String get enterAgnpMobileNumber => 'AGNP மொபைல் எண்ணை உள்ளிடவும்';

  @override
  String get agnpAlternativeMobileNumber => 'AGNP மாற்று மொபைல் எண்';

  @override
  String get enterAgnpAlternativeMobileNumber =>
      'AGNP மாற்று மொபைல் எண்ணை உள்ளிடவும்';

  @override
  String get landlineNumber => 'லேண்ட்லைன் எண்';

  @override
  String get enterLandlineNumber => 'லேண்ட்லைன் எண்ணை உள்ளிடவும்';

  @override
  String get agnpEmail => 'AGNP மின்னஞ்சல்*';

  @override
  String get enterAgnpEmail => 'AGNP மின்னஞ்சலை உள்ளிடவும்';

  @override
  String get agnpFullAddress => 'AGNP முழு முகவரி*';

  @override
  String get enterAgnpFullAddress => 'AGNP முழு முகவரியை உள்ளிடவும்';

  @override
  String get agnpLocation => 'AGNP இடம்';

  @override
  String get enterAgnpLocation => 'AGNP இடத்தை உள்ளிடவும்';

  @override
  String get agnpLocationLatitude => 'AGNP இடத்தின் அட்சரேகை';

  @override
  String get enterAgnpLocationLatitude => 'AGNP இடத்தின் அட்சரேகையை உள்ளிடவும்';

  @override
  String get agnpLocationLongitude => 'AGNP இடத்தின் தீர்க்கரேகை';

  @override
  String get enterAgnpLocationLongitude =>
      'AGNP இடத்தின் தீர்க்கரேகையை உள்ளிடவும்';

  @override
  String get agnpPincode => 'AGNP பின்கோடு*';

  @override
  String get enterAgnpPincode => 'AGNP பின்கோடை உள்ளிடவும்';

  @override
  String get successMessage => 'வெற்றி';

  @override
  String get bplSubscriptionEnquiry => 'BPL சந்தா விசாரணை';

  @override
  String get personalInformationStep => '1. தனிப்பட்ட விவரங்கள்';

  @override
  String get addressInformationStep => '2. முகவரி விவரங்கள்';

  @override
  String get addressInformation => 'முகவரி விவரங்கள்';

  @override
  String get rationCardHolderName => 'ரேஷன் கார்டுதாரரின் பெயர்*';

  @override
  String get enterRationCardHolderName =>
      'ரேஷன் கார்டுதாரரின் பெயரை உள்ளிடவும்';

  @override
  String get aadharLinkedMobileNumber =>
      'ரேஷன் கார்டுதாரரின் ஆதாருடன் இணைக்கப்பட்ட மொபைல் எண்*';

  @override
  String get enterMobileNumber => 'மொபைல் எண்ணை உள்ளிடவும்';

  @override
  String get ksebConsumerNo => 'KSEB நுகர்வோர் எண்*';

  @override
  String get subscriptionType => 'சந்தா வகை';

  @override
  String get sme => 'SME';

  @override
  String get ews => 'EWS';

  @override
  String get planType => 'திட்ட வகை';

  @override
  String get searchPackage => 'பேக்கேஜைத் தேடு';

  @override
  String get fup => 'FUP';

  @override
  String get unlimited => 'அன்லிமிடெட்';

  @override
  String get upgradePlan => 'திட்டத்தை மேம்படுத்து';

  @override
  String get enterKsebConsumerNo => 'KSEB நுகர்வோர் எண்ணை உள்ளிடவும்';

  @override
  String get aadharNumberOfRationCardHolder => 'ரேஷன் கார்டுதாரரின் ஆதார் எண்*';

  @override
  String get enterAadharNumberOfRationCardHolder =>
      'ரேஷன் கார்டுதாரரின் ஆதார் எண்ணை உள்ளிடவும்';

  @override
  String get installationAddress => 'நிறுவல் முகவரி*';

  @override
  String get enterInstallationAddress => 'நிறுவல் முகவரியை உள்ளிடவும்';

  @override
  String get pincode => 'பின்கோடு*';

  @override
  String get enterPincode => 'பின்கோடை உள்ளிடவும்';

  @override
  String get referralCode => 'பரிந்துரைக் குறியீடு';

  @override
  String get enterReferralCode => 'பரிந்துரைக் குறியீட்டை உள்ளிடவும்';

  @override
  String declarationConsent(String appName) {
    return 'மேலே கொடுக்கப்பட்ட மொபைல் எண்ணில் $appName அல்லது அதன் சார்பில் புதுப்பிப்புகள், செய்திமடல்கள் மற்றும் பிற முக்கியத் தகவல்கள் தொடர்பான அழைப்புகள், குறுஞ்செய்திகள், WhatsApp மற்றும் மின்னஞ்சல்களைப் பெற இதன்மூலம் நான் ஒப்புதல் அளிக்கிறேன்.';
  }

  @override
  String get darkFibreEnquiry => 'டார்க் ஃபைபர் விசாரணை';

  @override
  String get darkFibrePreviewStep => '2. முன்னோட்டம்';

  @override
  String get documentsCollection => 'ஆவணச் சேகரிப்பு';

  @override
  String get documentsCollectionStep => '2. ஆவணச் சேகரிப்பு';

  @override
  String get uploadInternetServiceLicense =>
      'இணைய சேவை உரிமத்தைப் பதிவேற்றவும் *';

  @override
  String get selectFileHere => 'கோப்பை இங்கே தேர்ந்தெடுக்கவும்';

  @override
  String get areaTelecomServiceProvided =>
      'தொலைத்தொடர்பு சேவை வழங்கப்படும் பகுதி/வட்டம்';

  @override
  String get enterAreaTelecomServiceProvided =>
      'தொலைத்தொடர்பு சேவை வழங்கப்படும் பகுதி/வட்டத்தை உள்ளிடவும்';

  @override
  String get uploadExperienceCertificate =>
      'அனுபவத்தை உறுதிப்படுத்தும் சான்றிதழைப் பதிவேற்றவும்';

  @override
  String get behalfLeaseCompany => 'லீஸ் நிறுவனம் M/S சார்பாக';

  @override
  String get enterBehalfLeaseCompany =>
      'உள்ளிடவும் - லீஸ் நிறுவனம் M/S சார்பாக';

  @override
  String get uploadCoveringLetter => 'கவரிங் லெட்டரைப் பதிவேற்றவும்';

  @override
  String get downloadCoveringLetterFormat =>
      'கவரிங் லெட்டர் வடிவத்தைப் பதிவிறக்கவும்';

  @override
  String get uploadRouteLeaseCopy =>
      'ரூட் லீஸ் நகலின் விவரங்களைப் பதிவேற்றவும்';

  @override
  String get downloadRouteLeaseFormat => 'ரூட் லீஸ் வடிவத்தைப் பதிவிறக்கவும்';

  @override
  String get nameOfTheFirm => 'நிறுவனத்தின் பெயர்*';

  @override
  String get enterNameOfTheFirm => 'நிறுவனத்தின் பெயரை உள்ளிடவும்';

  @override
  String get fullAddress => 'முழு முகவரி';

  @override
  String get enterFullAddress => 'முழு முகவரியை உள்ளிடவும்';

  @override
  String get firmPhoneNumber => 'நிறுவனத்தின் தொலைபேசி எண்*';

  @override
  String get enterFirmPhoneNumber => 'நிறுவனத்தின் தொலைபேசி எண்ணை உள்ளிடவும்';

  @override
  String get firmEmail => 'நிறுவனத்தின் மின்னஞ்சல்*';

  @override
  String get enterFirmEmail => 'நிறுவனத்தின் மின்னஞ்சலை உள்ளிடவும்';

  @override
  String get contactPersonName => 'தொடர்பு நபர் பெயர்*';

  @override
  String get enterContactPersonName => 'தொடர்பு நபர் பெயரை உள்ளிடவும்';

  @override
  String get contactPersonPhoneNumber => 'தொடர்பு நபர் தொலைபேசி எண்*';

  @override
  String get enterContactPersonPhoneNumber =>
      'தொடர்பு நபர் தொலைபேசி எண்ணை உள்ளிடவும்';

  @override
  String get contactPersonEmail => 'தொடர்பு நபர் மின்னஞ்சல்*';

  @override
  String get enterContactPersonEmail => 'தொடர்பு நபர் மின்னஞ்சலை உள்ளிடவும்';

  @override
  String get purposeOfLeasing => 'லீஸின் நோக்கம்';

  @override
  String get enterPurposeOfLeasing => 'லீஸின் நோக்கத்தை உள்ளிடவும்';

  @override
  String get home => 'முகப்பு';

  @override
  String get corporate => 'கார்ப்பரேட்';

  @override
  String get government => 'அரசு';

  @override
  String get bplEnquiry => 'BPL விசாரணை';

  @override
  String get lnpEnquiry => 'LNP விசாரணை';

  @override
  String get governmentEnquiry => 'அரசு விசாரணை';

  @override
  String get corporateEnquiry => 'கார்ப்பரேட் விசாரணை';

  @override
  String get letsGetToKnowYouStep => '1. உங்களைப் பற்றித் தெரிந்துகொள்வோம்';

  @override
  String get whereShouldWeBringInternetStep =>
      '2. இணையத்தை எங்கே கொண்டு வர வேண்டும்?';

  @override
  String get firstName => 'முதல் பெயர்*';

  @override
  String get enterFirstName => 'முதல் பெயரை உள்ளிடவும்';

  @override
  String get lastName => 'கடைசிப் பெயர்*';

  @override
  String get enterLastName => 'கடைசிப் பெயரை உள்ளிடவும்';

  @override
  String get mobileNumber => 'மொபைல் எண்*';

  @override
  String get enterMobileNumber2 => 'மொபைல் எண்ணை உள்ளிடவும்';

  @override
  String get emailId => 'மின்னஞ்சல் ID*';

  @override
  String get enterEmailId => 'மின்னஞ்சல் ID-ஐ உள்ளிடவும்';

  @override
  String get companyName => 'நிறுவனத்தின் பெயர்';

  @override
  String get enterCompanyName => 'நிறுவனத்தின் பெயரை உள்ளிடவும்';

  @override
  String get industry => 'தொழில்துறை*';

  @override
  String get selectIndustry => 'தொழில்துறையைத் தேர்ந்தெடுக்கவும்';

  @override
  String get service => 'சேவை*';

  @override
  String get selectService => 'சேவையைத் தேர்ந்தெடுக்கவும்';

  @override
  String get homeEnquiry => 'வீட்டு இணைப்பு விசாரணை';

  @override
  String get homePreviewStep => '4. முன்னோட்டம்';

  @override
  String get howCanWeReachYouStep => '3. உங்களை எப்படித் தொடர்புகொள்வது?';

  @override
  String get locationLabel => 'இடம்*';

  @override
  String get enterLocation => 'இடத்தை உள்ளிடவும்';

  @override
  String get lnpEnquiryHeading =>
      'லோக்கல் கனெக்டிவிட்டி நெட்வொர்க் பார்ட்னர் விசாரணை';

  @override
  String get partnerMobileNumber => 'பார்ட்னர் மொபைல் எண்*';

  @override
  String get partnerEmail => 'பார்ட்னர் மின்னஞ்சல்*';

  @override
  String get enterPartnerEmail => 'பார்ட்னர் மின்னஞ்சலை உள்ளிடவும்';

  @override
  String get partnerFullAddress => 'பார்ட்னர் முழு முகவரி*';

  @override
  String get enterPartnerFullAddress => 'பார்ட்னர் முழு முகவரியை உள்ளிடவும்';

  @override
  String get partnerLocation => 'பார்ட்னர் இடம்';

  @override
  String get enterPartnerLocation => 'பார்ட்னர் இடத்தை உள்ளிடவும்';

  @override
  String get partnerLocationLatitude => 'பார்ட்னர் இடத்தின் அட்சரேகை';

  @override
  String get enterPartnerLocationLatitude =>
      'பார்ட்னர் இடத்தின் அட்சரேகையை உள்ளிடவும்';

  @override
  String get partnerLocationLongitude => 'பார்ட்னர் இடத்தின் தீர்க்கரேகை';

  @override
  String get enterPartnerLocationLongitude =>
      'பார்ட்னர் இடத்தின் தீர்க்கரேகையை உள்ளிடவும்';

  @override
  String get partnerPincode => 'பார்ட்னர் பின்கோடு*';

  @override
  String get enterPartnerPincode => 'பார்ட்னர் பின்கோடை உள்ளிடவும்';

  @override
  String get uploadCableTvRegistrationLicense =>
      'கேபிள் TV பதிவு உரிமத்தைப் பதிவேற்றவும்*';

  @override
  String get totalCableTvSubscriber =>
      'தற்போதுள்ள மொத்த கேபிள் TV சந்தாதாரர்கள்*';

  @override
  String get enterTotalCableTvSubscriber =>
      'தற்போதுள்ள மொத்த கேபிள் TV சந்தாதாரர் எண்ணிக்கையை உள்ளிடவும்';

  @override
  String get totalInternetSubscriber => 'தற்போதுள்ள மொத்த இணைய சந்தாதாரர்கள்*';

  @override
  String get enterTotalInternetSubscriber =>
      'தற்போதுள்ள மொத்த இணைய சந்தாதாரர் எண்ணிக்கையை உள்ளிடவும்';

  @override
  String get totalFibreAvailable => 'கிடைக்கும் மொத்த ஃபைபர் அளவு (KM-இல்)*';

  @override
  String get enterTotalFibreAvailable =>
      'கிடைக்கும் மொத்த ஃபைபர் அளவை (KM-இல்) உள்ளிடவும்';

  @override
  String get createdBy => 'உருவாக்கியவர்*';

  @override
  String get chooseCreatedBy => 'உருவாக்கியவரைத் தேர்ந்தெடுக்கவும்';

  @override
  String get partnerCompanyName => 'பார்ட்னர் நிறுவனத்தின் பெயர்*';

  @override
  String get enterPartnerCompanyName =>
      'பார்ட்னர் நிறுவனத்தின் பெயரை உள்ளிடவும்';

  @override
  String get partnerContactName => 'பார்ட்னர் தொடர்பு நபர் பெயர்*';

  @override
  String get enterPartnerContactName =>
      'பார்ட்னர் தொடர்பு நபர் பெயரை உள்ளிடவும்';

  @override
  String get orderSummary => 'ஆர்டர் சுருக்கம்';

  @override
  String get packageDetails => 'பேக்கேஜ் விவரங்கள்';

  @override
  String get volume => 'அளவு';

  @override
  String get referralCodeLabel => 'பரிந்துரைக் குறியீடு';

  @override
  String get referralCodeHint => 'குறியீட்டை உள்ளிடவும் (எ.கா. ONAM8F3A)';

  @override
  String get referralHelperText =>
      'பரிந்துரைக் குறியீடு உள்ளதா? கூடுதல் தள்ளுபடிக்கு அதை உள்ளிடவும்.';

  @override
  String get priceBreakdown => 'விலை விவரம்';

  @override
  String packageBreakdownLabel(String packageName) {
    return 'பேக்கேஜ் — $packageName';
  }

  @override
  String get seasonDiscount => 'சீசன் தள்ளுபடி';

  @override
  String seasonDiscountRule(String ruleName, String discountValue) {
    return '$ruleName - Rule Engine மூலம் $discountValue% தள்ளுபடி';
  }

  @override
  String get gstLabel => 'GST (18%)';

  @override
  String get totalPayable => 'செலுத்த வேண்டிய மொத்தம்';

  @override
  String get billingDetails => 'பில்லிங் விவரங்கள்';

  @override
  String get paymentMode => 'கட்டண முறை';

  @override
  String get subscriberCategory => 'சந்தாதாரர் வகை';

  @override
  String get subPackage => 'துணை பேக்கேஜ்';

  @override
  String get rechargeDays => 'ரீசார்ஜ் நாட்கள்';

  @override
  String confirmAndPay(String amount) {
    return 'உறுதிசெய்து $amount செலுத்து';
  }

  @override
  String discountAppliedHeader(String ruleName, String discountValue) {
    return '$ruleName — $discountValue% தள்ளுபடி பயன்படுத்தப்பட்டது!';
  }

  @override
  String get discountAppliedSubtitle =>
      'Rule Engine மூலம் தள்ளுபடி தானாகப் பயன்படுத்தப்பட்டது';

  @override
  String get referralCodeApplied =>
      'பரிந்துரைக் குறியீடு வெற்றிகரமாகப் பயன்படுத்தப்பட்டது!';

  @override
  String get remove => 'நீக்கு';

  @override
  String get apply => 'பயன்படுத்து';

  @override
  String get futureRecharges => 'எதிர்கால ரீசார்ஜ்கள்';

  @override
  String get wallet => 'வாலெட்';

  @override
  String get direct => 'நேரடி';

  @override
  String get today => 'இன்று';

  @override
  String get thisWeek => 'இந்த வாரம்';

  @override
  String get thisMonth => 'இந்த மாதம்';

  @override
  String rechargeCount(int count) {
    return '$count ரீசார்ஜ்';
  }

  @override
  String get date => 'தேதி';

  @override
  String get failedToLoadPdf => 'PDF-ஐ ஏற்ற முடியவில்லை.';

  @override
  String get downloading => 'பதிவிறக்கப்படுகிறது...';

  @override
  String get selectedCircle => 'தேர்ந்தெடுக்கப்பட்ட வட்டம்';

  @override
  String get accountVerified => 'கணக்கு சரிபார்க்கப்பட்டது! 🎉';

  @override
  String get accountVerifiedMessage =>
      'வாழ்த்துகள்! உங்கள் கணக்கு எங்கள் அமைப்பில் சரிபார்க்கப்பட்டது. எங்கள் அற்புதமான அனுபவத்தை அனுபவிக்கும் முன் முதலில் உள்நுழையவும். உங்களுக்குப் பிடிக்கும் என்று நம்புகிறோம்!';

  @override
  String get startNow => 'இப்போது தொடங்கு';

  @override
  String get rememberMe => 'என்னை நினைவில் வை';

  @override
  String get yourSessionHasExpiredPleaseLogIn =>
      'உங்கள் அமர்வு காலாவதியானது. மீண்டும் உள்நுழையவும்.';

  @override
  String get chooseYourCircle => 'உங்கள் வட்டத்தைத் தேர்ந்தெடுக்கவும்';

  @override
  String get youDoNotHaveAccessToThis =>
      'இந்த ஆப்பைப் பயன்படுத்த உங்களுக்கு அனுமதி இல்லை. ஆதரவைத் தொடர்புகொள்ளவும்.';

  @override
  String get unableToLoadYourProfilePleaseTry =>
      'உங்கள் சுயவிவரத்தை ஏற்ற முடியவில்லை. மீண்டும் முயற்சிக்கவும்.';

  @override
  String get otpSessionExpiredPleaseRequestANew =>
      'OTP அமர்வு காலாவதியானது. புதிய OTP-ஐக் கோரவும்.';

  @override
  String get selectStateToContinue =>
      'உள்நுழைவைத் தொடர உங்கள் மாநிலத்தைத் தேர்ந்தெடுக்கவும்';

  @override
  String get verificationExpiredPleaseVerifyTheOtpAgain =>
      'சரிபார்ப்பு காலாவதியானது. OTP-ஐ மீண்டும் சரிபார்க்கவும்.';

  @override
  String get searchState => 'மாநிலத்தைத் தேடு';

  @override
  String get searchStateOrCircle => 'மாநிலம் அல்லது வட்டத்தைத் தேடு';

  @override
  String get noStatesFound => 'மாநிலங்கள் எதுவும் இல்லை';

  @override
  String get continueText => 'தொடர்';

  @override
  String get failedToLoadTapToRetry =>
      'ஏற்ற முடியவில்லை. மீண்டும் முயற்சிக்கத் தட்டவும்';

  @override
  String insufficientWalletBalance(String amount) {
    return 'வாலெட்டில் போதுமான இருப்பு இல்லை. $amount ஆன்லைனில் வசூலிக்கப்படும். ஒரு ஆன்லைன் கட்டண முறையையும் தேர்ந்தெடுக்கவும்.';
  }

  @override
  String percentOff(String percent) {
    return '$percent% தள்ளுபடி';
  }

  @override
  String amountOff(String amount) {
    return '₹$amount தள்ளுபடி';
  }

  @override
  String saveAmount(String amount) {
    return '₹$amount சேமியுங்கள்';
  }

  @override
  String get selectServiceType => 'சேவை வகையைத் தேர்ந்தெடுக்கவும்';

  @override
  String usageOfTotalGb(String available, String total) {
    return '$available GB / $total GB';
  }

  @override
  String daysValue(String days) {
    return '$days நாட்கள்';
  }

  @override
  String get invoiceFileNotAvailable => 'விலைப்பட்டியல் கோப்பு கிடைக்கவில்லை';

  @override
  String get rechargeType => 'ரீசார்ஜ் வகை';

  @override
  String get online => 'ஆன்லைன்';

  @override
  String get offline => 'ஆஃப்லைன்';

  @override
  String get filterByDate => 'தேதியின்படி வடிகட்டு';

  @override
  String get monthly => 'மாதாந்திர';

  @override
  String get yearly => 'வருடாந்திர';

  @override
  String get dateSelected => 'தேர்ந்தெடுத்த தேதி';

  @override
  String get selected => 'தேர்ந்தெடுக்கப்பட்டது';

  @override
  String get enterASearchTerm => 'தேடல் சொல்லை உள்ளிடவும்';

  @override
  String get needHelp => 'உதவி தேவையா?';

  @override
  String get hereToAssistAnytime =>
      'எந்த நேரத்திலும் உங்களுக்கு உதவ நாங்கள் இருக்கிறோம்.';

  @override
  String get callBack => 'திரும்ப அழை';

  @override
  String get talkToOurAgent => 'எங்கள் முகவருடன் பேசுங்கள்';

  @override
  String get confirmCallBackRequest =>
      'திரும்ப அழைக்கும் கோரிக்கையை நிச்சயமாக உருவாக்க விரும்புகிறீர்களா?';

  @override
  String get notificationSoundDefault => 'இயல்புநிலை';

  @override
  String get notificationSettingsTitle => 'அறிவிப்பு அமைப்புகள்';

  @override
  String get general => 'பொது';

  @override
  String get paymentReminders => 'கட்டண நினைவூட்டல்கள்';

  @override
  String get paymentRemindersDesc =>
      'வரவிருக்கும் கட்டணத் தேதிகள் பற்றி அறிவிப்பு பெறுங்கள்.';

  @override
  String get packageExpiryAlerts => 'பேக்கேஜ் காலாவதி எச்சரிக்கைகள்';

  @override
  String get packageExpiryAlertsDesc =>
      'உங்கள் பேக்கேஜ் காலாவதியாகவிருக்கும்போது எச்சரிக்கை பெறுங்கள்.';

  @override
  String get promotionsAndOffers => 'சலுகைகள் & ஆஃபர்கள்';

  @override
  String get promotionsAndOffersDesc =>
      'சமீபத்திய டீல்கள் மற்றும் தள்ளுபடிகள் பற்றி அறிந்துகொள்ளுங்கள்.';

  @override
  String get dataExhaustionWarnings => 'டேட்டா தீர்வு எச்சரிக்கைகள்';

  @override
  String get dataExhaustionWarningsDesc =>
      'உங்கள் டேட்டா வரம்பை நெருங்கும்போது அறிந்துகொள்ளுங்கள்.';

  @override
  String get soundAndVibration => 'ஒலி & அதிர்வு';

  @override
  String get notificationSound => 'அறிவிப்பு ஒலி';

  @override
  String get vibration => 'அதிர்வு';

  @override
  String labelPreviews(String label) {
    return '$label முன்னோட்டங்கள்';
  }

  @override
  String get errorLoadingCategories => 'வகைகளை ஏற்றுவதில் பிழை';

  @override
  String get noCategoriesAvailable => 'வகைகள் எதுவும் இல்லை';

  @override
  String get searchSubject => 'தலைப்பைத் தேடு';

  @override
  String get selectDate => 'தேதியைத் தேர்ந்தெடுக்கவும்';

  @override
  String get createdDateFrom => 'உருவாக்கிய தேதி முதல்';

  @override
  String get createdDateTo => 'உருவாக்கிய தேதி வரை';

  @override
  String get successfullyCompletedReceiptGenerated =>
      'வெற்றிகரமாக முடிந்தது\nரசீது உருவாக்கப்பட்டது';

  @override
  String plusPackCount(String count) {
    return '+ $count பேக்';
  }

  @override
  String gbAvailableOfTotal(String available, String total) {
    return '$available கிடைக்கிறது / $total';
  }

  @override
  String get preview => 'முன்னோட்டம்';

  @override
  String get documentPreview => 'ஆவண முன்னோட்டம்';

  @override
  String get viewPdfDocument => 'PDF ஆவணத்தைக் காண்க';

  @override
  String get previewNotAvailable => 'முன்னோட்டம் கிடைக்கவில்லை';

  @override
  String get selfCare => 'சுய சேவை';

  @override
  String get faq => 'FAQ';

  @override
  String get profile => 'சுயவிவரம்';

  @override
  String get errorLoadingVideo => 'வீடியோவை ஏற்றுவதில் பிழை';

  @override
  String get currentPackage => 'தற்போதைய பேக்கேஜ்';

  @override
  String daysValidity(String days) {
    return '$days நாட்கள் செல்லுபடி';
  }

  @override
  String get speedCaps => 'வேகம்';

  @override
  String get dataCaps => 'டேட்டா';

  @override
  String get packageFee => 'பேக்கேஜ் கட்டணம்';

  @override
  String get cgstSgst => 'CGST+SGST';

  @override
  String get specialDiscount => 'சிறப்புத் தள்ளுபடி';

  @override
  String get appliedCaps => 'பயன்படுத்தப்பட்டது';

  @override
  String get inclusiveOfAllTaxes => 'பொருந்தும் அனைத்து வரிகளும் உட்பட';

  @override
  String get viewServiceChargesAndTaxes => 'சேவைக் கட்டணங்கள் & வரிகளைக் காண்க';

  @override
  String get serviceChargesAndTaxes => 'சேவைக் கட்டணங்கள் & வரிகள்';

  @override
  String get transactionStatutorySchedule =>
      'பரிவர்த்தனையின் சட்டப்பூர்வ அட்டவணை';

  @override
  String get serviceChargeApplicable => 'பொருந்தும் சேவைக் கட்டணம்';

  @override
  String get statutoryNoticeTitle =>
      'சட்டப்பூர்வ அறிவிப்பு & பணத்தைத் திரும்பப்பெறும் கொள்கை';

  @override
  String get statutoryNoticeText =>
      'அனைத்து பரிவர்த்தனைகளும் இந்தியச் சட்டங்களுக்கு உட்பட்டவை. தோல்வியடைந்த அல்லது திரும்பப் பெறப்பட்ட பரிவர்த்தனைகளின் தொகை 5–8 வேலை நாட்களுக்குள் பணம் செலுத்திய கணக்கிற்குத் திருப்பி அளிக்கப்படும்.';

  @override
  String helplineNumber(String number) {
    return 'உதவி எண்: $number';
  }

  @override
  String get closeDetails => 'விவரங்களை மூடு';

  @override
  String get referralCodeOptionalHint =>
      'பரிந்துரைக் குறியீட்டை உள்ளிடவும் (விருப்பத்தேர்வு)';

  @override
  String get walletCaps => 'வாலெட்';

  @override
  String get myWallet => 'எனது வாலெட்';

  @override
  String get balanceLabel => 'இருப்பு:';

  @override
  String get sufficient => 'போதுமானது';

  @override
  String get insufficient => 'போதுமானதல்ல';

  @override
  String get orPayViaGateway => 'அல்லது கேட்வே மூலம் செலுத்துங்கள்';

  @override
  String get atomPayDescription => 'அனைத்து கார்டுகள், UPI & நெட் பேங்கிங்';

  @override
  String get razorpayDescription =>
      'கார்டுகள், UPI, வாலெட்டுகள் & நெட் பேங்கிங்';

  @override
  String get paymentSecureNote =>
      '256-bit SSL தரநிலை மூலம் உங்கள் கட்டணம் 100% பாதுகாப்பானது மற்றும் மறைகுறியாக்கப்பட்டது.';

  @override
  String get termsAndConditionsTitle => 'விதிமுறைகள் & நிபந்தனைகள்';

  @override
  String get termsAndConditionsText =>
      'இந்த விதிமுறைகளும் நிபந்தனைகளும் இந்தியச் சட்டங்களுக்கு உட்பட்டவை. இந்தத் திட்டத்தால் எழும் அனைத்து தகராறுகள், சர்ச்சைகள் மற்றும் முரண்பாடுகள் (\"தகராறுகள்\") வழக்கமான நீதித்துறை நடைமுறை மூலம் தீர்க்கப்படும். இது தொடர்பான எந்த விஷயத்திலும் டெல்லி நீதிமன்றத்திற்கு மட்டுமே அதிகார வரம்பு உண்டு. RailTel / KFON-இன் பொறுப்பு வாடிக்கையாளர்களிடமிருந்து வசூலிக்கப்பட்டுப் பெறப்பட்ட பதிவுக் கட்டணத்தின் அளவிற்கு மட்டுமே இருக்கும்.';

  @override
  String get privacyPolicyCaps => 'தனியுரிமைக் கொள்கை';

  @override
  String get privacyPolicyText =>
      'நீங்கள் எங்கள் சேவைகளைப் பயன்படுத்தும்போது உங்கள் தனிப்பட்ட தகவல்களைப் பாதுகாப்பதை நாங்கள் முதன்மையாகக் கருதுகிறோம். இந்தப் போர்ட்டல் மூலம் அனுப்பப்படும் அனைத்துத் தரவும் நிலையான இணக்க நெறிமுறைகள் மூலம் பாதுகாக்கப்படுகிறது.';

  @override
  String get agreeToTerms => 'விதிமுறைகளையும் நிபந்தனைகளையும் ஏற்கிறேன்';

  @override
  String get proceedToPay => 'செலுத்தத் தொடரவும்';

  @override
  String get unableToStartPayment =>
      'கட்டணத்தைத் தொடங்க முடியவில்லை. மீண்டும் முயற்சிக்கவும் அல்லது ஆதரவைத் தொடர்புகொள்ளவும்.';

  @override
  String get autoPay => 'ஆட்டோ பே';

  @override
  String get autopayEnrollIn => 'இதில் பதிவு செய்யுங்கள்:';

  @override
  String get upiAutopay => 'UPI ஆட்டோபே';

  @override
  String get autopayEnrollSuffix =>
      'ஒவ்வொரு நிலுவைத் தேதியிலும் உங்கள் தலையீடு இல்லாமல் திட்டம் தானாகப் புதுப்பிக்கப்படும்.';

  @override
  String get chargeSummary => 'கட்டணச் சுருக்கம்';

  @override
  String get renewalChargeInclGst => 'புதுப்பித்தல் கட்டணம் (GST உட்பட)';

  @override
  String get platformChargeInclGst => 'பிளாட்ஃபார்ம் கட்டணம் (GST உட்பட)';

  @override
  String get totalRenewalCharge => 'மொத்த புதுப்பித்தல் கட்டணம்';

  @override
  String get setUpAutopay => 'ஆட்டோபேவை அமை';

  @override
  String get enterUpiId => 'UPI ID-ஐ உள்ளிடவும்';

  @override
  String get upiIdHint => 'example@upi';

  @override
  String get upiLabel => 'UPI';

  @override
  String get invalidUpiId => 'சரியான UPI ID-ஐ உள்ளிடவும் (எ.கா. name@okaxis)';

  @override
  String get autopayAgreePrefix => 'நான் இதை ஏற்கிறேன்:';

  @override
  String get autopayAgreeMiddle =>
      ', மேலும் இந்தத் தொகையைத் தானாகப் பற்று வைக்க அனுமதிக்கிறேன்:';

  @override
  String get autopayAgreeSuffix => 'எனது UPI கணக்கிலிருந்து.';

  @override
  String get platformChargePolicy => 'பிளாட்ஃபார்ம் கட்டணக் கொள்கை';

  @override
  String get platformChargePolicyText =>
      'புதுப்பித்தல் கட்டணம் (GST உட்பட) ₹1 முதல் ₹800 வரை இருந்தால், ₹10 மற்றும் பொருந்தும் GST பிளாட்ஃபார்ம் கட்டணமாக வசூலிக்கப்படும். ₹800-ஐத் தாண்டினால், ₹20 மற்றும் பொருந்தும் GST வசூலிக்கப்படும். பிளாட்ஃபார்ம் கட்டணம் எந்தச் சூழ்நிலையிலும் திருப்பித் தரப்படாது.';

  @override
  String get refundCancellationPolicy => 'பணத்திரும்பல் / ரத்துக் கொள்கை';

  @override
  String get refundCancellationPolicyText =>
      'கட்டணம் தோல்வியடைந்தால், 5–8 வேலை நாட்களுக்குள் தொகை திருப்பித் தரப்படும்.';

  @override
  String get contactUsPrefix =>
      'எந்த உதவிக்கும் எங்கள் கட்டணமில்லா எண்ணை அழைக்கவும்';

  @override
  String get tollFreeNumber => '1800 1039';

  @override
  String get contactUsSuffix =>
      'அல்லது உங்கள் உள்ளூர் கேபிள் ஆபரேட்டர் அல்லது MSP-ஐத் தொடர்புகொள்ளவும்.';

  @override
  String get process => 'தொடர்';

  @override
  String get autopayNotEligible =>
      'உங்கள் திட்டத்திற்குத் தற்போது ஆட்டோபே கிடைக்கவில்லை.';

  @override
  String get broadbandPlan => 'பிராட்பேண்ட் திட்டம்';

  @override
  String get baseRate => 'அடிப்படைக் கட்டணம்';

  @override
  String get perMonth => '/மாதம்';

  @override
  String get nextAutoDebitDate => 'அடுத்த ஆட்டோ-டெபிட் தேதி:';

  @override
  String dueInDays(String days) {
    return '($days நாட்களில்)';
  }

  @override
  String get dueToday => '(இன்று)';

  @override
  String get totalScheduledDebit => 'மொத்த திட்டமிடப்பட்ட டெபிட்:';

  @override
  String get inclGst => '(GST உட்பட)';

  @override
  String get paymentInstrument => 'கட்டணக் கருவி';

  @override
  String get mandateUmn => 'மேண்டேட் UMN';

  @override
  String get maxAutoDebitCap => 'அதிகபட்ச ஆட்டோ-டெபிட் வரம்பு';

  @override
  String upToPerMonth(String amount) {
    return 'மாதத்திற்கு $amount வரை';
  }

  @override
  String get removeFromAutoPay => 'ஆட்டோ-பேயிலிருந்து நீக்கு';

  @override
  String get goBack => 'திரும்பிச் செல்';

  @override
  String get autopayPendingApproval =>
      'உங்கள் UPI ஆப்பில் ஒப்புதலுக்காகக் காத்திருக்கிறது. ஆட்டோபேவைச் செயல்படுத்த மேண்டேட் கோரிக்கையை ஏற்கவும்.';

  @override
  String get removeFromAutoPayQuestion => 'ஆட்டோ-பேயிலிருந்து நீக்கவா?';

  @override
  String get removeAutopayMessage =>
      'இந்தத் திட்டத்திலிருந்து ஆட்டோ-பே நிரந்தரமாக நீக்கப்படும். உங்கள் செயலில் உள்ள மேண்டேட் ரத்துசெய்யப்படும், ஆட்டோ-பேவை மீண்டும் அமைக்க மீண்டும் அங்கீகரிக்க வேண்டும்.';

  @override
  String get yesRemove => 'ஆம், நீக்கு';

  @override
  String get autopayRequestSent =>
      'ஆட்டோபே கோரிக்கை அனுப்பப்பட்டது. உங்கள் UPI ஆப்பில் அதை ஏற்கவும்.';

  @override
  String get autopayRemoved => 'ஆட்டோபே நீக்கப்பட்டது.';

  @override
  String get panNumberLabel => 'PAN எண்';

  @override
  String get enterPanNumber => 'PAN எண்ணை உள்ளிடவும்';

  @override
  String get gstinLabel => 'GSTIN';

  @override
  String get serviceDescriptionLabel => 'சேவை விளக்கம்';

  @override
  String get enterServiceDescription => 'சேவை விளக்கத்தை உள்ளிடவும்';

  @override
  String get sacCodeLabel => 'SAC குறியீடு';

  @override
  String get enterSacCode => 'SAC குறியீட்டை உள்ளிடவும்';

  @override
  String get taxPayerTypeLabel => 'வரி செலுத்துபவர் வகை';

  @override
  String get selectTaxPayerType => 'வரி செலுத்துபவர் வகையைத் தேர்ந்தெடுக்கவும்';

  @override
  String get legalBusinessName => 'சட்டப்பூர்வ வணிகப் பெயர்';

  @override
  String get tradeName => 'வர்த்தகப் பெயர்';

  @override
  String get gstinSupportingDocument => 'GSTIN ஆதார ஆவணம்';

  @override
  String get panCardCopy => 'PAN கார்டு நகல்';

  @override
  String get acceptedDocFormatsInfo =>
      'ஏற்கப்படும் வடிவங்கள்: PDF, JPEG, PNG, JPG. அதிகபட்ச கோப்பு அளவு: 5MB.';

  @override
  String get invalidPanNumber =>
      'சரியான PAN எண்ணை உள்ளிடவும் (எ.கா. ABCDE1234F)';

  @override
  String get invalidGstin => 'சரியான GSTIN-ஐ உள்ளிடவும்';

  @override
  String get invalidSacCode => 'சரியான 6 இலக்க SAC குறியீட்டை உள்ளிடவும்';

  @override
  String get taxPayerRegular => 'வழக்கமான';

  @override
  String get taxPayerComposite => 'கூட்டு';

  @override
  String get taxPayerCasual => 'தற்காலிக வரி செலுத்துபவர்';

  @override
  String get taxPayerNonResident => 'குடியுரிமையற்ற வரி செலுத்துபவர்';

  @override
  String get taxPayerSezUnit => 'SEZ அலகு';

  @override
  String get taxPayerSezDeveloper => 'SEZ டெவலப்பர்';

  @override
  String get taxPayerIsd => 'உள்ளீட்டு சேவை விநியோகஸ்தர்';

  @override
  String get taxPayerUnBody => 'UN அமைப்பு / தூதரகம்';

  @override
  String get ticketTypeLabel => 'வகை';

  @override
  String get rateYourExperience => 'உங்கள் அனுபவத்தை மதிப்பிடுங்கள்';

  @override
  String get rateTicketSubtitle =>
      'இந்த டிக்கெட் கையாளப்பட்ட விதத்தில் நீங்கள் எவ்வளவு திருப்தி அடைந்தீர்கள்?';

  @override
  String get rateAppSubtitle =>
      'ஆப்பைப் பயன்படுத்திய அனுபவத்தில் நீங்கள் எவ்வளவு திருப்தி அடைந்தீர்கள்?';

  @override
  String get feedback => 'கருத்து';

  @override
  String get ratingVeryPoor => 'மிக மோசம்';

  @override
  String get ratingPoor => 'மோசம்';

  @override
  String get ratingAverage => 'சராசரி';

  @override
  String get ratingGood => 'நன்று';

  @override
  String get ratingExcellent => 'மிகச் சிறப்பு';

  @override
  String get ratingCommentHint =>
      'உங்கள் அனுபவத்தைப் பற்றி மேலும் சொல்லுங்கள் (விருப்பத்தேர்வு)';

  @override
  String get submitRating => 'மதிப்பீட்டைச் சமர்ப்பி';

  @override
  String get thanksForFeedback => 'உங்கள் கருத்துக்கு நன்றி!';

  @override
  String get yourRating => 'உங்கள் மதிப்பீடு';

  @override
  String get ratingSubmitted => 'மதிப்பீடு வெற்றிகரமாகச் சமர்ப்பிக்கப்பட்டது';

  @override
  String fieldIsRequired(String fieldName) {
    return '$fieldName அவசியம்';
  }

  @override
  String get pleaseEnterMobileNumber => 'மொபைல் எண்ணை உள்ளிடவும்';

  @override
  String get pleaseEnterValidMobileNumber =>
      'சரியான 10 இலக்க மொபைல் எண்ணை உள்ளிடவும்';

  @override
  String get pleaseEnterPassword => 'கடவுச்சொல்லை உள்ளிடவும்';

  @override
  String get passwordMinLength =>
      'கடவுச்சொல் குறைந்தது 6 எழுத்துகள் இருக்க வேண்டும்';

  @override
  String get newPasswordMinLength =>
      'கடவுச்சொல் குறைந்தது 8 எழுத்துகள் இருக்க வேண்டும்';

  @override
  String get passwordUppercaseRequired =>
      'கடவுச்சொல்லில் குறைந்தது ஒரு பெரிய எழுத்து (A-Z) இருக்க வேண்டும்';

  @override
  String get pleaseEnterEmailAddress => 'மின்னஞ்சல் முகவரியை உள்ளிடவும்';

  @override
  String get pleaseEnterValidEmailAddress =>
      'சரியான மின்னஞ்சல் முகவரியை உள்ளிடவும்';

  @override
  String get pleaseConfirmPassword => 'உங்கள் கடவுச்சொல்லை உறுதிப்படுத்தவும்';

  @override
  String get noInternetConnection => 'இணைய இணைப்பு இல்லை';

  @override
  String get cacheErrorOccurred => 'கேஷ் பிழை ஏற்பட்டது';

  @override
  String get requestTimedOut => 'கோரிக்கையின் நேரம் முடிந்தது';

  @override
  String get anUnexpectedErrorOccurred => 'எதிர்பாராத பிழை ஏற்பட்டது';

  @override
  String get connectionTimeoutPleaseTryAgain =>
      'இணைப்பு நேரம் முடிந்தது, மீண்டும் முயற்சிக்கவும்.';

  @override
  String get sendTimeoutPleaseCheckInternet =>
      'அனுப்பும் நேரம் முடிந்தது, உங்கள் இணையத்தைச் சரிபார்க்கவும்.';

  @override
  String get receiveTimeoutPleaseTryAgain =>
      'பெறும் நேரம் முடிந்தது, மீண்டும் முயற்சிக்கவும்.';

  @override
  String get requestWasCancelled => 'கோரிக்கை ரத்துசெய்யப்பட்டது.';

  @override
  String get unknownErrorOccurred => 'அறியப்படாத பிழை ஏற்பட்டது';

  @override
  String get noResponseFromServer => 'சர்வரிடமிருந்து பதில் இல்லை';

  @override
  String get anErrorOccurred => 'பிழை ஏற்பட்டது.';

  @override
  String get downloadSuccessful => 'பதிவிறக்கம் வெற்றி';

  @override
  String downloadFailedWithStatus(String status) {
    return 'பதிவிறக்கம் தோல்வியடைந்தது, நிலை $status';
  }

  @override
  String failedToSavePdf(String error) {
    return 'PDF-ஐச் சேமிக்க முடியவில்லை: $error';
  }

  @override
  String get howCanIPayMyBillOnline =>
      'எனது பில்லை ஆன்லைனில் எப்படிச் செலுத்துவது?';

  @override
  String get goToWalletPaymentsChoosePaymentMethod =>
      '\"வாலெட் / கட்டணங்கள்\" என்பதற்குச் செல்லவும் → கட்டண முறையைத் தேர்ந்தெடுக்கவும் → செலுத்தத் தொடரவும்.';

  @override
  String get whatPaymentModesAreAccepted =>
      'எந்தெந்த கட்டண முறைகள் ஏற்கப்படுகின்றன?';

  @override
  String get weAcceptVariousPaymentMethodsIncludingCredit =>
      'கிரெடிட் கார்டு, டெபிட் கார்டு, UPI மற்றும் நெட் பேங்கிங் உள்ளிட்ட பல்வேறு கட்டண முறைகளை நாங்கள் ஏற்கிறோம்.';

  @override
  String get myInternetSpeedIsSlowWhatShould =>
      'எனது இணைய வேகம் குறைவாக உள்ளது. நான் என்ன செய்ய வேண்டும்?';

  @override
  String get pleaseCheckYourConnectionRestartYourRouter =>
      'உங்கள் இணைப்பைச் சரிபார்க்கவும், ரூட்டரை மறுதொடக்கம் செய்யவும், அல்லது உதவிக்கு எங்கள் ஆதரவுக் குழுவைத் தொடர்புகொள்ளவும்.';

  @override
  String get updateAvailable => 'புதுப்பிப்பு கிடைக்கிறது';

  @override
  String get updateNow => 'இப்போது புதுப்பி';

  @override
  String get checkingForUpdate => 'புதுப்பிப்பைச் சரிபார்க்கிறது...';

  @override
  String get pleaseWait => 'காத்திருக்கவும்...';

  @override
  String get yourAppIsUpToDateWeWillNotifyYouWhenANewVersionIsAvailable =>
      'உங்கள் ஆப் புதுப்பித்த நிலையில் உள்ளது. புதிய பதிப்பு கிடைக்கும்போது உங்களுக்குத் தெரிவிப்போம்.';

  @override
  String get instant => 'உடனடி';

  @override
  String get high => 'உயர்';

  @override
  String get medium => 'நடுத்தர';

  @override
  String get low => 'குறைந்த';

  @override
  String get resolved => 'தீர்க்கப்பட்டது';

  @override
  String version(String version) {
    return 'பதிப்பு $version';
  }

  @override
  String get payments => 'கட்டணங்கள்';

  @override
  String get failedToLoadPreview => 'முன்னோட்டத்தை ஏற்ற முடியவில்லை';

  @override
  String get noAccessContactSupport =>
      'இந்த ஆப்பைப் பயன்படுத்த உங்களுக்கு அனுமதி இல்லை. ஆதரவைத் தொடர்புகொள்ளவும்.';

  @override
  String get noRegisteredMobileNumber =>
      'இந்தக் கணக்கிற்கு மொபைல் எண் பதிவு செய்யப்படவில்லை. ஆதரவைத் தொடர்புகொள்ளவும்.';

  @override
  String get paymentNotConfirmed =>
      'கட்டண நிலையை இன்னும் உறுதிப்படுத்த முடியவில்லை. பணம் பற்று வைக்கப்பட்டிருந்தால், சில நிமிடங்கள் கழித்துப் பரிவர்த்தனைகளைச் சரிபார்க்கவும்.';

  @override
  String get previousPaymentPending =>
      'உங்கள் முந்தைய கட்டணம் இன்னும் செயலாக்கப்படுகிறது. மீண்டும் செலுத்தும் முன் சில நிமிடங்கள் கழித்துப் பரிவர்த்தனைகளைச் சரிபார்க்கவும்.';

  @override
  String get checkStatus => 'நிலையைச் சரிபார்';

  @override
  String get paymentStatusUpdated => 'கட்டண நிலை புதுப்பிக்கப்பட்டது.';

  @override
  String get paymentStillProcessing =>
      'உங்கள் கட்டணம் இன்னும் செயலாக்கப்படுகிறது. சிறிது நேரம் கழித்து மீண்டும் சரிபார்க்கவும்.';

  @override
  String get orderNumberNotFound => 'ஆர்டர் எண் கிடைக்கவில்லை.';

  @override
  String get paymentStatusCheckFailed =>
      'கட்டண நிலையைச் சரிபார்க்க முடியவில்லை. மீண்டும் முயற்சிக்கவும்.';

  @override
  String get rechargeNotAvailable => 'தற்போது ரீசார்ஜ் கிடைக்கவில்லை.';

  @override
  String get rechargeDetailsLoadFailed =>
      'ரீசார்ஜ் விவரங்களை ஏற்ற முடியவில்லை. மீண்டும் முயற்சிக்கவும்.';

  @override
  String get rechargeNotAvailableYet => 'ரீசார்ஜ் இன்னும் கிடைக்கவில்லை';

  @override
  String get previousPaymentProcessingCheckStatus =>
      'உங்கள் முந்தைய கட்டணம் செயலாக்கப்படுகிறது. புதுப்பிக்க நிலையைச் சரிபார் என்பதைத் தட்டவும்.';

  @override
  String get paymentInProgressTitle => 'கட்டணம் நடந்துகொண்டிருக்கிறது';

  @override
  String get paymentInProgressMessage =>
      'இப்போது திரும்பிச் சென்றால், உங்கள் கட்டணம் முடியாமல் போகலாம். திரும்பிச் செல்ல விரும்புகிறீர்களா?';

  @override
  String get stay => 'இங்கேயே இரு';

  @override
  String get rechargeSuccessPlanUpdated =>
      'ரீசார்ஜ் வெற்றி. உங்கள் திட்டம் புதுப்பிக்கப்பட்டது.';

  @override
  String get paymentProcessingOpenRecharge =>
      'உங்கள் கட்டணம் செயலாக்கப்படுகிறது. புதுப்பிக்க ரீசார்ஜைத் திறந்து நிலையைச் சரிபார் என்பதைத் தட்டவும்.';

  @override
  String get currentPasswordIncorrect => 'தற்போதைய கடவுச்சொல் தவறானது.';

  @override
  String get changePlanPaymentUnavailable =>
      'திட்ட மாற்றத்திற்கான தொகையை உங்கள் இருப்பிலிருந்து மட்டுமே செலுத்த முடியும். வாலெட்டைத் தேர்ந்தெடுக்கவும், அல்லது இருப்பு போதவில்லை என்றால் ஆதரவைத் தொடர்புகொள்ளவும்.';

  @override
  String get invalidResponse => 'தவறான பதில்';

  @override
  String get fileUrlNotFound => 'கோப்பு URL கிடைக்கவில்லை';

  @override
  String get customerTypeCouldNotBeResolved =>
      'வாடிக்கையாளர் வகையைக் கண்டறிய முடியவில்லை. மீண்டும் முயற்சிக்கவும்.';

  @override
  String get selectedFileNotAvailable => 'தேர்ந்தெடுத்த கோப்பு கிடைக்கவில்லை';

  @override
  String get fileUploadSucceededNoId =>
      'கோப்பு பதிவேற்றப்பட்டது, ஆனால் fileId கிடைக்கவில்லை';

  @override
  String get txnStatusSuccess => 'வெற்றி';

  @override
  String get txnStatusFailed => 'தோல்வி';

  @override
  String get txnStatusPending => 'நிலுவையில்';

  @override
  String get txnStatusInitiated => 'தொடங்கப்பட்டது';

  @override
  String get txnStatusCancelled => 'ரத்துசெய்யப்பட்டது';

  @override
  String get txnStatusRefunded => 'திருப்பித் தரப்பட்டது';

  @override
  String get allTransactions => 'அனைத்து பரிவர்த்தனைகள்';

  @override
  String get last30Days => 'கடந்த 30 நாட்கள்';

  @override
  String get customDate => 'தனிப்பயன் தேதி';

  @override
  String get pdfSavedToDownloads => 'PDF பதிவிறக்கங்களில் சேமிக்கப்பட்டது';

  @override
  String get invoicePdf => 'விலைப்பட்டியல் PDF';

  @override
  String get thisField => 'இந்தப் புலம்';

  @override
  String fieldMaxLength(String fieldName, int maxLength) {
    return '$fieldName அதிகபட்சம் $maxLength எழுத்துகள் இருக்க வேண்டும்';
  }

  @override
  String fieldMinLength(String fieldName, int minLength) {
    return '$fieldName குறைந்தது $minLength எழுத்துகள் இருக்க வேண்டும்';
  }

  @override
  String get mobileNumberOnlyDigits =>
      'மொபைல் எண்ணில் இலக்கங்கள் மட்டுமே இருக்க வேண்டும்';

  @override
  String get passwordsDoNotMatch => 'கடவுச்சொற்கள் பொருந்தவில்லை';

  @override
  String get pressBackAgainToExit =>
      'வெளியேற மீண்டும் பின் பொத்தானை அழுத்தவும்';

  @override
  String get newVersionAvailableToUpdate =>
      'புதுப்பிக்க புதிய பதிப்பு கிடைக்கிறது.';

  @override
  String get checkingForUpdatesOnPlayStore =>
      'Google Play Store-இல் புதுப்பிப்புகளைச் சரிபார்க்கிறது...';

  @override
  String get newUpdateReadyForDownload =>
      'புதிய புதுப்பிப்பு பதிவிறக்கத் தயாராக உள்ளது.';

  @override
  String get unableToReachServerWeb =>
      'சர்வரை அடைய முடியவில்லை. வெப்பில் இயக்கும்போது இது CORS சிக்கலாக இருக்கலாம்.';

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
      'புதுப்பிப்புகளைச் சரிபார்க்க முடியவில்லை. புதுப்பிப்புகளைப் பெற Google Play-இலிருந்து ஆப்பை நிறுவவும்.';

  @override
  String get updateCancelled => 'புதுப்பிப்பு ரத்துசெய்யப்பட்டது';

  @override
  String get updateFailedTryAgain =>
      'புதுப்பிப்பு தோல்வியடைந்தது. மீண்டும் முயற்சிக்கவும்.';

  @override
  String get updatesViaAppStore =>
      'இந்த ஆப்பின் புதுப்பிப்புகள் App Store-இல் கிடைக்கின்றன.';

  @override
  String get sessionExpired => 'அமர்வு காலாவதியானது';

  @override
  String get login => 'உள்நுழை';

  @override
  String get insufficientBalance => 'போதுமான இருப்பு இல்லை';

  @override
  String get lastTransaction => 'கடைசி பரிவர்த்தனை';

  @override
  String gbUsedOfTotal(String total) {
    return '$total-இல் பயன்படுத்தியது';
  }

  @override
  String gbLeft(String value) {
    return '$value மீதம்';
  }

  @override
  String get planLabel => 'திட்டம்';

  @override
  String plusPacks(String count) {
    return '+$count பேக்';
  }

  @override
  String get homeServices => 'சேவைகள்';

  @override
  String get viewAll => 'அனைத்தையும் காண்க';

  @override
  String get rwPlay => 'RW Play';

  @override
  String get secure => 'பாதுகாப்பு';

  @override
  String get myRouter => 'எனது ரூட்டர்';

  @override
  String get addOns => 'ஆட்-ஆன்கள்';

  @override
  String get complaint => 'புகார்';

  @override
  String get refer => 'பரிந்துரை';

  @override
  String get more => 'மேலும்';

  @override
  String get restart => 'மறுதொடக்கம்';

  @override
  String get wifi => 'Wi-Fi';

  @override
  String get referEarnTitle => 'நண்பர்கள் சேருங்கள், நீங்கள் சம்பாதியுங்கள்!';

  @override
  String referEarnSubtitle(String amount) {
    return 'உங்கள் இருவருக்கும் ₹$amount வாலெட் கிரெடிட் கிடைக்கும்';
  }

  @override
  String get inviteNow => 'இப்போது அழைக்கவும்';

  @override
  String daysLowercase(String days) {
    return '$days நாட்கள்';
  }

  @override
  String get newApiNeeded => 'புதிய API தேவை';

  @override
  String get appeal => 'மேல்முறையீடு';

  @override
  String get appealFor => 'மேல்முறையீடு செய்வது';

  @override
  String get reason => 'காரணம்';

  @override
  String get enterReason => 'காரணத்தை உள்ளிடவும்';

  @override
  String get pleaseEnterReason => 'காரணத்தை உள்ளிடவும்';

  @override
  String get done => 'முடிந்தது';

  @override
  String get planChangeDetails => 'திட்ட மாற்ற விவரங்கள்';

  @override
  String get newPlan => 'புதிய திட்டம்';

  @override
  String get currentBalance => 'தற்போதைய இருப்பு';

  @override
  String get advanceBalance => 'முன்பண இருப்பு';

  @override
  String get currentValidity => 'தற்போதைய செல்லுபடி';

  @override
  String get newValidity => 'புதிய செல்லுபடி';

  @override
  String get agreeToPlanChange =>
      'இந்தத் திட்டத்திற்கும் அதன் செல்லுபடிக்கும் மாற நான் ஒப்புக்கொள்கிறேன்';

  @override
  String get confirmPlanChange => 'திட்ட மாற்றத்தை உறுதிப்படுத்து';

  @override
  String get planChangedSuccessfully =>
      'உங்கள் திட்டம் வெற்றிகரமாக மாற்றப்பட்டது.';

  @override
  String get planNoLongerAvailable =>
      'இந்தத் திட்டம் இனி கிடைக்காது. வேறொரு திட்டத்தைத் தேர்ந்தெடுக்கவும்.';

  @override
  String get agreeToPlanChangeOnly =>
      'இந்தத் திட்டத்திற்கு மாற நான் ஒப்புக்கொள்கிறேன்';

  @override
  String get planChangeExpiredNote =>
      'உங்கள் தற்போதைய திட்டம் காலாவதியானது. மாற்றத்திற்குப் பிறகு, புதிய திட்டத்தைச் செயல்படுத்த ரீசார்ஜ் செய்யவும்.';

  @override
  String get railwireCallTollFree => 'கட்டணமில்லா எண்ணை அழைக்கவும்';

  @override
  String get railwireStillNotResolved => 'இன்னும் தீர்க்கப்படவில்லையா?';

  @override
  String get railwireAppellateHint =>
      'மேல்முறையீட்டு அதிகாரிக்கு எழுதவும் அல்லது அழைக்கவும்.';

  @override
  String get railwireTicketImageInstructions =>
      '*JPG, JPEG அல்லது PNG வடிவத்தில் ஒரு படத்தை இணைக்கலாம். அனுமதிக்கப்பட்ட அதிகபட்ச கோப்பு அளவு 2MB.';

  @override
  String get railwireTicketImageTypeError =>
      'JPG, JPEG அல்லது PNG படத்தைத் தேர்ந்தெடுக்கவும்.';

  @override
  String get imagePreview => 'பட முன்னோட்டம்';

  @override
  String get railwireFileSizeMustBeLess =>
      'கோப்பின் அளவு 2MB-க்குக் குறைவாக இருக்க வேண்டும்';

  @override
  String get railwireSelfCareTitle => 'சுய சேவை';

  @override
  String get railwireResetRouter => 'ரூட்டரை எப்படி மீட்டமைப்பது';

  @override
  String get railwireClearSession => 'உங்கள் அமர்வை அழிக்கவும்';

  @override
  String get railwireTollFreeHelpline => 'கட்டணமில்லா உதவி எண்';

  @override
  String get railwireResetGuideTitle =>
      'உங்கள் Wi-Fi ரூட்டரை எப்படி மீட்டமைப்பது';

  @override
  String get railwireResetGuideIntro =>
      'Wi-Fi ரூட்டரை மீட்டமைப்பது இணைப்புச் சிக்கல்களைத் தீர்த்து அசல் அமைப்புகளை மீட்டெடுக்க உதவும். இதோ ஒரு வழிகாட்டி:';

  @override
  String get railwireHardResetTitle => '1. ஹார்டு ரீசெட்:';

  @override
  String get railwireHardResetPurpose =>
      'நோக்கம்: கடவுச்சொல் மறந்தால் அல்லது புதிதாகத் தொடங்க.';

  @override
  String get railwireHardResetSteps =>
      'படிகள்: ரூட்டரை இயக்கவும், ரீசெட் பொத்தானை (பின்புறம் அல்லது அடியில்) 30 விநாடிகள் அழுத்திப் பிடிக்கவும், விடுவித்து ரூட்டர் மறுதொடக்கம் ஆகும் வரை காத்திருக்கவும்.';

  @override
  String get railwirePowerCycleTitle => '2. பவர் சைக்கிளிங்:';

  @override
  String get railwirePowerCyclePurpose =>
      'நோக்கம்: அமைப்புகளை அழிக்காமல் அதிக வெப்பம், நினைவகச் சிக்கல்கள் போன்ற கோளாறுகளைச் சரிசெய்கிறது.';

  @override
  String get railwirePowerCycleSteps =>
      'படிகள்: ரூட்டரை அணைக்கவும், பேட்டரி இருந்தால் அதை அகற்றவும், சில விநாடிகள் காத்திருந்து, மின்சாரத்தை மீண்டும் இணைக்கவும்.';

  @override
  String get railwireSoftResetTitle => '3. சாஃப்ட் ரீசெட்:';

  @override
  String get railwireSoftResetPurpose =>
      'நோக்கம்: ரூட்டரை மறுதொடக்கம் செய்யாமல் இணைப்புச் சிக்கல்களைச் சரிசெய்கிறது.';

  @override
  String get railwireSoftResetSteps =>
      'படிகள்: ரூட்டரை மோடத்துடன் இணைக்கும் கேபிளைப் பிரிக்கவும், சில விநாடிகள் காத்திருந்து, மீண்டும் இணைக்கவும். அல்லது, ஃபேக்டரி அமைப்புகளை மீட்டெடுக்க அல்லது பாதுகாப்பை மீட்டமைக்க ரூட்டர் கன்சோலைப் பயன்படுத்தவும்.';

  @override
  String get railwireFactoryResetTitle =>
      'ஃபேக்டரி ரீசெட் எப்போது செய்ய வேண்டும்';

  @override
  String get railwireFactoryResetContent =>
      'ஃபேக்டரி ரீசெட் அனைத்துத் தனிப்பயன் அமைப்புகளையும் அழித்து ரூட்டரை இயல்புநிலைக்கு மீட்டெடுக்கிறது. கோளாறுகள் அல்லது மால்வேருக்கு இது பயனுள்ளது, ஆனால் மறுதொடக்கம் அல்லது ஃபர்ம்வேர் புதுப்பிப்பு போன்ற எளிய தீர்வுகளுக்குப் பிறகு கடைசி வழியாக மட்டுமே பயன்படுத்தவும். உங்கள் தனிப்பட்ட தகவல்களைப் பாதுகாக்க, ரூட்டரை விற்கும் அல்லது அப்புறப்படுத்தும் முன் எப்போதும் ஃபேக்டரி ரீசெட் செய்யவும்.';

  @override
  String get railwireUsageSession => 'பயன்பாட்டு அமர்வு';

  @override
  String get railwireSessionActive => 'செயலில்';

  @override
  String get railwireSessionStartTime => 'தொடக்க நேரம்';

  @override
  String get railwireSessionEndTime => 'முடிவு நேரம்';

  @override
  String get railwireSessionUpload => 'பதிவேற்றம்';

  @override
  String get railwireSessionDownload => 'பதிவிறக்கம்';

  @override
  String get railwireSessionMac => 'MAC';

  @override
  String get railwireSessionFramedIp => 'Framed-IP';

  @override
  String get railwireSessionFramedIpv6 => 'Framed-IPv6';

  @override
  String get railwireSessionFramedIpv6Delegated => 'Framed-IPv6 Delegated';

  @override
  String get railwireSessionId => 'அமர்வு ID';

  @override
  String get railwireSessionNasIp => 'NAS IP';

  @override
  String get railwireSessionNasPort => 'NAS போர்ட்';

  @override
  String get railwireEndSession => 'அமர்வை முடி';

  @override
  String get railwireEndSessionConfirmTitle => 'இந்த அமர்வை முடிக்கவா?';

  @override
  String get railwireEndSessionConfirmBody =>
      'உங்கள் இணைய இணைப்பு துண்டிக்கப்படும். உங்கள் ரூட்டர் புதிய அமர்வுடன் மீண்டும் இணையும்.';

  @override
  String get railwireNoSessions => 'அமர்வுகள் எதுவும் இல்லை';

  @override
  String get railwireAboutUs => 'எங்களைப் பற்றி';

  @override
  String get railwireAppNameLabel => 'ஆப் பெயர்';

  @override
  String get railwireAppNameValue => 'RailWire Subscriber';

  @override
  String get railwireWebsiteLabel => 'இணையதளம்';

  @override
  String get railwireViewTermsAndPrivacy =>
      'விதிமுறைகள் மற்றும் தனியுரிமையைக் காண்க';
}
