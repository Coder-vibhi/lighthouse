import 'package:lifelens_client/lifelens_client.dart';

import '../models/app_language.dart';

class FollowUpMessage {
  const FollowUpMessage({
    required this.id,
    required this.question,
    required this.answer,
    this.isError = false,
  });

  final int id;
  final String question;
  final String answer;
  final bool isError;
}

class ScanResult {
  ScanResult({
    required this.mode,
    required this.kind,
    required this.text,
    DateTime? timestamp,
    this.warningBanner,
  }) : timestamp = timestamp ?? DateTime.now();

  final ScanMode mode;
  final ResultKind kind;
  final String text;
  final DateTime timestamp;
  final String? warningBanner;
}

class LocalHistoryItem {
  const LocalHistoryItem({
    this.id,
    required this.mode,
    required this.text,
    required this.languageCode,
    required this.createdAt,
  });

  final int? id;
  final String mode;
  final String text;
  final String languageCode;
  final DateTime createdAt;

  factory LocalHistoryItem.fromServer(ScanHistoryEntry entry) {
    return LocalHistoryItem(
      id: entry.id,
      mode: entry.mode,
      text: entry.text,
      languageCode: entry.languageCode,
      createdAt: entry.createdAt,
    );
  }
}

class AppPreferencesState {
  const AppPreferencesState({
    this.language = AppLanguage.english,
    this.speechRate = 0.95,
    this.selectedVoiceName = '',
    this.cloudConsentGranted = false,
    this.historyEnabled = false,
    this.respectTalkBack = true,
    this.useExpressiveAiVoice = true,
    this.geminiVoiceName = 'Aoede',
    this.nightVisionEnabled = false,
    this.autoNightVision = true,
    this.wakeWordEnabled = true,
  });

  final AppLanguage language;
  final double speechRate;
  final String selectedVoiceName;
  final bool cloudConsentGranted;
  final bool historyEnabled;
  final bool respectTalkBack;
  final bool useExpressiveAiVoice;
  final String geminiVoiceName;
  final bool nightVisionEnabled;
  final bool autoNightVision;
  final bool wakeWordEnabled;

  AppPreferencesState copyWith({
    AppLanguage? language,
    double? speechRate,
    String? selectedVoiceName,
    bool? cloudConsentGranted,
    bool? historyEnabled,
    bool? respectTalkBack,
    bool? useExpressiveAiVoice,
    String? geminiVoiceName,
    bool? nightVisionEnabled,
    bool? autoNightVision,
    bool? wakeWordEnabled,
  }) {
    return AppPreferencesState(
      language: language ?? this.language,
      speechRate: (speechRate ?? this.speechRate).clamp(0.55, 1.5),
      selectedVoiceName: selectedVoiceName ?? this.selectedVoiceName,
      cloudConsentGranted: cloudConsentGranted ?? this.cloudConsentGranted,
      historyEnabled: historyEnabled ?? this.historyEnabled,
      respectTalkBack: respectTalkBack ?? this.respectTalkBack,
      useExpressiveAiVoice: useExpressiveAiVoice ?? this.useExpressiveAiVoice,
      geminiVoiceName: geminiVoiceName ?? this.geminiVoiceName,
      nightVisionEnabled: nightVisionEnabled ?? this.nightVisionEnabled,
      autoNightVision: autoNightVision ?? this.autoNightVision,
      wakeWordEnabled: wakeWordEnabled ?? this.wakeWordEnabled,
    );
  }

  factory AppPreferencesState.fromServer(UserPreference pref) {
    return AppPreferencesState(
      language: AppLanguage.fromCode(pref.languageCode),
      speechRate: pref.speechRate.clamp(0.55, 1.5),
      selectedVoiceName: pref.selectedVoiceName,
      cloudConsentGranted: pref.cloudConsentGranted,
      historyEnabled: pref.historyEnabled,
      respectTalkBack: pref.respectTalkBack,
      useExpressiveAiVoice: pref.useExpressiveAiVoice,
      geminiVoiceName: pref.geminiVoiceName,
      nightVisionEnabled: pref.nightVisionEnabled,
      autoNightVision: pref.autoNightVision,
      wakeWordEnabled: pref.wakeWordEnabled,
    );
  }

  UserPreference toServer() {
    return UserPreference(
      languageCode: language.code,
      speechRate: speechRate,
      selectedVoiceName: selectedVoiceName,
      cloudConsentGranted: cloudConsentGranted,
      historyEnabled: historyEnabled,
      respectTalkBack: respectTalkBack,
      useExpressiveAiVoice: useExpressiveAiVoice,
      geminiVoiceName: geminiVoiceName,
      nightVisionEnabled: nightVisionEnabled,
      autoNightVision: autoNightVision,
      wakeWordEnabled: wakeWordEnabled,
    );
  }
}
