import 'dart:async';
import 'dart:convert';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../client.dart';
import '../l10n/app_strings.dart';
import '../models/app_language.dart';
import '../models/lifelens_models.dart';
import '../services/ocr_service.dart';
import '../services/speech_service.dart';
import '../services/voice_command_parser.dart';
import '../services/voice_command_service.dart';

enum AppRoute {
  home,
  camera,
  processing,
  result,
  settings,
  help,
  history,
}

enum ProcessingKind {
  readText,
  describeScene,
  followUp,
}

class LifeLensController extends ChangeNotifier {
  LifeLensController({
    SpeechService? speechService,
    VoiceCommandService? voiceService,
    OcrService? ocrService,
  }) : speech = speechService ?? SpeechService(),
       voice = voiceService ?? VoiceCommandService(),
       _ocr = ocrService ?? OcrService() {
    speech.addListener(notifyListeners);
    voice.addListener(notifyListeners);
  }

  final SpeechService speech;
  final VoiceCommandService voice;
  final OcrService _ocr;

  StreamSubscription<List<ConnectivityResult>>? _connectivitySub;
  VoidCallback? _authListener;

  AppPreferencesState _preferences = const AppPreferencesState();
  AppPreferencesState get preferences => _preferences;
  AppStrings get strings => AppStrings.of(_preferences.language);

  List<LocalHistoryItem> _historyEntries = [];
  List<LocalHistoryItem> get historyEntries =>
      List.unmodifiable(_historyEntries);

  bool _isOnline = true;
  bool get isOnline => _isOnline;

  bool get isSpeaking => speech.isSpeaking;
  bool get isListening => voice.isListening;
  bool get isAuthenticated => client.auth.isAuthenticated;

  CameraLaunchMode _cameraLaunchMode = CameraLaunchMode.live;
  CameraLaunchMode get cameraLaunchMode => _cameraLaunchMode;

  ScanMode _activeScanMode = ScanMode.describeScene;
  ScanMode get activeScanMode => _activeScanMode;

  ProcessingKind _processingKind = ProcessingKind.readText;
  ProcessingKind get processingKind => _processingKind;

  ScanResult? _scanResult;
  ScanResult? get scanResult => _scanResult;

  List<FollowUpMessage> _followUps = [];
  List<FollowUpMessage> get followUps => List.unmodifiable(_followUps);

  bool _isAskingFollowUp = false;
  bool get isAskingFollowUp => _isAskingFollowUp;

  bool _pendingConsent = false;
  bool get pendingConsent => _pendingConsent;

  bool _isLivePaused = false;
  bool get isLivePaused => _isLivePaused;

  bool _isLiveAnalyzing = false;
  bool get isLiveAnalyzing => _isLiveAnalyzing;

  String _liveTranscript = '';
  String get liveTranscript => _liveTranscript;

  bool _liveUsingOfflineOcr = false;
  bool get liveUsingOfflineOcr => _liveUsingOfflineOcr;

  bool _torchEnabled = false;
  bool get torchEnabled => _torchEnabled;

  // Held strictly in RAM for the current scan & follow-up Q&A; never written to disk.
  Uint8List? _activeImageBytes;
  String _activeImageMime = 'image/jpeg';
  bool get hasActiveImage => _activeImageBytes != null;

  ScanMode? _deferredCloudMode;
  int _followUpIdCounter = 0;
  final Map<String, ({ScanResult result, DateTime expiresAt})> _analysisCache =
      {};

  String get serverUrl => currentServerUrl;

  Future<void> updateServerUrl(String? url) async {
    await reinitializeClient(url);
    if (client.auth.isAuthenticated) {
      await _syncFromServer();
    }
    notifyListeners();
  }

  Future<void> initialize() async {
    await _loadLocalPreferences();
    await _checkConnectivity();
    _connectivitySub = Connectivity().onConnectivityChanged.listen((results) {
      _isOnline = !results.contains(ConnectivityResult.none);
      notifyListeners();
    });

    _authListener = () {
      if (client.auth.isAuthenticated) {
        unawaited(_syncFromServer());
      }
      notifyListeners();
    };
    client.auth.authInfoListenable.addListener(_authListener!);

    if (client.auth.isAuthenticated) {
      await _syncFromServer();
    }
  }

  Future<void> _checkConnectivity() async {
    try {
      final results = await Connectivity().checkConnectivity();
      _isOnline = !results.contains(ConnectivityResult.none);
      notifyListeners();
    } catch (_) {
      _isOnline = true;
    }
  }

