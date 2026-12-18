import 'package:flutter/foundation.dart';

/// Prints [message] in debug builds only.
///
/// [debugPrint] also prints in release builds, where Android sends it to
/// logcat. Use this for logs that may hold payment or personal data.
void devLog(String message) {
  if (kDebugMode) debugPrint(message);
}
