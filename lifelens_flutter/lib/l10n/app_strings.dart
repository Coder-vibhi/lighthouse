import '../models/app_language.dart';

class AppStrings {
  const AppStrings({
    required this.appName,
    required this.appTagline,
    required this.startCamera,
    required this.startCameraDesc,
    required this.readText,
    required this.readTextDesc,
    required this.describeScene,
    required this.describeSceneDesc,
    required this.settings,
    required this.helpAndSafety,
    required this.history,
    required this.voiceCommand,
    required this.voiceListening,
    required this.stopListening,
    required this.stopSpeech,
    required this.stopShort,
    required this.repeat,
    required this.slower,
    required this.newScan,
    required this.back,
    required this.cancel,
    required this.capture,
    required this.retry,
    required this.close,
    required this.confirm,
    required this.speakingNow,
    required this.readyStatus,
    required this.talkBackActiveNote,
    required this.offlineBadge,
    required this.onlineBadge,
    required this.cameraTitleRead,
    required this.cameraTitleScene,
    required this.cameraPermissionTitle,
    required this.cameraPermissionBody,
    required this.grantCameraPermission,
    required this.openAppSettings,
    required this.cameraGuideRead,
    required this.cameraGuideScene,
    required this.hintGood,
    required this.hintLowLight,
    required this.hintGlare,
    required this.hintBlurry,
    required this.torchOn,
    required this.torchOff,
    required this.lightShort,
    required this.lightOnShort,
    required this.switchToReadText,
    required this.switchToDescribeScene,
    required this.photosNotSavedBadge,
    required this.tiltReminder,
    required this.consentTitle,
    required this.consentBody,
    required this.consentRemember,
    required this.consentAllow,
    required this.consentDecline,
    required this.processingReadTitle,
    required this.processingReadBody,
    required this.processingSceneTitle,
    required this.processingSceneBody,
    required this.processingFollowUpTitle,
    required this.processingFollowUpBody,
    required this.cancelledMessage,
    required this.resultReadTitle,
    required this.resultSceneTitle,
    required this.resultErrorTitle,
    required this.ocrUnclearMessage,
    required this.ocrOnDeviceBadge,
    required this.sceneCloudBadge,
    required this.sceneSafetyReminder,
    required this.followUpTitle,
    required this.followUpHint,
    required this.askButton,
    required this.askByVoice,
    required this.followUpEmptyNote,
    required this.noInternetError,
    required this.timeoutError,
    required this.serviceErrorPrefix,
    required this.imageUnavailableError,
    required this.settingsTitle,
    required this.languageSection,
    required this.voiceStatusAvailable,
    required this.voiceStatusMissing,
    required this.speechRateSection,
    required this.speedSlow,
    required this.speedNormal,
    required this.speedFast,
    required this.testSpeech,
    required this.testSpeechSample,
    required this.voiceSelectionSection,
    required this.defaultSystemVoice,
    required this.displaySection,
    required this.darkHighContrastLabel,
    required this.darkHighContrastDesc,
    required this.talkBackSection,
    required this.respectTalkBackLabel,
    required this.respectTalkBackDesc,
    required this.privacySection,
    required this.cloudConsentStatusOn,
    required this.cloudConsentStatusOff,
    required this.resetConsent,
    required this.historyOptInLabel,
    required this.historyOptInDesc,
    required this.clearHistory,
    required this.clearHistoryConfirmTitle,
    required this.clearHistoryConfirmBody,
    required this.historyClearedMessage,
    required this.permissionsSection,
    required this.cameraPermissionGranted,
    required this.cameraPermissionDenied,
    required this.micPermissionGranted,
    required this.micPermissionDenied,
    required this.historyTitle,
    required this.historyEmptyTitle,
    required this.historyEmptyBody,
    required this.historyOffNotice,
    required this.deleteEntry,
    required this.helpTitle,
    required this.readSafetyAloud,
    required this.safetyHeroTitle,
    required this.safetyCardAiTitle,
    required this.safetyCardAiBody,
    required this.safetyCardMobilityTitle,
    required this.safetyCardMobilityBody,
    required this.safetyCardCriticalTitle,
    required this.safetyCardCriticalBody,
    required this.safetyCardPrivacyTitle,
    required this.safetyCardPrivacyBody,
    required this.voiceCommandsTitle,
    required this.voiceCommandsList,
    required this.spokenSafetySummary,
    required this.shortSafetyTips,
    required this.micPermissionTitle,
    required this.micPermissionBody,
    required this.grantMicPermission,
    required this.voicePromptHint,
    required this.voiceUnclearMessage,
    required this.voiceUnavailableMessage,
    required this.languageChangedTo,
    required this.commandHeardPrefix,
    required this.liveWatchingBadge,
    required this.liveAnalyzingBadge,
    required this.liveOfflineOcrBadge,
    required this.livePausedBadge,
    required this.livePause,
    required this.liveResume,
    required this.liveAsk,
    required this.liveOpeningHint,
    required this.liveWaitingFrame,
    required this.expressiveAiVoiceLabel,
    required this.expressiveAiVoiceDesc,
    required this.expressiveVoiceChoiceLabel,
    required this.liveSurroundingsTab,
    required this.liveTextTab,
    required this.liveConsentBody,
    required this.cameraUnavailableError,
    required this.btnPauseAnnounce,
    required this.btnStartAnnounce,
    required this.btnAskAnnounce,
    required this.btnStopListeningAnnounce,
    required this.btnRepeatAnnounce,
    required this.btnNothingToRepeatAnnounce,
    required this.btnLightOnAnnounce,
    required this.btnLightOffAnnounce,
    required this.btnSettingsAnnounce,
    required this.btnBackAnnounce,
    required this.btnAllowCameraAnnounce,
    required this.btnOpenPhoneSettingsAnnounce,
    required this.btnAllowMicAnnounce,
    required this.btnCancelAnnounce,
    required this.btnYesInternetAnnounce,
    required this.btnNoInternetAnnounce,
    required this.btnSpeedSlowAnnounce,
    required this.btnSpeedNormalAnnounce,
    required this.btnSpeedFastAnnounce,
    required this.btnTestVoiceAnnounce,
    required this.btnNaturalVoiceOnAnnounce,
    required this.btnNaturalVoiceOffAnnounce,
    required this.btnDarkScreenOnAnnounce,
    required this.btnDarkScreenOffAnnounce,
    required this.btnSafetyReadAnnounce,
    required this.btnStopVoiceAnnounce,
    required this.btnAskBeforeInternetAnnounce,
    required this.btnSaveTextOnAnnounce,
    required this.btnSaveTextOffAnnounce,
    required this.btnClearTextAskAnnounce,
    required this.btnDeleteYesAnnounce,
    required this.homeStartCameraSubtitle,
    required this.homeReadTextSubtitle,
    required this.homeDescribeSceneSubtitle,
    required this.homeSettingsSubtitle,
    required this.nightVisionLabel,
    required this.nightVisionDesc,
    required this.nightVisionOnBadge,
    required this.autoNightVisionLabel,
    required this.autoNightVisionDesc,
    required this.cameraSectionTitle,
    required this.wakeWordLabel,
    required this.wakeWordDesc,
    required this.wakeReadyResponse,
    required this.wakeListeningBadge,
    required this.aiSectionTitle,
    required this.shortAnswersNote,
    required this.btnNightVisionOnAnnounce,
    required this.btnNightVisionOffAnnounce,
    required this.btnAutoNightVisionOnAnnounce,
    required this.btnAutoNightVisionOffAnnounce,
    required this.btnWakeWordOnAnnounce,
    required this.btnWakeWordOffAnnounce,
    required this.btnHomeStartCameraAnnounce,
    required this.btnHomeReadTextAnnounce,
    required this.btnHomeDescribeSceneAnnounce,
    required this.btnTryVoiceNow,
    required this.viewSavedText,
    required this.voiceCommandsSectionLabel,
    required this.btnVoiceCommandsAnnounce,
  });

  final String appName;
  final String appTagline;
  final String startCamera;
  final String startCameraDesc;
  final String readText;
  final String readTextDesc;
  final String describeScene;
  final String describeSceneDesc;
  final String settings;
  final String helpAndSafety;
  final String history;
  final String voiceCommand;
  final String voiceListening;
  final String stopListening;
  final String stopSpeech;
  final String stopShort;
  final String repeat;
  final String slower;
  final String newScan;
  final String back;
  final String cancel;
  final String capture;
  final String retry;
  final String close;
  final String confirm;
  final String speakingNow;
  final String readyStatus;
  final String talkBackActiveNote;
  final String offlineBadge;
  final String onlineBadge;