  Future<void> _loadLocalPreferences() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      _preferences = AppPreferencesState(
        language: AppLanguage.fromCode(prefs.getString('language_code')),
        speechRate: (prefs.getDouble('speech_rate') ?? 0.95).clamp(0.55, 1.5),
        selectedVoiceName: prefs.getString('selected_voice_name') ?? '',
        cloudConsentGranted: prefs.getBool('cloud_consent_granted') ?? false,
        historyEnabled: prefs.getBool('history_enabled') ?? false,
        respectTalkBack: prefs.getBool('respect_talkback') ?? true,
        useExpressiveAiVoice: prefs.getBool('use_expressive_ai_voice') ?? true,
        geminiVoiceName: prefs.getString('gemini_voice_name') ?? 'Aoede',
        nightVisionEnabled: prefs.getBool('night_vision_enabled') ?? false,
        autoNightVision: prefs.getBool('auto_night_vision') ?? true,
        wakeWordEnabled: prefs.getBool('wake_word_enabled') ?? true,
      );
      notifyListeners();
    } catch (e) {
      debugPrint('Failed to load local preferences: $e');
    }
  }

  Future<void> _saveLocalPreferences() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('language_code', _preferences.language.code);
      await prefs.setDouble('speech_rate', _preferences.speechRate);
      await prefs.setString(
        'selected_voice_name',
        _preferences.selectedVoiceName,
      );
      await prefs.setBool(
        'cloud_consent_granted',
        _preferences.cloudConsentGranted,
      );
      await prefs.setBool('history_enabled', _preferences.historyEnabled);
      await prefs.setBool('respect_talkback', _preferences.respectTalkBack);
      await prefs.setBool(
        'use_expressive_ai_voice',
        _preferences.useExpressiveAiVoice,
      );
      await prefs.setString('gemini_voice_name', _preferences.geminiVoiceName);
      await prefs.setBool(
        'night_vision_enabled',
        _preferences.nightVisionEnabled,
      );
      await prefs.setBool('auto_night_vision', _preferences.autoNightVision);
      await prefs.setBool('wake_word_enabled', _preferences.wakeWordEnabled);
    } catch (e) {
      debugPrint('Failed to save local preferences: $e');
    }
  }

  Future<void> _syncFromServer() async {
    if (!client.auth.isAuthenticated) return;
    try {
      final serverPrefs = await client.preferences.getPreferences();
      _preferences = AppPreferencesState.fromServer(serverPrefs);
      await _saveLocalPreferences();
      await refreshHistory();
      notifyListeners();
    } catch (e) {
      debugPrint('Server preferences sync skipped: $e');
    }
  }

  Future<void> _pushPreferencesToServer() async {
    await _saveLocalPreferences();
    if (!client.auth.isAuthenticated) return;
    try {
      await client.preferences.updatePreferences(_preferences.toServer());
    } catch (e) {
      debugPrint('Server preferences update skipped: $e');
    }
  }

  Future<void> refreshHistory() async {
    if (!client.auth.isAuthenticated) return;
    try {
      final entries = await client.history.listHistory(limit: 100);
      _historyEntries = entries.map(LocalHistoryItem.fromServer).toList();
      notifyListeners();
    } catch (e) {
      debugPrint('Failed to load server history: $e');
    }
  }

  Future<void> announceButton(String message) async {
    await speech.speak(
      message,
      language: _preferences.language,
      speechRate: _preferences.speechRate,
      useExpressiveAiVoice: _preferences.useExpressiveAiVoice,
      geminiVoiceName: _preferences.geminiVoiceName,
      isOnline: _isOnline,
      preferInstantLocal: true,
      saveAsLast: false,
    );
  }

  Future<void> speakContent(String text, {bool saveAsLast = true}) async {
    await speech.speak(
      text,
      language: _preferences.language,
      speechRate: _preferences.speechRate,
      useExpressiveAiVoice: _preferences.useExpressiveAiVoice,
      geminiVoiceName: _preferences.geminiVoiceName,
      isOnline: _isOnline,
      preferInstantLocal: false,
      saveAsLast: saveAsLast,
    );
  }

  Future<void> stopSpeech() => speech.stop();

  Future<void> repeatLast() async {
    final last = speech.lastSpokenText;
    if (last.isEmpty) {
      await announceButton(strings.btnNothingToRepeatAnnounce);
    } else {
      await speakContent(last, saveAsLast: false);
    }
  }

  Future<void> speakSlower() async {
    final last = speech.lastSpokenText;
    if (last.isEmpty) return;
    await speech.speak(
      last,
      language: _preferences.language,
      speechRate: (_preferences.speechRate * 0.78).clamp(0.55, 1.2),
      useExpressiveAiVoice: _preferences.useExpressiveAiVoice,
      geminiVoiceName: _preferences.geminiVoiceName,
      isOnline: _isOnline,
      preferInstantLocal: true,
      saveAsLast: false,
    );
  }

  void openCameraMode(CameraLaunchMode mode) {
    _cameraLaunchMode = mode;
    _activeScanMode = mode == CameraLaunchMode.readText
        ? ScanMode.readText
        : ScanMode.describeScene;
    _isLivePaused = false;
    _liveTranscript = '';
    _liveUsingOfflineOcr = false;
    _pendingConsent = false;
    notifyListeners();
  }

  void setScanMode(ScanMode mode) {
    _activeScanMode = mode;
    notifyListeners();
  }

  void toggleLivePause() {
    _isLivePaused = !_isLivePaused;
    if (_isLivePaused) {
      unawaited(announceButton(strings.btnPauseAnnounce));
    } else {
      unawaited(announceButton(strings.btnStartAnnounce));
    }
    notifyListeners();
  }

  void clearActiveImage() {
    _activeImageBytes = null;
    _followUps = [];
    _scanResult = null;
    notifyListeners();
  }

  /// Analyzes a captured or selected image frame according to [mode].
  /// Returns `true` if a [ScanResult] is ready, `false` if waiting for cloud consent.
  Future<bool> analyzeImage(
    Uint8List imageBytes, {
    String mimeType = 'image/jpeg',
    ScanMode? modeOverride,
  }) async {
    final mode = modeOverride ?? _activeScanMode;
    _activeImageBytes = imageBytes;
    _activeImageMime = mimeType;
    _followUps = [];
    _processingKind = mode == ScanMode.readText
        ? ProcessingKind.readText
        : ProcessingKind.describeScene;
    _isLiveAnalyzing = true;
    notifyListeners();

    try {
      final cacheKey = _imageCacheKey(mode, _preferences.language, imageBytes);
      final cached = _analysisCache[cacheKey];
      if (cached != null && DateTime.now().isBefore(cached.expiresAt)) {
        _scanResult = cached.result;
        _liveTranscript = cached.result.text;
        unawaited(speakContent(cached.result.text));
        return true;
      }

      if (mode == ScanMode.readText) {
        final ocrOutcome = await _ocr.recognizeText(
          imageBytes,
          _preferences.language,
        );
        if (ocrOutcome.status == OcrStatus.success) {
          _liveUsingOfflineOcr = true;
          _liveTranscript = ocrOutcome.text;
          final result = ScanResult(
            mode: ScanMode.readText,
            kind: ResultKind.textOcr,
            text: ocrOutcome.text,
          );
          _scanResult = result;
          _cacheAnalysis(cacheKey, result);
          unawaited(speakContent(ocrOutcome.text));
          unawaited(_saveHistoryIfEnabled(ScanMode.readText, ocrOutcome.text));
          return true;
        }
        if (ocrOutcome.status == OcrStatus.unclear) {
          _liveUsingOfflineOcr = true;
          _liveTranscript = strings.ocrUnclearMessage;
          _scanResult = ScanResult(
            mode: ScanMode.readText,
            kind: ResultKind.error,
            text: strings.ocrUnclearMessage,
          );
          unawaited(speakContent(strings.ocrUnclearMessage));
          return true;
        }
        // Web fallback: requires explicit cloud consent before Gemini OCR
        if (!_preferences.cloudConsentGranted) {
          _deferredCloudMode = ScanMode.readText;
          _pendingConsent = true;
          notifyListeners();
          return false;
        }
        return await _runCloudReadText(imageBytes, mimeType);
      }

      // Describe Scene: always requires cloud consent
      if (!_preferences.cloudConsentGranted) {
        _deferredCloudMode = ScanMode.describeScene;
        _pendingConsent = true;
        notifyListeners();
        return false;
      }
      return await _runCloudDescribeScene(imageBytes, mimeType);
    } finally {
      _isLiveAnalyzing = false;
      notifyListeners();
    }
  }

  Future<bool> _runCloudReadText(Uint8List bytes, String mimeType) async {
    _liveUsingOfflineOcr = false;
    if (!_isOnline) {
      _scanResult = ScanResult(
        mode: ScanMode.readText,
        kind: ResultKind.error,
        text: strings.noInternetError,
      );
      unawaited(speakContent(strings.noInternetError));
      return true;
    }

    try {
      final response = await client.vision.readText(
        base64Encode(bytes),
        mimeType,
        _preferences.language.code,
      );
      final text = response.text.trim();
      _liveTranscript = text;
      final result = ScanResult(
        mode: ScanMode.readText,
        kind: response.isError ? ResultKind.error : ResultKind.textOcr,
        text: text,
      );
      _scanResult = result;
      unawaited(speakContent(text));
      if (!response.isError) {
        _cacheAnalysis(
          _imageCacheKey(ScanMode.readText, _preferences.language, bytes),
          result,
        );
        unawaited(_saveHistoryIfEnabled(ScanMode.readText, text));
      }
      return true;
    } catch (e) {
      final msg = '${strings.serviceErrorPrefix} ($e)';
      _scanResult = ScanResult(
        mode: ScanMode.readText,
        kind: ResultKind.error,
        text: msg,
      );
      unawaited(speakContent(strings.serviceErrorPrefix));
      return true;
    }
  }

  Future<bool> _runCloudDescribeScene(Uint8List bytes, String mimeType) async {
    _liveUsingOfflineOcr = false;
    if (!_isOnline) {
      _scanResult = ScanResult(
        mode: ScanMode.describeScene,
        kind: ResultKind.error,
        text: strings.noInternetError,
      );
      unawaited(speakContent(strings.noInternetError));
      return true;
    }

    try {
      final response = await client.vision.describeScene(
        base64Encode(bytes),
        mimeType,
        _preferences.language.code,
      );
      final text = response.text.trim();
      _liveTranscript = text;
      final result = ScanResult(
        mode: ScanMode.describeScene,
        kind: response.isError ? ResultKind.error : ResultKind.sceneDescription,
        text: text,
        warningBanner: response.isError ? null : strings.sceneSafetyReminder,
      );
      _scanResult = result;
      unawaited(speakContent(text));
      if (!response.isError) {
        _cacheAnalysis(
          _imageCacheKey(ScanMode.describeScene, _preferences.language, bytes),
          result,
        );
        unawaited(_saveHistoryIfEnabled(ScanMode.describeScene, text));
      }
      return true;
    } catch (e) {
      final msg = '${strings.serviceErrorPrefix} ($e)';
      _scanResult = ScanResult(
        mode: ScanMode.describeScene,
        kind: ResultKind.error,
        text: msg,
      );
      unawaited(speakContent(strings.serviceErrorPrefix));
      return true;
    }
  }

  Future<bool> approveCloudConsent({required bool rememberChoice}) async {
    _pendingConsent = false;
    if (rememberChoice) {
      _preferences = _preferences.copyWith(cloudConsentGranted: true);
      await _pushPreferencesToServer();
    }
    unawaited(announceButton(strings.btnYesInternetAnnounce));

    final bytes = _activeImageBytes;
    final mode = _deferredCloudMode;
    _deferredCloudMode = null;
    if (bytes != null && mode != null) {
      _isLiveAnalyzing = true;
      notifyListeners();
      try {
        if (mode == ScanMode.readText) {
          return await _runCloudReadText(bytes, _activeImageMime);
        }
        return await _runCloudDescribeScene(bytes, _activeImageMime);
      } finally {
        _isLiveAnalyzing = false;
        notifyListeners();
      }
    }
    notifyListeners();
    return false;
  }

  void declineCloudConsent() {
    _pendingConsent = false;
    _deferredCloudMode = null;
    unawaited(announceButton(strings.btnNoInternetAnnounce));
    notifyListeners();
  }

  Future<void> askFollowUp(String question) async {
    final cleanQ = question.trim();
    if (cleanQ.isEmpty) return;

    final bytes = _activeImageBytes;
    if (bytes == null) {
      _followUps = [
        ..._followUps,
        FollowUpMessage(
          id: ++_followUpIdCounter,
          question: cleanQ,
          answer: strings.imageUnavailableError,
          isError: true,
        ),
      ];
      unawaited(speakContent(strings.imageUnavailableError));
      notifyListeners();
      return;
    }

    _isAskingFollowUp = true;
    notifyListeners();

    try {
      final response = await client.vision.askFollowUp(
        base64Encode(bytes),
        _activeImageMime,
        _preferences.language.code,
        cleanQ,
        previousContext: _scanResult?.text,
      );
      _followUps = [
        ..._followUps,
        FollowUpMessage(
          id: ++_followUpIdCounter,
          question: cleanQ,
          answer: response.text,
          isError: response.isError,
        ),
      ];
      unawaited(speakContent(response.text));
    } catch (e) {
      _followUps = [
        ..._followUps,
        FollowUpMessage(
          id: ++_followUpIdCounter,
          question: cleanQ,
          answer: strings.serviceErrorPrefix,
          isError: true,
        ),
      ];
      unawaited(speakContent(strings.serviceErrorPrefix));
    } finally {
      _isAskingFollowUp = false;
      notifyListeners();
    }
  }

  Future<void> _saveHistoryIfEnabled(ScanMode mode, String text) async {
    if (!_preferences.historyEnabled || text.trim().isEmpty) return;
    if (client.auth.isAuthenticated) {
      try {
        final saved = await client.history.saveEntry(
          mode.wireName,
          text.trim(),
          _preferences.language.code,
        );
        _historyEntries = [
          LocalHistoryItem.fromServer(saved),
          ..._historyEntries,
        ];
        notifyListeners();
        return;
      } catch (e) {
        debugPrint('Server history save failed: $e');
      }
    }
    _historyEntries = [
      LocalHistoryItem(
        id: DateTime.now().millisecondsSinceEpoch,
        mode: mode.wireName,
        text: text.trim(),
        languageCode: _preferences.language.code,
        createdAt: DateTime.now(),
      ),
      ..._historyEntries,
    ];
    notifyListeners();
  }

  Future<void> deleteHistoryEntry(int id) async {
    if (client.auth.isAuthenticated) {
      try {
        await client.history.deleteEntry(id);
      } catch (e) {
        debugPrint('Server deleteHistoryEntry failed: $e');
      }
    }
    _historyEntries = _historyEntries.where((e) => e.id != id).toList();
    notifyListeners();
  }

  Future<void> clearHistory() async {
    if (client.auth.isAuthenticated) {
      try {
        await client.history.clearHistory();
      } catch (e) {
        debugPrint('Server clearHistory failed: $e');
      }
    }
    _historyEntries = [];
    unawaited(announceButton(strings.historyClearedMessage));
    notifyListeners();
  }

  Future<void> setLanguage(
    AppLanguage language, {
    bool announce = true,
  }) async {
    _preferences = _preferences.copyWith(language: language);
    await _pushPreferencesToServer();
    if (announce) {
      await speakContent(strings.languageChangedTo(language.nativeLabel));
    }
    notifyListeners();
  }

  Future<void> setSpeechRate(double rate) async {
    _preferences = _preferences.copyWith(speechRate: rate);
    await _pushPreferencesToServer();
    notifyListeners();
  }

  Future<void> setUseExpressiveAiVoice(bool enabled) async {
    _preferences = _preferences.copyWith(useExpressiveAiVoice: enabled);
    await _pushPreferencesToServer();
    unawaited(
      announceButton(
        enabled
            ? strings.btnNaturalVoiceOnAnnounce
            : strings.btnNaturalVoiceOffAnnounce,
      ),
    );
    notifyListeners();
  }

  Future<void> setGeminiVoiceName(String voiceName) async {
    _preferences = _preferences.copyWith(geminiVoiceName: voiceName);
    await _pushPreferencesToServer();
    notifyListeners();
  }

  Future<void> setNightVisionEnabled(
    bool enabled, {
    bool announce = true,
  }) async {
    _preferences = _preferences.copyWith(nightVisionEnabled: enabled);
    await _pushPreferencesToServer();
    if (announce) {
      unawaited(
        announceButton(
          enabled
              ? strings.btnNightVisionOnAnnounce
              : strings.btnNightVisionOffAnnounce,
        ),
      );
    }
    notifyListeners();
  }

  Future<void> setAutoNightVision(bool enabled) async {
    _preferences = _preferences.copyWith(autoNightVision: enabled);
    await _pushPreferencesToServer();
    unawaited(
      announceButton(
        enabled
            ? strings.btnAutoNightVisionOnAnnounce
            : strings.btnAutoNightVisionOffAnnounce,
      ),
    );
    notifyListeners();
  }

  Future<void> setWakeWordEnabled(bool enabled) async {
    _preferences = _preferences.copyWith(wakeWordEnabled: enabled);
    await _pushPreferencesToServer();
    unawaited(
      announceButton(
        enabled
            ? strings.btnWakeWordOnAnnounce
            : strings.btnWakeWordOffAnnounce,
      ),
    );
    notifyListeners();
  }

  Future<void> setRespectTalkBack(bool enabled) async {
    _preferences = _preferences.copyWith(respectTalkBack: enabled);
    await _pushPreferencesToServer();
    notifyListeners();
  }

  Future<void> setCloudConsentGranted(bool granted) async {
    _preferences = _preferences.copyWith(cloudConsentGranted: granted);
    await _pushPreferencesToServer();
    if (!granted) {
      unawaited(announceButton(strings.btnAskBeforeInternetAnnounce));
    }
    notifyListeners();
  }

  Future<void> setHistoryEnabled(bool enabled) async {
    _preferences = _preferences.copyWith(historyEnabled: enabled);
    await _pushPreferencesToServer();
    unawaited(
      announceButton(
        enabled
            ? strings.btnSaveTextOnAnnounce
            : strings.btnSaveTextOffAnnounce,
      ),
    );
    notifyListeners();
  }

  void setTorchEnabled(bool enabled) {
    _torchEnabled = enabled;
    unawaited(
      announceButton(
        enabled ? strings.btnLightOnAnnounce : strings.btnLightOffAnnounce,
      ),
    );
    notifyListeners();
  }

  /// Processes a voice transcript and invokes [onNavigate] if navigation is requested.
  Future<void> handleVoiceTranscript(
    String transcript, {
    void Function(AppRoute route)? onNavigate,
  }) async {
    final parsed = VoiceCommandParser.parse(transcript);
    switch (parsed.command) {
      case VoiceCommand.stop:
        await stopSpeech();
        await announceButton(strings.btnStopVoiceAnnounce);
      case VoiceCommand.repeat:
        await repeatLast();
      case VoiceCommand.nightVisionOn:
        await setNightVisionEnabled(true);
      case VoiceCommand.nightVisionOff:
        await setNightVisionEnabled(false);
      case VoiceCommand.nightVisionToggle:
        await setNightVisionEnabled(!_preferences.nightVisionEnabled);
      case VoiceCommand.lightOn:
        setTorchEnabled(true);
      case VoiceCommand.lightOff:
        setTorchEnabled(false);
      case VoiceCommand.changeLanguage:
        final next = parsed.requestedLanguage ?? _preferences.language.next();
        await setLanguage(next, announce: true);
      case VoiceCommand.readText:
        openCameraMode(CameraLaunchMode.readText);
        onNavigate?.call(AppRoute.camera);
      case VoiceCommand.describeThis:
        openCameraMode(CameraLaunchMode.describeOnce);
        onNavigate?.call(AppRoute.camera);
      case VoiceCommand.startCamera:
        openCameraMode(CameraLaunchMode.live);
        onNavigate?.call(AppRoute.camera);
      case VoiceCommand.openSettings:
        onNavigate?.call(AppRoute.settings);
      case VoiceCommand.openHelp:
        onNavigate?.call(AppRoute.help);
      case VoiceCommand.goHome:
        onNavigate?.call(AppRoute.home);
      case VoiceCommand.unknown:
        if (hasActiveImage) {
          await askFollowUp(transcript);
        } else {
          await announceButton(strings.voiceUnclearMessage);
        }
    }
  }

  String _imageCacheKey(
    ScanMode mode,
    AppLanguage language,
    Uint8List bytes,
  ) {
    final len = bytes.length;
    final sample = len > 32
        ? '${bytes.sublist(0, 16)}-${bytes.sublist(len - 16)}'
        : '$bytes';
    return '${mode.wireName}|${language.code}|$len|$sample';
  }

  void _cacheAnalysis(String key, ScanResult result) {
    if (_analysisCache.length >= 24) {
      _analysisCache.remove(_analysisCache.keys.first);
    }
    _analysisCache[key] = (
      result: result,
      expiresAt: DateTime.now().add(const Duration(minutes: 2)),
    );
  }

  @override
  void dispose() {
    unawaited(_connectivitySub?.cancel());
    if (_authListener != null) {
      client.auth.authInfoListenable.removeListener(_authListener!);
    }
    speech.removeListener(notifyListeners);
    voice.removeListener(notifyListeners);
    speech.dispose();
    voice.dispose();
    _ocr.dispose();
    super.dispose();
  }
}
