enum AppLanguage {
  english(
    code: 'en',
    nativeLabel: 'English',
    bcp47: 'en-IN',
    aiLanguageName: 'simple everyday English',
    useDevanagari: false,
  ),
  hindi(
    code: 'hi',
    nativeLabel: 'हिन्दी',
    bcp47: 'hi-IN',
    aiLanguageName: 'simple everyday spoken Hindi in Devanagari',
    useDevanagari: true,
  ),
  marathi(
    code: 'mr',
    nativeLabel: 'मराठी',
    bcp47: 'mr-IN',
    aiLanguageName: 'simple everyday spoken Marathi in Devanagari',
    useDevanagari: true,
  );

  const AppLanguage({
    required this.code,
    required this.nativeLabel,
    required this.bcp47,
    required this.aiLanguageName,
    required this.useDevanagari,
  });

  final String code;
  final String nativeLabel;
  final String bcp47;
  final String aiLanguageName;
  final bool useDevanagari;

  AppLanguage next() => switch (this) {
    AppLanguage.english => AppLanguage.hindi,
    AppLanguage.hindi => AppLanguage.marathi,
    AppLanguage.marathi => AppLanguage.english,
  };

  static AppLanguage fromCode(String? code) {
    return AppLanguage.values.firstWhere(
      (lang) => lang.code == code,
      orElse: () => AppLanguage.english,
    );
  }
}

enum ScanMode {
  readText,
  describeScene;

  String get wireName => switch (this) {
    ScanMode.readText => 'READ_TEXT',
    ScanMode.describeScene => 'DESCRIBE_SCENE',
  };
}

enum CameraLaunchMode {
  live,
  readText,
  describeOnce,
}

enum QualityHint {
  good,
  lowLight,
  tooBrightGlare,
  blurry,
  noCameraFrame,
}

enum VoiceCommand {
  describeThis,
  readText,
  startCamera,
  repeat,
  stop,
  nightVisionOn,
  nightVisionOff,
  nightVisionToggle,
  lightOn,
  lightOff,
  changeLanguage,
  openSettings,
  openHelp,
  goHome,
  unknown,
}

enum ResultKind {
  textOcr,
  sceneDescription,
  error,
}

enum GeminiVoice {
  aoede(apiName: 'Aoede', label: 'Aoede — Warm & Clear'),
  kore(apiName: 'Kore', label: 'Kore — Calm & Steady'),
  puck(apiName: 'Puck', label: 'Puck — Friendly & Bright'),
  charon(apiName: 'Charon', label: 'Charon — Deep & Reassuring');

  const GeminiVoice({required this.apiName, required this.label});

  final String apiName;
  final String label;

  static GeminiVoice fromApiName(String? name) {
    return GeminiVoice.values.firstWhere(
      (v) => v.apiName.toLowerCase() == (name ?? '').toLowerCase(),
      orElse: () => GeminiVoice.aoede,
    );
  }
}