  final String cameraTitleRead;
  final String cameraTitleScene;
  final String cameraPermissionTitle;
  final String cameraPermissionBody;
  final String grantCameraPermission;
  final String openAppSettings;
  final String cameraGuideRead;
  final String cameraGuideScene;
  final String hintGood;
  final String hintLowLight;
  final String hintGlare;
  final String hintBlurry;
  final String torchOn;
  final String torchOff;
  final String lightShort;
  final String lightOnShort;
  final String switchToReadText;
  final String switchToDescribeScene;
  final String photosNotSavedBadge;
  final String tiltReminder;

  final String consentTitle;
  final String consentBody;
  final String consentRemember;
  final String consentAllow;
  final String consentDecline;

  final String processingReadTitle;
  final String processingReadBody;
  final String processingSceneTitle;
  final String processingSceneBody;
  final String processingFollowUpTitle;
  final String processingFollowUpBody;
  final String cancelledMessage;

  final String resultReadTitle;
  final String resultSceneTitle;
  final String resultErrorTitle;
  final String ocrUnclearMessage;
  final String ocrOnDeviceBadge;
  final String sceneCloudBadge;
  final String sceneSafetyReminder;
  final String followUpTitle;
  final String followUpHint;
  final String askButton;
  final String askByVoice;
  final String followUpEmptyNote;
  final String noInternetError;
  final String timeoutError;
  final String serviceErrorPrefix;
  final String imageUnavailableError;

  final String settingsTitle;
  final String languageSection;
  final String voiceStatusAvailable;
  final String voiceStatusMissing;
  final String speechRateSection;
  final String speedSlow;
  final String speedNormal;
  final String speedFast;
  final String testSpeech;
  final String testSpeechSample;
  final String voiceSelectionSection;
  final String defaultSystemVoice;
  final String displaySection;
  final String darkHighContrastLabel;
  final String darkHighContrastDesc;
  final String talkBackSection;
  final String respectTalkBackLabel;
  final String respectTalkBackDesc;
  final String privacySection;
  final String cloudConsentStatusOn;
  final String cloudConsentStatusOff;
  final String resetConsent;
  final String historyOptInLabel;
  final String historyOptInDesc;
  final String clearHistory;
  final String clearHistoryConfirmTitle;
  final String clearHistoryConfirmBody;
  final String historyClearedMessage;
  final String permissionsSection;
  final String cameraPermissionGranted;
  final String cameraPermissionDenied;
  final String micPermissionGranted;
  final String micPermissionDenied;

  final String historyTitle;
  final String historyEmptyTitle;
  final String historyEmptyBody;
  final String historyOffNotice;
  final String deleteEntry;

  final String helpTitle;
  final String readSafetyAloud;
  final String safetyHeroTitle;
  final String safetyCardAiTitle;
  final String safetyCardAiBody;
  final String safetyCardMobilityTitle;
  final String safetyCardMobilityBody;
  final String safetyCardCriticalTitle;
  final String safetyCardCriticalBody;
  final String safetyCardPrivacyTitle;
  final String safetyCardPrivacyBody;
  final String voiceCommandsTitle;
  final String voiceCommandsList;
  final String spokenSafetySummary;
  final String shortSafetyTips;

  final String micPermissionTitle;
  final String micPermissionBody;
  final String grantMicPermission;
  final String voicePromptHint;
  final String voiceUnclearMessage;
  final String voiceUnavailableMessage;
  final String Function(String lang) languageChangedTo;
  final String commandHeardPrefix;

  final String liveWatchingBadge;
  final String liveAnalyzingBadge;
  final String liveOfflineOcrBadge;
  final String livePausedBadge;
  final String livePause;
  final String liveResume;
  final String liveAsk;
  final String liveOpeningHint;
  final String liveWaitingFrame;
  final String expressiveAiVoiceLabel;
  final String expressiveAiVoiceDesc;
  final String expressiveVoiceChoiceLabel;
  final String liveSurroundingsTab;
  final String liveTextTab;
  final String liveConsentBody;
  final String cameraUnavailableError;

  final String btnPauseAnnounce;
  final String btnStartAnnounce;
  final String btnAskAnnounce;
  final String btnStopListeningAnnounce;
  final String btnRepeatAnnounce;
  final String btnNothingToRepeatAnnounce;
  final String btnLightOnAnnounce;
  final String btnLightOffAnnounce;
  final String btnSettingsAnnounce;
  final String btnBackAnnounce;
  final String btnAllowCameraAnnounce;
  final String btnOpenPhoneSettingsAnnounce;
  final String btnAllowMicAnnounce;
  final String btnCancelAnnounce;
  final String btnYesInternetAnnounce;
  final String btnNoInternetAnnounce;
  final String btnSpeedSlowAnnounce;
  final String btnSpeedNormalAnnounce;
  final String btnSpeedFastAnnounce;
  final String btnTestVoiceAnnounce;
  final String btnNaturalVoiceOnAnnounce;
  final String btnNaturalVoiceOffAnnounce;
  final String btnDarkScreenOnAnnounce;
  final String btnDarkScreenOffAnnounce;
  final String btnSafetyReadAnnounce;
  final String btnStopVoiceAnnounce;
  final String btnAskBeforeInternetAnnounce;
  final String btnSaveTextOnAnnounce;
  final String btnSaveTextOffAnnounce;
  final String btnClearTextAskAnnounce;
  final String btnDeleteYesAnnounce;

  final String homeStartCameraSubtitle;
  final String homeReadTextSubtitle;
  final String homeDescribeSceneSubtitle;
  final String homeSettingsSubtitle;
  final String nightVisionLabel;
  final String nightVisionDesc;
  final String nightVisionOnBadge;
  final String autoNightVisionLabel;
  final String autoNightVisionDesc;
  final String cameraSectionTitle;
  final String wakeWordLabel;
  final String wakeWordDesc;
  final String wakeReadyResponse;
  final String wakeListeningBadge;
  final String aiSectionTitle;
  final String shortAnswersNote;
  final String btnNightVisionOnAnnounce;
  final String btnNightVisionOffAnnounce;
  final String btnAutoNightVisionOnAnnounce;
  final String btnAutoNightVisionOffAnnounce;
  final String btnWakeWordOnAnnounce;
  final String btnWakeWordOffAnnounce;
  final String btnHomeStartCameraAnnounce;
  final String btnHomeReadTextAnnounce;
  final String btnHomeDescribeSceneAnnounce;
  final String btnTryVoiceNow;
  final String viewSavedText;
  final String voiceCommandsSectionLabel;
  final String btnVoiceCommandsAnnounce;

  static AppStrings of(AppLanguage language) => switch (language) {
    AppLanguage.english => english,
    AppLanguage.hindi => hindi,
    AppLanguage.marathi => marathi,
  };

