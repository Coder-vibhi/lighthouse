// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lifelens/client.dart';
import 'package:lifelens/l10n/app_strings.dart';
import 'package:lifelens/main.dart';
import 'package:lifelens/models/app_language.dart';
import 'package:lifelens/services/ocr_service.dart';
import 'package:lifelens/services/speech_service.dart';
import 'package:lifelens/services/voice_command_service.dart';
import 'package:lifelens/state/lifelens_controller.dart';
import 'package:lifelens_client/lifelens_client.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FakeSpeechService extends SpeechService {
  @override
  Future<void> speak(
    String text, {
    required AppLanguage language,
    required double speechRate,
    required bool useExpressiveAiVoice,
    required String geminiVoiceName,
    required bool isOnline,
    bool preferInstantLocal = false,
    bool saveAsLast = true,
  }) async {}

  @override
  Future<void> stop() async {}
}

class _FakeVoiceService extends VoiceCommandService {
  @override
  Future<bool> ensureInitialized() async => false;

  @override
  Future<bool> startListening({
    required AppLanguage language,
    required void Function(String finalTranscript) onFinalResult,
    VoidCallback? onUnavailable,
  }) async {
    onUnavailable?.call();
    return false;
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    SharedPreferences.setMockInitialValues({});
    const secureStorageChannel = MethodChannel(
      'plugins.it_nomads.com/flutter_secure_storage',
    );
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(secureStorageChannel, (call) async => null);

    client = Client('http://localhost:8080/')
      ..authSessionManager = FlutterAuthSessionManager();
  });

  testWidgets(
    'Full navigation across Home, Camera, Settings, History, Help, and EN/HI/MR',
    (tester) async {
      final controller = LifeLensController(
        speechService: _FakeSpeechService(),
        voiceService: _FakeVoiceService(),
        ocrService: OcrService(),
      );
      await controller.initialize();

      await tester.pumpWidget(LifeLensApp(controller: controller));
      await tester.pumpAndSettle();

      // 1. Home screen in English
      expect(find.text('LifeLens'), findsOneWidget);
      expect(find.text('Start Camera'), findsOneWidget);
      expect(find.text('Read Text'), findsOneWidget);
      expect(find.text('Describe Scene'), findsOneWidget);
      expect(find.text('Settings'), findsOneWidget);
      expect(find.text('Voice Commands'), findsOneWidget);

      // 2. Navigate to Camera (fallback UI in test/web)
      await tester.tap(find.text('Start Camera'));
      await tester.pumpAndSettle();
      expect(find.text('Live Camera'), findsOneWidget);
      expect(find.text('Take photo'), findsWidgets);

      // Toggle Night Vision in Camera
      await tester.tap(find.text('Night Vision'));
      await tester.pumpAndSettle();
      expect(controller.preferences.nightVisionEnabled, isTrue);

      // Navigate back to Home
      await tester.tap(find.byIcon(Icons.arrow_back));
      await tester.pumpAndSettle();
      expect(find.text('Start Camera'), findsOneWidget);

      // 3. Navigate to Settings & switch EN -> HI -> MR -> EN
      await tester.tap(find.text('Settings'));
      await tester.pumpAndSettle();
      expect(find.text('Language'), findsOneWidget);

      await tester.tap(find.text('हिन्दी'));
      await tester.pumpAndSettle();
      expect(find.text('सेटिंग'), findsOneWidget);

      await tester.tap(find.text('मराठी'));
      await tester.pumpAndSettle();
      expect(find.text('आवाज ऐका'), findsOneWidget);

      await tester.tap(find.text('English'));
      await tester.pumpAndSettle();
      expect(find.text('Settings'), findsOneWidget);

      // 4. Open Help & Safety from Settings
      await tester.scrollUntilVisible(
        find.text(AppStrings.english.helpAndSafety),
        300,
      );
      await tester.tap(find.text(AppStrings.english.helpAndSafety));
      await tester.pumpAndSettle();
      expect(find.text(AppStrings.english.safetyHeroTitle), findsOneWidget);
      await tester.tap(find.byIcon(Icons.arrow_back));
      await tester.pumpAndSettle();

      // 5. Open History from Settings
      await tester.scrollUntilVisible(
        find.text('${AppStrings.english.viewSavedText} (0)'),
        300,
      );
      await tester.tap(find.text('${AppStrings.english.viewSavedText} (0)'));
      await tester.pumpAndSettle();
      expect(find.text(AppStrings.english.historyEmptyTitle), findsOneWidget);
      await tester.tap(find.byIcon(Icons.arrow_back));
      await tester.pumpAndSettle();

      // Back to Home
      await tester.tap(find.byIcon(Icons.arrow_back));
      await tester.pumpAndSettle();
      expect(find.text('Voice Commands'), findsOneWidget);

      // 6. Voice Commands fallback dialog on Home
      await tester.tap(find.text('Voice Commands'));
      await tester.pumpAndSettle();
      expect(find.text(AppStrings.english.voiceCommandsTitle), findsOneWidget);
      await tester.tap(find.text(AppStrings.english.cancel));
      await tester.pumpAndSettle();

      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump();
      controller.dispose();
    },
  );
}
