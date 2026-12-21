import 'package:kfon_subscriber/shared/widgets/railwire_help_contacts.dart';

class MisConstant {
  /// Version shown on About App and App update, e.g. v1.1.1 (4). Set by hand,
  /// not read from pubspec.yaml, so it can differ from the installed build.
  static const kDisplayVersion = 'v1.1.0 (8)';
  static const kDownloadDirectoryPath = "/storage/emulated/0/Download";
  static const kRailWireTalkAgent = '+919633200178';
  static const kKfonTalkAgent = '+918129987801';
  static const kRailWireCopyright = '© 2025 RailTel All Rights Reserved';
  static const kKfonCopyright = '© 2026 K-FON All rights reserved';
  static const kRailwirePrivacyPolicy =
      'https://railwire.co.in/privacy_policy.php';
  static const kKfonPrivacyPolicy =
      'https://kfon.kerala.gov.in/en/privacy-policy/';
  static const kRailwireTermsOfService =
      'https://railwire.co.in/termsofservice.php';
  static const kKfonTermsOfService = '';
  // RW_MOB_SUB_073: RailWire showed KFON's address. The RailWire contacts
  // are the old RailWire app's, shared with the Need Help sheet; no postal
  // address yet (the old app had none).
  static const kRailwireContactUs =
      'RailWire (RailTel Corporation of India Ltd.)\n'
      'Toll-free number: ${RailwireContacts.tollFreeDisplay}\n'
      'Appellate email: ${RailwireContacts.appellateEmail}\n'
      'Appellate phone: ${RailwireContacts.appellatePhoneDisplay}\n'
      'Website: www.railwire.co.in';
  static const kKfonContactUs =
      "Kerala Fibre Optic Network Limited\n2nd Floor, Jeevan Prakash,\nLIC Building Pattom P.O,\nTrivandrum- 695004\nPhone : 0471 6630830\nToll-free number: 1800-570-4466";
}