  static final english = AppStrings(
    appName: 'LifeLens',
    appTagline: 'Tells you what is in front of you',
    startCamera: 'Start Camera',
    startCameraDesc: 'Opens camera and tells you what it sees',
    readText: 'Read Text',
    readTextDesc: 'Reads printed or written text aloud',
    describeScene: 'Describe Scene',
    describeSceneDesc: 'Gives a short look at what is in front of you',
    settings: 'Settings',
    helpAndSafety: 'Safety',
    history: 'Saved Text',
    voiceCommand: 'Speak',
    voiceListening: 'Listening. Speak now.',
    stopListening: 'Stop',
    stopSpeech: 'Stop voice',
    stopShort: 'Stop',
    repeat: 'Repeat',
    slower: 'Slower',
    newScan: 'Look again',
    back: 'Back',
    cancel: 'Cancel',
    capture: 'Take photo',
    retry: 'Try again',
    close: 'Close',
    confirm: 'Yes',
    speakingNow: 'Speaking',
    readyStatus: 'Ready',
    talkBackActiveNote: 'TalkBack is on',
    offlineBadge: 'No internet. Reading text only.',
    onlineBadge: 'Online',
    cameraTitleRead: 'Read Words',
    cameraTitleScene: 'Live Camera',
    cameraPermissionTitle: 'Camera needed',
    cameraPermissionBody:
        'Please allow camera so I can tell you what is in front of you. I never save photos on your phone.',
    grantCameraPermission: 'Allow Camera',
    openAppSettings: 'Open Phone Settings',
    cameraGuideRead: 'Hold the paper flat in front of the camera.',
    cameraGuideScene: 'Point your phone forward. I will tell you what I see.',
    hintGood: 'View looks clear',
    hintLowLight: 'It is dark. Turn on the light.',
    hintGlare: 'Too much shine. Tilt the phone a little.',
    hintBlurry: 'A little blurry. Hold your hand still.',
    torchOn: 'Light is on',
    torchOff: 'Light is off',
    lightShort: 'Light',
    lightOnShort: 'Light On',
    switchToReadText: 'Read Words',
    switchToDescribeScene: 'Look Around',
    photosNotSavedBadge: 'Photos are never saved',
    tiltReminder: 'Keep the page straight.',
    consentTitle: 'Can I use the internet to look?',
    consentBody:
        'To tell you what is around you, I send small camera pictures online. I do not save any photos. Is that okay?',
    consentRemember: "Remember my choice so I don't ask again",
    consentAllow: 'Yes, start',
    consentDecline: 'No, text only',
    processingReadTitle: 'Reading words...',
    processingReadBody: 'Checking the words in front of the camera.',
    processingSceneTitle: 'Looking...',
    processingSceneBody: 'Checking what is in front of you.',
    processingFollowUpTitle: 'Thinking...',
    processingFollowUpBody: 'Looking closely at the view to answer you.',
    cancelledMessage: 'Stopped. Going back to camera.',
    resultReadTitle: 'Words I Read',
    resultSceneTitle: 'What I See',
    resultErrorTitle: 'Could not see clearly',
    ocrUnclearMessage:
        'I cannot read this clearly. Please hold the phone steady and try again.',
    ocrOnDeviceBadge: 'Offline text',
    sceneCloudBadge: 'Online description',
    sceneSafetyReminder: 'Do not use this app alone to walk or cross a road.',
    followUpTitle: 'Ask a question',
    followUpHint: 'Ask about what is in front of you',
    askButton: 'Ask',
    askByVoice: 'Ask by voice',
    followUpEmptyNote: 'Answers come only from what the camera sees.',
    noInternetError:
        'No internet right now. I can still read printed words offline.',
    timeoutError: 'That took too long. I am trying again.',
    serviceErrorPrefix: 'Sorry, I could not look right now.',
    imageUnavailableError: 'Wait a moment for the camera view, then ask again.',
    settingsTitle: 'Settings',
    languageSection: 'Language',
    voiceStatusAvailable: 'Voice ready',
    voiceStatusMissing:
        'Voice missing on this phone. Please download it in phone settings.',
    speechRateSection: 'Voice Speed',
    speedSlow: 'Slow',
    speedNormal: 'Normal',
    speedFast: 'Fast',
    testSpeech: 'Test Voice',
    testSpeechSample:
        'Hello! I am ready to help you see what is in front of you.',
    voiceSelectionSection: 'Voice',
    defaultSystemVoice: 'Phone voice',
    displaySection: 'Screen',
    darkHighContrastLabel: 'Dark Screen',
    darkHighContrastDesc:
        'Dark background with bright yellow buttons, easy on the eyes.',
    talkBackSection: 'TalkBack',
    respectTalkBackLabel: 'Wait for TalkBack',
    respectTalkBackDesc: 'Do not talk over TalkBack.',
    privacySection: 'Privacy',
    cloudConsentStatusOn: 'Internet looking is allowed.',
    cloudConsentStatusOff: 'I will ask before using the internet.',
    resetConsent: 'Ask me again next time',
    historyOptInLabel: 'Save words as text',
    historyOptInDesc: 'Off by default. Saves only words, never photos.',
    clearHistory: 'Delete saved text',
    clearHistoryConfirmTitle: 'Delete all saved text?',
    clearHistoryConfirmBody: 'This will remove all saved text from your phone.',
    historyClearedMessage: 'All saved text is deleted.',
    permissionsSection: 'Phone Permissions',
    cameraPermissionGranted: 'Camera: Allowed',
    cameraPermissionDenied: 'Camera: Not allowed',
    micPermissionGranted: 'Mic: Allowed',
    micPermissionDenied: 'Mic: Not allowed',
    historyTitle: 'Saved Text',
    historyEmptyTitle: 'Nothing saved yet',
    historyEmptyBody:
        'When Save words is turned on, text you heard shows up here.',
    historyOffNotice: 'Saving text is off right now.',
    deleteEntry: 'Delete',
    helpTitle: 'Safety',
    readSafetyAloud: 'Read safety tips',
    safetyHeroTitle: 'Please stay safe',
    safetyCardAiTitle: 'I can make mistakes',
    safetyCardAiBody:
        'Sometimes I may see something wrong, especially when it is dark or blurry.',
    safetyCardMobilityTitle: 'Do not use for walking or roads',
    safetyCardMobilityBody:
        'Always use your white cane, guide dog, or help from a person. Do not use this app to cross a road.',
    safetyCardCriticalTitle: 'Double check important things',
    safetyCardCriticalBody:
        'Always check medicine, food allergies, and money papers with someone you trust.',
    safetyCardPrivacyTitle: 'Your photos stay private',
    safetyCardPrivacyBody: 'I never save your photos on the phone.',
    voiceCommandsTitle: 'Things you can say',
    voiceCommandsList:
        'Tap Ask and say any question, or say: Read this, Stop, Repeat, Light on, Light off, Hindi, Marathi, or English.',
    spokenSafetySummary:
        'Important safety tip. I can make mistakes, especially in dark light. Always use your white cane, guide dog, or help from a person. Never use this app alone to walk or cross a road. Always check medicine and money papers with someone you trust. I never save your photos.',
    shortSafetyTips:
        'I can make mistakes. Always use your cane, guide dog, or human help. Do not use this app alone to cross roads. Always check medicine and money with someone you trust.',
    micPermissionTitle: 'Mic needed',
    micPermissionBody:
        'Please allow the microphone so you can ask questions with your voice.',
    grantMicPermission: 'Allow Mic',
    voicePromptHint: 'Ask anything, or say Stop, Repeat, Light on, or Hindi',
    voiceUnclearMessage:
        'I did not hear that clearly. Please tap Ask and speak again.',
    voiceUnavailableMessage:
        'Voice listening is not working on this phone right now.',
    languageChangedTo: (lang) =>
        'Language changed to $lang. Now I will talk in $lang.',
    commandHeardPrefix: 'You said',
    liveWatchingBadge: 'Watching',
    liveAnalyzingBadge: 'Looking...',
    liveOfflineOcrBadge: 'Reading text offline',
    livePausedBadge: 'Paused',
    livePause: 'Pause',
    liveResume: 'Start',
    liveAsk: 'Ask',
    liveOpeningHint: 'Camera is on. Looking now.',
    liveWaitingFrame: 'Looking at what is in front of you...',
    expressiveAiVoiceLabel: 'Natural Voice',
    expressiveAiVoiceDesc: 'Sounds more like a real person when online.',
    expressiveVoiceChoiceLabel: 'Voice style',
    liveSurroundingsTab: 'Look Around',
    liveTextTab: 'Read Words',
    liveConsentBody:
        'To tell you what is in front of you as soon as the app opens, I need to send small camera pictures online. I never save any photos. Is that okay?',
    cameraUnavailableError: 'Camera is not working on this phone right now.',
    btnPauseAnnounce: 'Pause pressed. Stopping voice and camera description.',
    btnStartAnnounce: 'Start pressed. Looking at what is in front of you.',
    btnAskAnnounce: 'Ask pressed. Go ahead, speak now.',
    btnStopListeningAnnounce: 'Stop listening pressed.',
    btnRepeatAnnounce: 'Repeat pressed.',
    btnNothingToRepeatAnnounce: 'Repeat pressed. Nothing to repeat yet.',
    btnLightOnAnnounce: 'Light pressed. Light is now on.',
    btnLightOffAnnounce: 'Light pressed. Light is now off.',
    btnSettingsAnnounce: 'Settings pressed. Opening settings.',
    btnBackAnnounce: 'Back pressed. Going back to camera.',
    btnAllowCameraAnnounce: 'Allow camera pressed. Opening phone permission.',
    btnOpenPhoneSettingsAnnounce:
        'Phone settings pressed. Opening app settings.',
    btnAllowMicAnnounce: 'Allow microphone pressed. Opening phone permission.',
    btnCancelAnnounce: 'Cancel pressed.',
    btnYesInternetAnnounce: 'Yes pressed. Starting live camera now.',
    btnNoInternetAnnounce:
        'No pressed. I will read printed words offline only.',
    btnSpeedSlowAnnounce: 'Slow speed selected.',
    btnSpeedNormalAnnounce: 'Normal speed selected.',
    btnSpeedFastAnnounce: 'Fast speed selected.',
    btnTestVoiceAnnounce: 'Test voice pressed.',
    btnNaturalVoiceOnAnnounce: 'Natural voice turned on.',
    btnNaturalVoiceOffAnnounce: 'Natural voice turned off.',
    btnDarkScreenOnAnnounce: 'Dark screen turned on.',
    btnDarkScreenOffAnnounce: 'Light screen turned on.',
    btnSafetyReadAnnounce: 'Safety tips pressed. Reading now.',
    btnStopVoiceAnnounce: 'Stop voice pressed.',
    btnAskBeforeInternetAnnounce:
        'Ask again pressed. Next time I will ask before going online.',
    btnSaveTextOnAnnounce: 'Save text turned on.',
    btnSaveTextOffAnnounce: 'Save text turned off.',
    btnClearTextAskAnnounce:
        'Delete saved text pressed. Are you sure you want to delete all saved text?',
    btnDeleteYesAnnounce: 'Yes, deleting all saved text.',
    homeStartCameraSubtitle: 'Opens camera and tells you live',
    homeReadTextSubtitle: 'Reads printed or handwritten words',
    homeDescribeSceneSubtitle: 'Short look at what is around you',
    homeSettingsSubtitle: 'Language, voice, Night Vision & more',
    nightVisionLabel: 'Night Vision',
    nightVisionDesc:
        'Brightens dark camera view so you and the AI see clearly at night.',
    nightVisionOnBadge: 'Night Vision On',
    autoNightVisionLabel: 'Auto Night Vision',
    autoNightVisionDesc: 'Turns on by itself when the room is very dark.',
    cameraSectionTitle: 'Camera & Night Vision',
    wakeWordLabel: 'Voice Trigger',
    wakeWordDesc: 'Say "Hey LifeLens" to talk without pressing buttons.',
    wakeReadyResponse: 'Yes?',
    wakeListeningBadge: 'Say "Hey LifeLens"',
    aiSectionTitle: 'AI & Voice',
    shortAnswersNote:
        'AI gives short, clear answers only when something important appears.',
    btnNightVisionOnAnnounce: 'Night vision is now on.',
    btnNightVisionOffAnnounce: 'Night vision is now off.',
    btnAutoNightVisionOnAnnounce: 'Auto night vision turned on.',
    btnAutoNightVisionOffAnnounce: 'Auto night vision turned off.',
    btnWakeWordOnAnnounce: 'Voice trigger turned on. Say Hey LifeLens anytime.',
    btnWakeWordOffAnnounce: 'Voice trigger turned off.',
    btnHomeStartCameraAnnounce: 'Start Camera pressed. Opening live camera.',
    btnHomeReadTextAnnounce:
        'Read Text pressed. Point at printed or written words.',
    btnHomeDescribeSceneAnnounce:
        'Describe Scene pressed. Taking a short look around.',
    btnTryVoiceNow: 'Try Voice Command',
    viewSavedText: 'View saved text',
    voiceCommandsSectionLabel: 'Voice Commands',
    btnVoiceCommandsAnnounce:
        'Voice Commands pressed. Go ahead, speak a command.',
  );

