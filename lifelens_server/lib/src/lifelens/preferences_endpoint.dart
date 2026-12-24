import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../generated/protocol.dart';

/// Authenticated endpoint for reading and updating the signed-in user's preferences.
///
/// User identity is always derived from `session.authenticated!.authUserId`
/// and never accepted from the client.
class PreferencesEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Returns the signed-in user's preferences, creating defaults if none exist yet.
  Future<UserPreference> getPreferences(Session session) async {
    final authUserId = session.authenticated!.authUserId;
    final existing = await UserPreference.db.findFirstRow(
      session,
      where: (t) => t.userId.equals(authUserId),
    );
    if (existing != null) {
      return existing;
    }

    final defaults = UserPreference(
      userId: authUserId,
      updatedAt: DateTime.now(),
    );
    return UserPreference.db.insertRow(session, defaults);
  }

  /// Updates the signed-in user's preferences.
  Future<UserPreference> updatePreferences(
    Session session,
    UserPreference prefs,
  ) async {
    final authUserId = session.authenticated!.authUserId;
    final existing = await UserPreference.db.findFirstRow(
      session,
      where: (t) => t.userId.equals(authUserId),
    );

    final validLang = const {'en', 'hi', 'mr'}.contains(prefs.languageCode)
        ? prefs.languageCode
        : 'en';
    final clampedRate = prefs.speechRate.clamp(0.55, 1.5);
    final validGeminiVoice =
        const {
          'Aoede',
          'Kore',
          'Puck',
          'Charon',
        }.contains(prefs.geminiVoiceName)
        ? prefs.geminiVoiceName
        : 'Aoede';

    final sanitized = UserPreference(
      id: existing?.id,
      userId: authUserId,
      languageCode: validLang,
      speechRate: clampedRate,
      selectedVoiceName: prefs.selectedVoiceName,
      cloudConsentGranted: prefs.cloudConsentGranted,
      historyEnabled: prefs.historyEnabled,
      respectTalkBack: prefs.respectTalkBack,
      useExpressiveAiVoice: prefs.useExpressiveAiVoice,
      geminiVoiceName: validGeminiVoice,
      nightVisionEnabled: prefs.nightVisionEnabled,
      autoNightVision: prefs.autoNightVision,
      wakeWordEnabled: prefs.wakeWordEnabled,
      updatedAt: DateTime.now(),
    );

    if (existing == null) {
      return UserPreference.db.insertRow(session, sanitized);
    }
    return UserPreference.db.updateRow(session, sanitized);
  }
}
