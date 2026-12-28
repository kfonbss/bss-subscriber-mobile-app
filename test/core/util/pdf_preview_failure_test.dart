import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:kfon_subscriber/core/util/pdf_downloader/pdf_preview_and_download.dart';
import 'package:kfon_subscriber/l10n/bss_sub_localizations.dart';
import 'package:kfon_subscriber/shared/widgets/primary_button.dart';

const _pathProvider = MethodChannel('plugins.flutter.io/path_provider');

void main() {
  late Directory temp;

  setUp(() {
    FlutterSecureStorage.setMockInitialValues({});
    temp = Directory.systemTemp.createTempSync('pdf_preview_test');
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(_pathProvider, (_) async => temp.path);
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(_pathProvider, null);
    temp.deleteSync(recursive: true);
  });

  /// Opens the page with the server answering [status] and [body].
  Future<void> openPage(WidgetTester tester, int status, String body) async {
    final client = MockClient((_) async => http.Response(body, status));
    await tester.runAsync(
      () => http.runWithClient(() async {
        await tester.pumpWidget(
          const MaterialApp(
            localizationsDelegates: BssSubLocalizations.localizationsDelegates,
            supportedLocales: BssSubLocalizations.supportedLocales,
            home: PdfPreviewAndDownload(
              title: 'Invoice',
              pdfUrl: 'https://example.test/invoice.pdf',
            ),
          ),
        );
        // Real file work, so give it real time.
        for (var i = 0; i < 100; i++) {
          await tester.pump();
          if (find.byType(CircularProgressIndicator).evaluate().isEmpty) break;
          await Future<void>.delayed(const Duration(milliseconds: 20));
        }
      }, () => client),
    );
    await tester.pump();
  }

  void expectOnlyFailureText() {
    expect(find.text('Failed to load PDF.'), findsOneWidget);
    // No raw error, and nothing to download.
    expect(find.textContaining('Exception'), findsNothing);
    expect(find.textContaining('HTTP'), findsNothing);
    expect(find.byType(PrimaryButton), findsNothing);
  }

  testWidgets('a failed download shows the failure text', (tester) async {
    await openPage(tester, 500, '');
    expectOnlyFailureText();
  });

  testWidgets('a web page instead of the PDF shows it too', (tester) async {
    await openPage(tester, 200, '<!doctype html><html>404</html>');
    expect(find.byType(PDFView), findsNothing);
    expectOnlyFailureText();
  });

  testWidgets('an empty file shows it too', (tester) async {
    await openPage(tester, 200, '');
    expectOnlyFailureText();
  });

  testWidgets('a file the viewer cannot open shows it too', (tester) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    // Stands in for the native PDF view.
    final messenger = tester.binding.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(
      SystemChannels.platform_views,
      (_) async => null,
    );
    addTearDown(
      () => messenger.setMockMethodCallHandler(
        SystemChannels.platform_views,
        null,
      ),
    );
    // Bytes before the header are allowed.
    await openPage(tester, 200, '\n%PDF-1.7 broken');
    expect(find.text('Failed to load PDF.'), findsNothing);
    expect(find.byType(PrimaryButton), findsOneWidget);

    tester.widget<PDFView>(find.byType(PDFView)).onError!('corrupted');
    await tester.pump();
    expectOnlyFailureText();
    debugDefaultTargetPlatformOverride = null;
  });
}