  static final hindi = AppStrings(
    appName: 'LifeLens',
    appTagline: 'सामने क्या है, बोलकर बताएगा',
    startCamera: 'कैमरा चालू करें',
    startCameraDesc: 'कैमरा खोलकर सामने क्या है बताएगा',
    readText: 'लिखा हुआ पढ़ें',
    readTextDesc: 'फ़ोन पर ही लिखा हुआ पढ़ें',
    describeScene: 'आसपास देखें',
    describeSceneDesc: 'आपके सामने क्या है बताएगा',
    settings: 'सेटिंग',
    helpAndSafety: 'सुरक्षा',
    history: 'सेव किए गए शब्द',
    voiceCommand: 'बोलो',
    voiceListening: 'सुन रहा हूँ। अब बोलिए।',
    stopListening: 'बंद करें',
    stopSpeech: 'आवाज़ रोकें',
    stopShort: 'रोकें',
    repeat: 'फिर से बोलें',
    slower: 'धीरे बोलें',
    newScan: 'फिर देखें',
    back: 'वापस',
    cancel: 'रद्द करें',
    capture: 'फ़ोटो लें',
    retry: 'फिर कोशिश करें',
    close: 'बंद करें',
    confirm: 'हाँ',
    speakingNow: 'बोल रहा हूँ',
    readyStatus: 'तैयार',
    talkBackActiveNote: 'TalkBack चालू है',
    offlineBadge: 'इंटरनेट नहीं है। सिर्फ़ लिखा हुआ पढ़ रहा हूँ।',
    onlineBadge: 'ऑनलाइन',
    cameraTitleRead: 'लिखा हुआ पढ़ें',
    cameraTitleScene: 'लाइव कैमरा',
    cameraPermissionTitle: 'कैमरा चालू करना होगा',
    cameraPermissionBody:
        'सामने क्या है बताने के लिए कैमरा चालू होने दें। हम कोई फ़ोटो सेव नहीं करते।',
    grantCameraPermission: 'कैमरा चालू करने दें',
    openAppSettings: 'फ़ोन की सेटिंग खोलें',
    cameraGuideRead: 'कागज़ को कैमरे के सामने सीधा पकड़ें।',
    cameraGuideScene: 'फ़ोन आगे रखें। जो दिखेगा, मैं बोलकर बताऊँगा।',
    hintGood: 'साफ़ दिख रहा है',
    hintLowLight: 'अंधेरा है। लाइट चालू कर लें।',
    hintGlare: 'बहुत चमक है। फ़ोन थोड़ा घुमाएं।',
    hintBlurry: 'धुंधला दिख रहा है। हाथ थोड़ा स्थिर रखें।',
    torchOn: 'लाइट चालू है',
    torchOff: 'लाइट बंद है',
    lightShort: 'लाइट',
    lightOnShort: 'लाइट चालू',
    switchToReadText: 'लिखा हुआ पढ़ें',
    switchToDescribeScene: 'आसपास देखें',
    photosNotSavedBadge: 'फ़ोटो सेव नहीं होते',
    tiltReminder: 'पन्ना सीधा रखें।',
    consentTitle: 'क्या इंटरनेट से देखूँ?',
    consentBody:
        'आपके सामने क्या है बताने के लिए मैं छोटी फ़ोटो इंटरनेट पर भेजूँगा। कोई फ़ोटो सेव नहीं होती। क्या यह ठीक है?',
    consentRemember: 'यह बात याद रखें, बार-बार न पूछें',
    consentAllow: 'हाँ, शुरू करो',
    consentDecline: 'नहीं, सिर्फ़ शब्द पढ़ो',
    processingReadTitle: 'पढ़ रहा हूँ...',
    processingReadBody: 'जो लिखा है वह देख रहा हूँ।',
    processingSceneTitle: 'देख रहा हूँ...',
    processingSceneBody: 'सामने क्या है वह देख रहा हूँ।',
    processingFollowUpTitle: 'सोच रहा हूँ...',
    processingFollowUpBody: 'आपके सवाल का जवाब देख रहा हूँ।',
    cancelledMessage: 'रोक दिया। कैमरे पर वापस जा रहा हूँ।',
    resultReadTitle: 'पढ़े हुए शब्द',
    resultSceneTitle: 'सामने क्या है',
    resultErrorTitle: 'ठीक से नहीं दिखा',
    ocrUnclearMessage:
        'ठीक से दिख नहीं रहा है। फ़ोन सीधा और स्थिर रखकर फिर कोशिश करें।',
    ocrOnDeviceBadge: 'बिना इंटरनेट',
    sceneCloudBadge: 'इंटरनेट से',
    sceneSafetyReminder:
        'चलने या सड़क पार करने के लिए सिर्फ़ इस ऐप पर भरोसा न करें।',
    followUpTitle: 'सवाल पूछें',
    followUpHint: 'सामने जो है उसके बारे में पूछें',
    askButton: 'पूछें',
    askByVoice: 'बोलकर पूछें',
    followUpEmptyNote: 'जवाब सिर्फ़ कैमरे में जो दिख रहा है उससे मिलेगा।',
    noInternetError:
        'अभी इंटरनेट नहीं है। लिखा हुआ मैं बिना इंटरनेट भी पढ़ सकता हूँ।',
    timeoutError: 'थोड़ा समय लग गया। मैं फिर से देख रहा हूँ।',
    serviceErrorPrefix: 'माफ़ करना, अभी देख नहीं पाया।',
    imageUnavailableError: 'एक पल रुकें, फिर अपना सवाल पूछें।',
    settingsTitle: 'सेटिंग',
    languageSection: 'भाषा',
    voiceStatusAvailable: 'आवाज़ तैयार है',
    voiceStatusMissing:
        'इस फ़ोन में यह आवाज़ नहीं है। फ़ोन की सेटिंग से डाउनलोड करें।',
    speechRateSection: 'बोलने की रफ़्तार',
    speedSlow: 'धीरे',
    speedNormal: 'सामान्य',
    speedFast: 'तेज़',
    testSpeech: 'आवाज़ सुनें',
    testSpeechSample: 'नमस्ते! आपके सामने क्या है, मैं बताने के लिए तैयार हूँ।',
    voiceSelectionSection: 'आवाज़',
    defaultSystemVoice: 'फ़ोन की आवाज़',
    displaySection: 'स्क्रीन',
    darkHighContrastLabel: 'काली स्क्रीन',
    darkHighContrastDesc:
        'आँखों के लिए आरामदायक काली स्क्रीन और साफ़ पीले बटन।',
    talkBackSection: 'TalkBack',
    respectTalkBackLabel: 'TalkBack के बीच में न बोलो',
    respectTalkBackDesc: 'TalkBack बोलते समय मैं रुक जाऊँगा।',
    privacySection: 'सुरक्षा और जानकारी',
    cloudConsentStatusOn: 'इंटरनेट से देखने की इजाज़त है।',
    cloudConsentStatusOff: 'इंटरनेट इस्तेमाल से पहले मैं पूछूँगा।',
    resetConsent: 'अगली बार फिर पूछना',
    historyOptInLabel: 'पढ़े हुए शब्द सेव करें',
    historyOptInDesc: 'पहले से बंद है। सिर्फ़ शब्द सेव होंगे, फ़ोटो कभी नहीं।',
    clearHistory: 'सेव शब्द मिटाएं',
    clearHistoryConfirmTitle: 'सारे सेव शब्द मिटा दें?',
    clearHistoryConfirmBody: 'यह फ़ोन से सारे सेव शब्द हमेशा के लिए मिटा देगा।',
    historyClearedMessage: 'सारे सेव शब्द मिटा दिए गए।',
    permissionsSection: 'फ़ोन की इजाज़त',
    cameraPermissionGranted: 'कैमरा: चालू',
    cameraPermissionDenied: 'कैमरा: बंद',
    micPermissionGranted: 'माइक: चालू',
    micPermissionDenied: 'माइक: बंद',
    historyTitle: 'सेव शब्द',
    historyEmptyTitle: 'अभी कुछ सेव नहीं है',
    historyEmptyBody: 'शब्द सेव करना चालू करेंगे तो वे यहाँ दिखेंगे।',
    historyOffNotice: 'शब्द सेव करना अभी बंद है।',
    deleteEntry: 'मिटाएं',
    helpTitle: 'सुरक्षा',
    readSafetyAloud: 'सुरक्षा की बात सुनें',
    safetyHeroTitle: 'कृपया सुरक्षित रहें',
    safetyCardAiTitle: 'गलती हो सकती है',
    safetyCardAiBody: 'अंधेरे या धुंधलेपन में कभी-कभी मुझसे गलती हो सकती है।',
    safetyCardMobilityTitle: 'सड़क पार करने के लिए नहीं',
    safetyCardMobilityBody:
        'हमेशा अपनी छड़ी, गाइड डॉग या किसी आदमी की मदद लें। सड़क पार करने के लिए सिर्फ़ ऐप पर भरोसा न करें।',
    safetyCardCriticalTitle: 'ज़रूरी चीज़ें दोबारा जांचें',
    safetyCardCriticalBody:
        'दवा, खाने की एलर्जी और पैसों के कागज़ हमेशा किसी अपने या भरोसे के आदमी से दिखाएं।',
    safetyCardPrivacyTitle: 'आपकी फ़ोटो सेव नहीं होती',
    safetyCardPrivacyBody: 'मैं आपकी कोई भी फ़ोटो फ़ोन में सेव नहीं करता।',
    voiceCommandsTitle: 'आप क्या बोल सकते हैं',
    voiceCommandsList:
        'पूछो बटन दबाकर कोई भी सवाल पूछें, या बोलें: पढ़ो, रुको, फिर से बोलो, लाइट चालू, लाइट बंद, हिन्दी, मराठी, या अंग्रेज़ी।',
    spokenSafetySummary:
        'जरूरी सुरक्षा की बात। मुझसे कभी गलती हो सकती है। हमेशा अपनी छड़ी, गाइड डॉग या किसी आदमी की मदद लें। सड़क पार करने के लिए सिर्फ़ इस ऐप पर भरोसा न करें। दवा और पैसों की जानकारी हमेशा किसी अपने से जांच लें। आपकी कोई फ़ोटो सेव नहीं होती।',
    shortSafetyTips:
        'मुझसे कभी गलती हो सकती है। हमेशा अपनी छड़ी या किसी आदमी की मदद लें। सड़क पार करने के लिए ऐप पर भरोसा न करें। दवा और पैसे किसी अपने से जांच लें।',
    micPermissionTitle: 'माइक चालू करना होगा',
    micPermissionBody: 'बोलकर सवाल पूछने के लिए माइक की इजाज़त दें।',
    grantMicPermission: 'माइक चालू करने दें',
    voicePromptHint: 'कोई सवाल पूछें, या बोलें: रुको, फिर से बोलो, लाइट चालू',
    voiceUnclearMessage: 'ठीक से सुनाई नहीं दिया। पूछो दबाकर फिर से बोलें।',
    voiceUnavailableMessage:
        'इस फ़ोन में आवाज़ सुनने की सुविधा अभी काम नहीं कर रही।',
    languageChangedTo: (lang) =>
        'भाषा बदलकर $lang हो गई है। अब मैं $lang में बोलूँगा।',
    commandHeardPrefix: 'आपने कहा',
    liveWatchingBadge: 'देख रहा हूँ',
    liveAnalyzingBadge: 'देख रहा हूँ...',
    liveOfflineOcrBadge: 'बिना इंटरनेट पढ़ रहा हूँ',
    livePausedBadge: 'रुका हुआ',
    livePause: 'रोको',
    liveResume: 'शुरू',
    liveAsk: 'पूछो',
    liveOpeningHint: 'कैमरा चालू है। देख रहा हूँ।',
    liveWaitingFrame: 'आपके सामने क्या है, देख रहा हूँ...',
    expressiveAiVoiceLabel: 'अच्छी इंसानी आवाज़',
    expressiveAiVoiceDesc: 'इंटरनेट होने पर बिल्कुल इंसान जैसी साफ़ आवाज़।',
    expressiveVoiceChoiceLabel: 'आवाज़ चुनें',
    liveSurroundingsTab: 'आसपास देखें',
    liveTextTab: 'शब्द पढ़ें',
    liveConsentBody:
        'ऐप खुलते ही सामने क्या है बताने के लिए मुझे छोटी फ़ोटो इंटरनेट पर भेजनी होगी। कोई फ़ोटो सेव नहीं होती। क्या यह ठीक है?',
    cameraUnavailableError: 'इस फ़ोन का कैमरा अभी चालू नहीं हो पाया।',
    btnPauseAnnounce: 'रोको बटन दबाया। अब आवाज़ और कैमरा बताना बंद है।',
    btnStartAnnounce: 'शुरू बटन दबाया। अब सामने क्या है बता रहा हूँ।',
    btnAskAnnounce: 'पूछो बटन दबाया। अब बोलिए।',
    btnStopListeningAnnounce: 'सुनना बंद किया।',
    btnRepeatAnnounce: 'फिर से बोलो बटन दबाया।',
    btnNothingToRepeatAnnounce:
        'फिर से बोलो दबाया। अभी कुछ बोलने के लिए नहीं है।',
    btnLightOnAnnounce: 'लाइट बटन दबाया। लाइट चालू हो गई।',
    btnLightOffAnnounce: 'लाइट बटन दबाया। लाइट बंद हो गई।',
    btnSettingsAnnounce: 'सेटिंग बटन दबाया। सेटिंग खुल रही है।',
    btnBackAnnounce: 'वापस बटन दबाया। कैमरे पर जा रहे हैं।',
    btnAllowCameraAnnounce: 'कैमरा चालू करने दें बटन दबाया।',
    btnOpenPhoneSettingsAnnounce: 'फ़ोन की सेटिंग बटन दबाया।',
    btnAllowMicAnnounce: 'माइक चालू करने दें बटन दबाया।',
    btnCancelAnnounce: 'रद्द करें बटन दबाया।',
    btnYesInternetAnnounce: 'हाँ बटन दबाया। अब मैं सामने क्या है बता रहा हूँ।',
    btnNoInternetAnnounce:
        'नहीं बटन दबाया। अब मैं सिर्फ़ लिखा हुआ बिना इंटरनेट पढ़ूँगा।',
    btnSpeedSlowAnnounce: 'धीरे बोलने की रफ़्तार चुनी।',
    btnSpeedNormalAnnounce: 'सामान्य रफ़्तार चुनी।',
    btnSpeedFastAnnounce: 'तेज़ बोलने की रफ़्तार चुनी।',
    btnTestVoiceAnnounce: 'आवाज़ सुनें बटन दबाया।',
    btnNaturalVoiceOnAnnounce: 'अच्छी इंसानी आवाज़ चालू हो गई।',
    btnNaturalVoiceOffAnnounce: 'फ़ोन की सादा आवाज़ चालू हो गई।',
    btnDarkScreenOnAnnounce: 'काली स्क्रीन चालू हो गई।',
    btnDarkScreenOffAnnounce: 'सफ़ेद स्क्रीन चालू हो गई।',
    btnSafetyReadAnnounce: 'सुरक्षा की बात बटन दबाया। सुना रहा हूँ।',
    btnStopVoiceAnnounce: 'आवाज़ रोकें बटन दबाया।',
    btnAskBeforeInternetAnnounce:
        'अगली बार पूछना बटन दबाया। अब इंटरनेट से पहले पूछूँगा।',
    btnSaveTextOnAnnounce: 'शब्द सेव करना चालू हो गया।',
    btnSaveTextOffAnnounce: 'शब्द सेव करना बंद हो गया।',
    btnClearTextAskAnnounce: 'सेव शब्द मिटाएं दबाया। क्या सारे शब्द मिटा दें?',
    btnDeleteYesAnnounce: 'हाँ, सारे सेव शब्द मिटा दिए।',
    homeStartCameraSubtitle: 'कैमरा खोलकर लाइव बोलकर बताएगा',
    homeReadTextSubtitle: 'छपा या हाथ से लिखा पढ़ेगा',
    homeDescribeSceneSubtitle: 'आसपास क्या है, छोटा और साफ़ जवाब',
    homeSettingsSubtitle: 'भाषा, आवाज़, नाइट विजन और बाकी सेटिंग',
    nightVisionLabel: 'नाइट विजन',
    nightVisionDesc:
        'अंधेरे में कैमरा रोशन करता है ताकि आप और ऐप दोनों साफ़ देख सकें।',
    nightVisionOnBadge: 'नाइट विजन चालू',
    autoNightVisionLabel: 'अपने आप नाइट विजन',
    autoNightVisionDesc: 'अंधेरा होते ही खुद चालू हो जाता है।',
    cameraSectionTitle: 'कैमरा और नाइट विजन',
    wakeWordLabel: 'आवाज़ से जगाना',
    wakeWordDesc:
        'बटन दबाए बिना बात करने के लिए "सुनो" या "हे लाइफलेन्स" बोलें।',
    wakeReadyResponse: 'हाँ, बोलिए?',
    wakeListeningBadge: '"सुनो" या "हे लाइफलेन्स" बोलें',
    aiSectionTitle: 'AI और आवाज़',
    shortAnswersNote:
        'AI सिर्फ़ काम की बातें छोटे और साफ़ शब्दों में बोलता है।',
    btnNightVisionOnAnnounce: 'नाइट विजन चालू हो गया।',
    btnNightVisionOffAnnounce: 'नाइट विजन बंद हो गया।',
    btnAutoNightVisionOnAnnounce: 'अपने आप नाइट विजन चालू हो गया।',
    btnAutoNightVisionOffAnnounce: 'अपने आप नाइट विजन बंद हो गया।',
    btnWakeWordOnAnnounce:
        'आवाज़ से जगाना चालू हो गया। कभी भी सुनो या हे लाइफलेन्स बोलें।',
    btnWakeWordOffAnnounce: 'आवाज़ से जगाना बंद हो गया।',
    btnHomeStartCameraAnnounce: 'कैमरा चालू करें दबाया। लाइव कैमरा खुल रहा है।',
    btnHomeReadTextAnnounce:
        'लिखा हुआ पढ़ें दबाया। कागज़ या लिखावट की ओर रखें।',
    btnHomeDescribeSceneAnnounce: 'आसपास देखें दबाया। जल्दी से देख रहा हूँ।',
    btnTryVoiceNow: 'आवाज़ आज़माएं',
    viewSavedText: 'सेव शब्द देखें',
    voiceCommandsSectionLabel: 'वॉइस कमांड्स',
    btnVoiceCommandsAnnounce: 'वॉइस कमांड्स दबाया। अब बोलिए।',
  );

