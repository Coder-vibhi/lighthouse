// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lifelens/l10n/app_strings.dart';
import 'package:lifelens/models/app_language.dart';
import 'package:lifelens/models/lifelens_models.dart';
import 'package:lifelens/screens/help_and_safety_screen.dart';
import 'package:lifelens/screens/history_screen.dart';
import 'package:lifelens/screens/home_screen.dart';
import 'package:lifelens/screens/processing_screen.dart';
import 'package:lifelens/screens/result_screen.dart';
import 'package:lifelens/screens/settings_screen.dart';
import 'package:lifelens/state/lifelens_controller.dart';
import 'package:lifelens/theme/lifelens_theme.dart';

void main() {
  testWidgets('HomeScreen renders all 4 tiles and Voice Commands in EN/HI/MR', (
    tester,
  ) async {
    for (final lang in AppLanguage.values) {
      final s = AppStrings.of(lang);
      await tester.pumpWidget(
        MaterialApp(
          theme: buildLifeLensTheme(useDevanagari: lang.useDevanagari),
          home: HomeScreen(
            strings: s,
            isListening: false,
            onStartCamera: () {},
            onReadText: () {},
            onDescribeScene: () {},
            onOpenSettings: () {},
            onVoiceCommandsClick: () {},
          ),
        ),
      );

      expect(find.text(s.appName), findsOneWidget);
      expect(find.text(s.startCamera), findsOneWidget);
      expect(find.text(s.readText), findsOneWidget);
      expect(find.text(s.describeScene), findsOneWidget);
      expect(find.text(s.settings), findsOneWidget);
      expect(find.text(s.voiceCommandsSectionLabel), findsOneWidget);
    }
  });

  testWidgets(
    'Processing, Result, History, Help, and Settings screens render',
    (
      tester,
    ) async {
      final s = AppStrings.english;

      await tester.pumpWidget(
        MaterialApp(
          theme: buildLifeLensTheme(),
          home: ProcessingScreen(
            strings: s,
            processingKind: ProcessingKind.readText,
            isSpeaking: false,
            onStopSpeech: () {},
            onCancel: () {},
          ),
        ),
      );
      expect(find.text(s.processingReadTitle), findsAtLeastNWidgets(1));
      expect(find.text(s.cancel), findsOneWidget);

      await tester.pumpWidget(
        MaterialApp(
          theme: buildLifeLensTheme(),
          home: ResultScreen(
            strings: s,
            result: ScanResult(
              mode: ScanMode.readText,
              kind: ResultKind.textOcr,
              text: 'Aspirin 100mg',
            ),
            followUps: const [],
            isAskingFollowUp: false,
            hasActiveImage: true,
            isSpeaking: false,
            isListening: false,
            onRepeat: () {},
            onSlower: () {},
            onStopSpeech: () {},
            onSpeakText: (_) {},
            onAskFollowUp: (_) {},
            onAskByVoice: () {},
            onStopListening: () {},
            onNewScan: (_) {},
            onReturnHome: () {},
          ),
        ),
      );
      expect(find.text('Aspirin 100mg'), findsOneWidget);
      expect(find.text(s.followUpTitle), findsOneWidget);

      await tester.pumpWidget(
        MaterialApp(
          theme: buildLifeLensTheme(),
          home: HistoryScreen(
            strings: s,
            historyEnabled: true,
            entries: [
              LocalHistoryItem(
                id: 1,
                mode: 'READ_TEXT',
                text: 'Saved sample text',
                languageCode: 'en',
                createdAt: DateTime(2026, 12, 24, 15, 0),
              ),
            ],
            isSpeaking: false,
            onSpeakEntry: (_) {},
            onDeleteEntry: (_) {},
            onClearAll: () {},
            onStopSpeech: () {},
            onBack: () {},
          ),
        ),
      );
      expect(find.text('Saved sample text'), findsOneWidget);

      await tester.pumpWidget(
        MaterialApp(
          theme: buildLifeLensTheme(),
          home: HelpAndSafetyScreen(
            strings: s,
            isSpeaking: false,
            onReadSafetyAloud: () {},
            onStopSpeech: () {},
            onBack: () {},
          ),
        ),
      );
      expect(find.text(s.safetyHeroTitle), findsOneWidget);

      await tester.pumpWidget(
        MaterialApp(
          theme: buildLifeLensTheme(),
          home: SettingsScreen(
            strings: s,
            preferences: const AppPreferencesState(),
            historyCount: 1,
            isSpeaking: false,
            isAuthenticated: false,
            onLanguageSelected: (_) {},
            onSpeechRateChange: (_) {},
            onUseExpressiveAiVoiceChange: (_) {},
            onGeminiVoiceChange: (_) {},
            onNightVisionChange: (_) {},
            onAutoNightVisionChange: (_) {},
            onWakeWordChange: (_) {},
            onRespectTalkBackChange: (_) {},
            onResetConsent: () {},
            onHistoryEnabledChange: (_) {},
            onOpenHistory: () {},
            onClearHistory: () {},
            onOpenHelp: () {},
            onTryVoiceNow: () {},
            onTestSpeech: () {},
            onReadSafetyAloud: () {},
            onStopSpeech: () {},
            onBack: () {},
          ),
        ),
      );
      expect(find.text(s.settingsTitle), findsOneWidget);
      expect(find.text(s.languageSection), findsOneWidget);
    },
  );
}
