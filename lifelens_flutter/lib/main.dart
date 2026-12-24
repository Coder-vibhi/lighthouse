import 'dart:async';

// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import 'client.dart';
import 'models/app_language.dart';
import 'screens/camera_screen.dart';
import 'screens/help_and_safety_screen.dart';
import 'screens/history_screen.dart';
import 'screens/home_screen.dart';
import 'screens/processing_screen.dart';
import 'screens/result_screen.dart';
import 'screens/settings_screen.dart';
import 'state/lifelens_controller.dart';
import 'theme/lifelens_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await initializeClient();
  } catch (e) {
    debugPrint('initializeClient failed: $e');
  }
  final controller = LifeLensController();
  runApp(LifeLensApp(controller: controller));
  unawaited(controller.initialize());
}

class LifeLensApp extends StatefulWidget {
  const LifeLensApp({super.key, required this.controller});

  final LifeLensController controller;

  @override
  State<LifeLensApp> createState() => _LifeLensAppState();
}

class _LifeLensAppState extends State<LifeLensApp> {
  final GlobalKey<NavigatorState> _navKey = GlobalKey<NavigatorState>();

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_onControllerUpdate);
  }

  @override
  void dispose() {
    widget.controller.removeListener(_onControllerUpdate);
    widget.controller.dispose();
    super.dispose();
  }

  void _onControllerUpdate() {
    if (mounted) setState(() {});
  }

  void _navigateTo(AppRoute route) {
    final nav = _navKey.currentState;
    if (nav == null) return;
    switch (route) {
      case AppRoute.home:
        nav.popUntil((r) => r.isFirst);
      case AppRoute.camera:
        unawaited(nav.pushNamed('/camera'));
      case AppRoute.processing:
        unawaited(nav.pushNamed('/processing'));
      case AppRoute.result:
        unawaited(nav.pushNamed('/result'));
      case AppRoute.settings:
        unawaited(nav.pushNamed('/settings'));
      case AppRoute.history:
        unawaited(nav.pushNamed('/history'));
      case AppRoute.help:
        unawaited(nav.pushNamed('/help'));
    }
  }

  Future<void> _startVoiceCommandFlow() async {
    final c = widget.controller;
    if (c.isListening) {
      await c.voice.stopListening();
      return;
    }

    unawaited(c.announceButton(c.strings.btnVoiceCommandsAnnounce));
    final started = await c.voice.startListening(
      language: c.preferences.language,
      onFinalResult: (transcript) {
        unawaited(
          c.handleVoiceTranscript(transcript, onNavigate: _navigateTo),
        );
      },
      onUnavailable: () {
        if (!mounted) return;
        unawaited(_showVoiceCommandFallbackDialog());
      },
    );

    if (!started && mounted) {
      await _showVoiceCommandFallbackDialog();
    }
  }

  Future<void> _showVoiceCommandFallbackDialog() async {
    final c = widget.controller;
    final ctx = _navKey.currentContext;
    if (ctx == null) return;
    final textController = TextEditingController();

    await showDialog<void>(
      context: ctx,
      builder: (dialogCtx) => AlertDialog(
        title: Text(c.strings.voiceCommandsTitle),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(c.strings.voicePromptHint),
            const SizedBox(height: 12),
            TextField(
              controller: textController,
              autofocus: true,
              decoration: InputDecoration(
                hintText: c.strings.followUpHint,
                border: const OutlineInputBorder(),
              ),
              onSubmitted: (value) {
                Navigator.of(dialogCtx).pop();
                unawaited(
                  c.handleVoiceTranscript(value, onNavigate: _navigateTo),
                );
              },
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogCtx).pop(),
            child: Text(c.strings.cancel),
          ),
          ElevatedButton(
            onPressed: () {
              final value = textController.text;
              Navigator.of(dialogCtx).pop();
              unawaited(
                c.handleVoiceTranscript(value, onNavigate: _navigateTo),
              );
            },
            child: Text(c.strings.confirm),
          ),
        ],
      ),
    );
    textController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.controller;
    final strings = c.strings;

    return MaterialApp(
      navigatorKey: _navKey,
      title: strings.appName,
      debugShowCheckedModeBanner: false,
      theme: buildLifeLensTheme(
        useDevanagari: c.preferences.language.useDevanagari,
      ),
      initialRoute: '/',
      routes: {
        '/': (_) => HomeScreen(
          strings: strings,
          isListening: c.isListening,
          onStartCamera: () {
            unawaited(c.announceButton(strings.btnHomeStartCameraAnnounce));
            c.openCameraMode(CameraLaunchMode.live);
            _navigateTo(AppRoute.camera);
          },
          onReadText: () {
            unawaited(c.announceButton(strings.btnHomeReadTextAnnounce));
            c.openCameraMode(CameraLaunchMode.readText);
            _navigateTo(AppRoute.camera);
          },
          onDescribeScene: () {
            unawaited(c.announceButton(strings.btnHomeDescribeSceneAnnounce));
            c.openCameraMode(CameraLaunchMode.describeOnce);
            _navigateTo(AppRoute.camera);
          },
          onOpenSettings: () {
            unawaited(c.announceButton(strings.btnSettingsAnnounce));
            _navigateTo(AppRoute.settings);
          },
          onVoiceCommandsClick: () => unawaited(_startVoiceCommandFlow()),
        ),
        '/camera': (_) => CameraScreen(
          strings: strings,
          activeScanMode: c.activeScanMode,
          launchMode: c.cameraLaunchMode,
          isSpeaking: c.isSpeaking,
          isListening: c.isListening,
          isLivePaused: c.isLivePaused,
          isLiveAnalyzing: c.isLiveAnalyzing,
          liveUsingOfflineOcr: c.liveUsingOfflineOcr,
          liveTranscript: c.liveTranscript,
          pendingConsent: c.pendingConsent,
          nightVisionEnabled: c.preferences.nightVisionEnabled,
          torchEnabled: c.torchEnabled,
          onScanModeChanged: c.setScanMode,
          onCaptureImage: (bytes) async {
            final ready = await c.analyzeImage(bytes);
            if (ready && mounted) {
              _navigateTo(AppRoute.result);
            }
          },
          onTogglePause: c.toggleLivePause,
          onAskLive: () => unawaited(_startVoiceCommandFlow()),
          onStopListening: () => unawaited(c.voice.stopListening()),
          onRepeatLast: () => unawaited(c.repeatLast()),
          onToggleNightVision: (v) =>
              unawaited(c.setNightVisionEnabled(v, announce: true)),
          onToggleTorch: c.setTorchEnabled,
          onOpenSettings: () => _navigateTo(AppRoute.settings),
          onApproveConsent: (remember) async {
            final ready = await c.approveCloudConsent(rememberChoice: remember);
            if (ready && mounted) {
              _navigateTo(AppRoute.result);
            }
          },
          onDeclineConsent: c.declineCloudConsent,
          onBack: () {
            c.clearActiveImage();
            _navKey.currentState?.pop();
          },
        ),
        '/processing': (_) => ProcessingScreen(
          strings: strings,
          processingKind: c.processingKind,
          isSpeaking: c.isSpeaking,
          onStopSpeech: () => unawaited(c.stopSpeech()),
          onCancel: () {
            unawaited(c.announceButton(strings.cancelledMessage));
            _navKey.currentState?.pop();
          },
        ),
        '/result': (_) => ResultScreen(
          strings: strings,
          result: c.scanResult,
          followUps: c.followUps,
          isAskingFollowUp: c.isAskingFollowUp,
          hasActiveImage: c.hasActiveImage,
          isSpeaking: c.isSpeaking,
          isListening: c.isListening,
          onRepeat: () => unawaited(c.repeatLast()),
          onSlower: () => unawaited(c.speakSlower()),
          onStopSpeech: () => unawaited(c.stopSpeech()),
          onSpeakText: (t) => unawaited(c.speakContent(t)),
          onAskFollowUp: (q) => unawaited(c.askFollowUp(q)),
          onAskByVoice: () => unawaited(_startVoiceCommandFlow()),
          onStopListening: () => unawaited(c.voice.stopListening()),
          onNewScan: (mode) {
            c.openCameraMode(
              mode == ScanMode.readText
                  ? CameraLaunchMode.readText
                  : CameraLaunchMode.describeOnce,
            );
            _navKey.currentState?.pop();
          },
          onReturnHome: () => _navigateTo(AppRoute.home),
        ),
        '/settings': (_) => SettingsScreen(
          strings: strings,
          preferences: c.preferences,
          historyCount: c.historyEntries.length,
          isSpeaking: c.isSpeaking,
          isAuthenticated: c.isAuthenticated,
          onLanguageSelected: (lang) =>
              unawaited(c.setLanguage(lang, announce: true)),
          onSpeechRateChange: (rate) => unawaited(c.setSpeechRate(rate)),
          onUseExpressiveAiVoiceChange: (v) =>
              unawaited(c.setUseExpressiveAiVoice(v)),
          onGeminiVoiceChange: (v) => unawaited(c.setGeminiVoiceName(v)),
          onNightVisionChange: (v) =>
              unawaited(c.setNightVisionEnabled(v, announce: true)),
          onAutoNightVisionChange: (v) => unawaited(c.setAutoNightVision(v)),
          onWakeWordChange: (v) => unawaited(c.setWakeWordEnabled(v)),
          onRespectTalkBackChange: (v) => unawaited(c.setRespectTalkBack(v)),
          onResetConsent: () => unawaited(c.setCloudConsentGranted(false)),
          onHistoryEnabledChange: (v) => unawaited(c.setHistoryEnabled(v)),
          onOpenHistory: () => _navigateTo(AppRoute.history),
          onClearHistory: () => unawaited(c.clearHistory()),
          onOpenHelp: () => _navigateTo(AppRoute.help),
          onTryVoiceNow: () => unawaited(_startVoiceCommandFlow()),
          onTestSpeech: () => unawaited(
            c.speakContent(strings.testSpeechSample, saveAsLast: false),
          ),
          onReadSafetyAloud: () => unawaited(
            c.speakContent(strings.spokenSafetySummary, saveAsLast: false),
          ),
          onStopSpeech: () => unawaited(c.stopSpeech()),
          onBack: () => _navKey.currentState?.pop(),
          serverUrl: c.serverUrl,
          onUpdateServerUrl: (url) => unawaited(c.updateServerUrl(url)),
        ),
        '/history': (_) => HistoryScreen(
          strings: strings,
          historyEnabled: c.preferences.historyEnabled,
          entries: c.historyEntries,
          isSpeaking: c.isSpeaking,
          onSpeakEntry: (t) => unawaited(c.speakContent(t)),
          onDeleteEntry: (id) => unawaited(c.deleteHistoryEntry(id)),
          onClearAll: () => unawaited(c.clearHistory()),
          onStopSpeech: () => unawaited(c.stopSpeech()),
          onBack: () => _navKey.currentState?.pop(),
        ),
        '/help': (_) => HelpAndSafetyScreen(
          strings: strings,
          isSpeaking: c.isSpeaking,
          onReadSafetyAloud: () => unawaited(
            c.speakContent(strings.spokenSafetySummary, saveAsLast: false),
          ),
          onStopSpeech: () => unawaited(c.stopSpeech()),
          onBack: () => _navKey.currentState?.pop(),
        ),
      },
    );
  }
}