  static final marathi = AppStrings(
    appName: 'LifeLens',
    appTagline: 'समोर काय आहे, बोलून सांगेल',
    startCamera: 'कॅमेरा सुरू करा',
    startCameraDesc: 'कॅमेरा उघडून समोर काय आहे सांगेल',
    readText: 'लिहिलेले वाचा',
    readTextDesc: 'फोनवरच लिहिलेले वाचा',
    describeScene: 'आजूबाजूला बघा',
    describeSceneDesc: 'तुमच्या समोर काय आहे सांगेल',
    settings: 'सेटिंग',
    helpAndSafety: 'सुरक्षा',
    history: 'जतन केलेले शब्द',
    voiceCommand: 'बोला',
    voiceListening: 'ऐकतोय. आता बोला.',
    stopListening: 'थांबा',
    stopSpeech: 'आवाज थांबवा',
    stopShort: 'थांबवा',
    repeat: 'पुन्हा बोला',
    slower: 'हळू बोला',
    newScan: 'पुन्हा बघा',
    back: 'मागे',
    cancel: 'रद्द करा',
    capture: 'फोटो काढा',
    retry: 'पुन्हा प्रयत्न करा',
    close: 'बंद करा',
    confirm: 'होय',
    speakingNow: 'बोलतोय',
    readyStatus: 'तयार',
    talkBackActiveNote: 'TalkBack सुरू आहे',
    offlineBadge: 'इंटरनेट नाही. फक्त लिहिलेले वाचतोय.',
    onlineBadge: 'ऑनलाइन',
    cameraTitleRead: 'लिहिलेले वाचा',
    cameraTitleScene: 'लाइव्ह कॅमेरा',
    cameraPermissionTitle: 'कॅमेरा सुरू करू द्या',
    cameraPermissionBody:
        'समोर काय आहे सांगण्यासाठी कॅमेरा सुरू होऊ द्या. आम्ही कोणताही फोटो सेव्ह करत नाही.',
    grantCameraPermission: 'कॅमेरा सुरू करू द्या',
    openAppSettings: 'फोनची सेटिंग उघडा',
    cameraGuideRead: 'कागद कॅमेऱ्यासमोर सरळ धरा.',
    cameraGuideScene: 'फोन पुढे धरा. जे दिसेल ते मी बोलून सांगेन.',
    hintGood: 'नीट दिसतंय',
    hintLowLight: 'अंधार आहे. लाइट लावा.',
    hintGlare: 'खूप चमक येतेय. फोन थोडा फिरवा.',
    hintBlurry: 'धूसर दिसतंय. हात स्थिर धरा.',
    torchOn: 'लाइट सुरू आहे',
    torchOff: 'लाइट बंद आहे',
    lightShort: 'लाइट',
    lightOnShort: 'लाइट सुरू',
    switchToReadText: 'लिहिलेले वाचा',
    switchToDescribeScene: 'आजूबाजूला बघा',
    photosNotSavedBadge: 'फोटो सेव्ह होत नाहीत',
    tiltReminder: 'पान सरळ धरा.',
    consentTitle: 'इंटरनेटवरून बघू का?',
    consentBody:
        'तुमच्या समोर काय आहे सांगण्यासाठी मी छोटे फोटो इंटरनेटवर पाठवेन. कोणताही फोटो सेव्ह होत नाही. चालेल का?',
    consentRemember: 'हे लक्षात ठेवा, परत परत विचारू नका',
    consentAllow: 'हो, सुरू करा',
    consentDecline: 'नाही, फक्त शब्द वाचा',
    processingReadTitle: 'वाचतोय...',
    processingReadBody: 'समोर काय लिहिले आहे ते बघतोय.',
    processingSceneTitle: 'बघतोय...',
    processingSceneBody: 'समोर काय आहे ते बघतोय.',
    processingFollowUpTitle: 'विचार करतोय...',
    processingFollowUpBody: 'तुमच्या प्रश्नाचे उत्तर बघतोय.',
    cancelledMessage: 'थांबवले. कॅमेऱ्यावर परत जातोय.',
    resultReadTitle: 'वाचलेले शब्द',
    resultSceneTitle: 'समोर काय आहे',
    resultErrorTitle: 'नीट दिसले नाही',
    ocrUnclearMessage:
        'नीट दिसत नाहीये. फोन सरळ आणि स्थिर धरून पुन्हा प्रयत्न करा.',
    ocrOnDeviceBadge: 'इंटरनेटशिवाय',
    sceneCloudBadge: 'इंटरनेटवरून',
    sceneSafetyReminder:
        'चालण्यासाठी किंवा रस्ता ओलांडण्यासाठी फक्त या अॅपवर अवलंबून राहू नका.',
    followUpTitle: 'प्रश्न विचारा',
    followUpHint: 'समोर जे आहे त्याबद्दल विचारा',
    askButton: 'विचारा',
    askByVoice: 'बोलून विचारा',
    followUpEmptyNote: 'उत्तर फक्त कॅमेऱ्यात जे दिसतंय त्यावरून मिळेल.',
    noInternetError:
        'आत्ता इंटरनेट नाहीये. लिहिलेले मी इंटरनेटशिवायही वाचू शकतो.',
    timeoutError: 'थोडा वेळ लागला. मी पुन्हा बघतोय.',
    serviceErrorPrefix: 'माफ करा, आत्ता बघता आले नाही.',
    imageUnavailableError: 'एक मिनिट थांबा, मग पुन्हा प्रश्न विचारा.',
    settingsTitle: 'सेटिंग',
    languageSection: 'भाषा',
    voiceStatusAvailable: 'आवाज तयार आहे',
    voiceStatusMissing:
        'या फोनमध्ये हा आवाज नाही. फोनच्या सेटिंगमधून डाउनलोड करा.',
    speechRateSection: 'बोलण्याचा वेग',
    speedSlow: 'हळू',
    speedNormal: 'साधा',
    speedFast: 'जलद',
    testSpeech: 'आवाज ऐका',
    testSpeechSample: 'नमस्कार! तुमच्या समोर काय आहे ते सांगायला मी तयार आहे.',
    voiceSelectionSection: 'आवाज',
    defaultSystemVoice: 'फोनचा आवाज',
    displaySection: 'स्क्रीन',
    darkHighContrastLabel: 'काळी स्क्रीन',
    darkHighContrastDesc:
        'डोळ्यांना त्रास न होणारी काळी स्क्रीन आणि मोठी पिवळी बटणे.',
    talkBackSection: 'TalkBack',
    respectTalkBackLabel: 'TalkBack मध्ये बोलू नको',
    respectTalkBackDesc: 'TalkBack बोलत असताना मी थांबेन.',
    privacySection: 'सुरक्षा आणि माहिती',
    cloudConsentStatusOn: 'इंटरनेटवरून बघायला परवानगी आहे.',
    cloudConsentStatusOff: 'इंटरनेट वापरण्याआधी मी विचारेन.',
    resetConsent: 'पुढच्या वेळी परत विचार',
    historyOptInLabel: 'वाचलेले शब्द सेव्ह करा',
    historyOptInDesc:
        'सुरुवातीला बंद आहे. फक्त शब्द सेव्ह होतात, फोटो कधीच नाही.',
    clearHistory: 'सेव्ह शब्द काढा',
    clearHistoryConfirmTitle: 'सगळे सेव्ह शब्द काढायचे का?',
    clearHistoryConfirmBody: 'हे फोनमधून सगळे सेव्ह शब्द काढून टाकेल.',
    historyClearedMessage: 'सगळे सेव्ह शब्द काढले आहेत.',
    permissionsSection: 'फोनची परवानगी',
    cameraPermissionGranted: 'कॅमेरा: सुरू',
    cameraPermissionDenied: 'कॅमेरा: बंद',
    micPermissionGranted: 'माइक: सुरू',
    micPermissionDenied: 'माइक: बंद',
    historyTitle: 'सेव्ह शब्द',
    historyEmptyTitle: 'काही सेव्ह नाही',
    historyEmptyBody: 'शब्द सेव्ह करणे सुरू केल्यावर ते इथे दिसतील.',
    historyOffNotice: 'शब्द सेव्ह करणे आत्ता बंद आहे.',
    deleteEntry: 'काढा',
    helpTitle: 'सुरक्षा',
    readSafetyAloud: 'सुरक्षेची माहिती ऐका',
    safetyHeroTitle: 'कृपया काळजी घ्या',
    safetyCardAiTitle: 'माझ्याकडून चूक होऊ शकते',
    safetyCardAiBody:
        'अंधारात किंवा धूसर दिसल्यावर कधी कधी मी चुकीचे सांगू शकतो.',
    safetyCardMobilityTitle: 'रस्ता ओलांडण्यासाठी नाही',
    safetyCardMobilityBody:
        'नेहमी तुमची काठी, गाइड डॉग किंवा कोणाची तरी मदत घ्या. रस्ता ओलांडण्यासाठी फक्त या अॅपवर अवलंबून राहू नका.',
    safetyCardCriticalTitle: 'महत्त्वाच्या गोष्टी परत तपासा',
    safetyCardCriticalBody:
        'औषधे, खाण्याची अॅलर्जी आणि पैशांचे कागद नेहमी विश्वासू व्यक्तीला दाखवून तपासा.',
    safetyCardPrivacyTitle: 'तुमचे फोटो सेव्ह होत नाहीत',
    safetyCardPrivacyBody: 'मी तुमचा कोणताही फोटो फोनमध्ये सेव्ह करत नाही.',
    voiceCommandsTitle: 'तुम्ही काय बोलू शकता',
    voiceCommandsList:
        'विचारा दाबून कोणताही प्रश्न विचारा, किंवा बोला: वाचा, थांब, पुन्हा बोला, लाइट लाव, लाइट बंद, मराठी, हिंदी, किंवा इंग्रजी.',
    spokenSafetySummary:
        'महत्त्वाची सुरक्षा सूचना. माझ्याकडून कधी चूक होऊ शकते. नेहमी तुमची काठी, गाइड डॉग किंवा कोणाची तरी मदत घ्या. रस्ता ओलांडण्यासाठी फक्त या अॅपवर अवलंबून राहू नका. औषधे आणि पैशांचे कागद नेहमी विश्वासू व्यक्तीला दाखवा. तुमचा कोणताही फोटो सेव्ह होत नाही.',
    shortSafetyTips:
        'माझ्याकडून चूक होऊ शकते. नेहमी काठी किंवा कोणाची तरी मदत घ्या. रस्ता ओलांडण्यासाठी अॅपवर अवलंबून राहू नका. औषधे आणि पैसे विश्वासू व्यक्तीला दाखवा.',
    micPermissionTitle: 'माइक सुरू करू द्या',
    micPermissionBody: 'बोलून प्रश्न विचारण्यासाठी माइकला परवानगी द्या.',
    grantMicPermission: 'माइक सुरू करू द्या',
    voicePromptHint:
        'कोणताही प्रश्न विचारा, किंवा बोला: थांब, पुन्हा बोला, लाइट लाव',
    voiceUnclearMessage: 'नीट ऐकू आले नाही. विचारा दाबून पुन्हा बोला.',
    voiceUnavailableMessage: 'या फोनवर आवाज ऐकण्याची सुविधा आत्ता चालत नाहीये.',
    languageChangedTo: (lang) =>
        'भाषा बदलून $lang केली आहे. आता मी $lang मध्ये बोलेन.',
    commandHeardPrefix: 'तुम्ही म्हणालात',
    liveWatchingBadge: 'बघतोय',
    liveAnalyzingBadge: 'बघतोय...',
    liveOfflineOcrBadge: 'इंटरनेटशिवाय वाचतोय',
    livePausedBadge: 'थांबवले',
    livePause: 'थांबवा',
    liveResume: 'सुरू',
    liveAsk: 'विचारा',
    liveOpeningHint: 'कॅमेरा सुरू झाला. बघतोय.',
    liveWaitingFrame: 'तुमच्या समोर काय आहे, बघतोय...',
    expressiveAiVoiceLabel: 'नैसर्गिक आवाज',
    expressiveAiVoiceDesc:
        'इंटरनेट असल्यावर अगदी माणसासारखा साधा आणि स्पष्ट आवाज.',
    expressiveVoiceChoiceLabel: 'आवाज निवडा',
    liveSurroundingsTab: 'आजूबाजूला बघा',
    liveTextTab: 'शब्द वाचा',
    liveConsentBody:
        'अॅप उघडताच समोर काय आहे सांगण्यासाठी मला छोटे फोटो इंटरनेटवर पाठवावे लागतील. कोणताही फोटो सेव्ह होत नाही. चालेल का?',
    cameraUnavailableError: 'या फोनचा कॅमेरा आत्ता सुरू होत नाहीये.',
    btnPauseAnnounce: 'थांबवा बटण दाबले. आवाज आणि कॅमेरा सांगणे थांबवले आहे.',
    btnStartAnnounce: 'सुरू बटण दाबले. आता समोर काय आहे सांगतोय.',
    btnAskAnnounce: 'विचारा बटण दाबले. आता बोला.',
    btnStopListeningAnnounce: 'ऐकणे थांबवले.',
    btnRepeatAnnounce: 'पुन्हा बोला बटण दाबले.',
    btnNothingToRepeatAnnounce: 'पुन्हा बोला दाबले. आत्ता सांगायला काही नाही.',
    btnLightOnAnnounce: 'लाइट बटण दाबले. लाइट सुरू झाली.',
    btnLightOffAnnounce: 'लाइट बटण दाबले. लाइट बंद झाली.',
    btnSettingsAnnounce: 'सेटिंग बटण दाबले. सेटिंग उघडत आहे.',
    btnBackAnnounce: 'मागे बटण दाबले. कॅमेऱ्यावर परत जात आहे.',
    btnAllowCameraAnnounce: 'कॅमेरा सुरू करू द्या बटण दाबले.',
    btnOpenPhoneSettingsAnnounce: 'फोनची सेटिंग बटण दाबले.',
    btnAllowMicAnnounce: 'माइक सुरू करू द्या बटण दाबले.',
    btnCancelAnnounce: 'रद्द करा बटण दाबले.',
    btnYesInternetAnnounce: 'हो बटण दाबले. आता समोर काय आहे सांगतोय.',
    btnNoInternetAnnounce: 'नाही बटण दाबले. आता फक्त लिहिलेले शब्द वाचतोय.',
    btnSpeedSlowAnnounce: 'हळू वेग निवडला.',
    btnSpeedNormalAnnounce: 'साधा वेग निवडला.',
    btnSpeedFastAnnounce: 'जलद वेग निवडला.',
    btnTestVoiceAnnounce: 'आवाज ऐका बटण दाबले.',
    btnNaturalVoiceOnAnnounce: 'नैसर्गिक आवाज सुरू केला.',
    btnNaturalVoiceOffAnnounce: 'फोनचा साधा आवाज सुरू केला.',
    btnDarkScreenOnAnnounce: 'काळी स्क्रीन सुरू केली.',
    btnDarkScreenOffAnnounce: 'पांढरी स्क्रीन सुरू केली.',
    btnSafetyReadAnnounce: 'सुरक्षेची माहिती बटण दाबले. सांगतोय.',
    btnStopVoiceAnnounce: 'आवाज थांबवा बटण दाबले.',
    btnAskBeforeInternetAnnounce:
        'परत विचार बटण दाबले. पुढच्या वेळी इंटरनेटआधी विचारेन.',
    btnSaveTextOnAnnounce: 'शब्द सेव्ह करणे सुरू केले.',
    btnSaveTextOffAnnounce: 'शब्द सेव्ह करणे बंद केले.',
    btnClearTextAskAnnounce:
        'सेव्ह शब्द काढा दाबले. सगळे सेव्ह शब्द काढायचे का?',
    btnDeleteYesAnnounce: 'हो, सगळे सेव्ह शब्द काढले.',
    homeStartCameraSubtitle: 'कॅमेरा उघडून लाइव्ह बोलून सांगेल',
    homeReadTextSubtitle: 'छापील किंवा हाताने लिहिलेले वाचेल',
    homeDescribeSceneSubtitle: 'आजूबाजूला काय आहे, छोटे आणि स्पष्ट',
    homeSettingsSubtitle: 'भाषा, आवाज, नाइट व्हिजन आणि इतर सेटिंग',
    nightVisionLabel: 'नाइट व्हिजन',
    nightVisionDesc:
        'अंधारात कॅमेरा उजळ करतो जेणेकरून तुम्हाला आणि अॅपला नीट दिसेल.',
    nightVisionOnBadge: 'नाइट व्हिजन सुरू',
    autoNightVisionLabel: 'आपोआप नाइट व्हिजन',
    autoNightVisionDesc: 'खूप अंधार झाल्यावर आपोआप सुरू होतो.',
    cameraSectionTitle: 'कॅमेरा आणि नाइट व्हिजन',
    wakeWordLabel: 'आवाजाने सुरू करा',
    wakeWordDesc: 'बटण न दाबता बोलण्यासाठी "ऐक" किंवा "हे लाईफलेन्स" म्हणा.',
    wakeReadyResponse: 'बोला?',
    wakeListeningBadge: '"ऐक" किंवा "हे लाईफलेन्स" म्हणा',
    aiSectionTitle: 'AI आणि आवाज',
    shortAnswersNote:
        'AI फक्त महत्त्वाच्या गोष्टी छोट्या आणि स्पष्ट शब्दांत सांगतो.',
    btnNightVisionOnAnnounce: 'नाइट व्हिजन सुरू झाला.',
    btnNightVisionOffAnnounce: 'नाइट व्हिजन बंद झाला.',
    btnAutoNightVisionOnAnnounce: 'आपोआप नाइट व्हिजन सुरू झाला.',
    btnAutoNightVisionOffAnnounce: 'आपोआप नाइट व्हिजन बंद झाला.',
    btnWakeWordOnAnnounce:
        'आवाजाने सुरू करणे चालू झाले. कधीही ऐक किंवा हे लाईफलेन्स म्हणा.',
    btnWakeWordOffAnnounce: 'आवाजाने सुरू करणे बंद झाले.',
    btnHomeStartCameraAnnounce: 'कॅमेरा सुरू करा दाबले. लाइव्ह कॅमेरा उघडतोय.',
    btnHomeReadTextAnnounce:
        'लिहिलेले वाचा दाबले. कागदाकडे किंवा अक्षरांकडे धरा.',
    btnHomeDescribeSceneAnnounce: 'आजूबाजूला बघा दाबले. लगेच पाहतोय.',
    btnTryVoiceNow: 'आवाज तपासा',
    viewSavedText: 'सेव्ह शब्द बघा',
    voiceCommandsSectionLabel: 'व्हॉइस कमांड्स',
    btnVoiceCommandsAnnounce: 'व्हॉइस कमांड्स दाबले. आता बोला.',
  );
}
