import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../generated/protocol.dart';

/// Authenticated endpoint for managing a user's scan history.
///
/// User identity is always derived from `session.authenticated!.authUserId`
/// and never accepted from the client.
class HistoryEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Returns up to [limit] most recent history entries for the signed-in user.
  Future<List<ScanHistoryEntry>> listHistory(
    Session session, {
    int limit = 100,
  }) async {
    final authUserId = session.authenticated!.authUserId;
    final safeLimit = limit.clamp(1, 200);
    return ScanHistoryEntry.db.find(
      session,
      where: (t) => t.userId.equals(authUserId),
      orderBy: (t) => t.createdAt.desc(),
      limit: safeLimit,
    );
  }

  /// Saves a new scan history entry owned by the signed-in user.
  Future<ScanHistoryEntry> saveEntry(
    Session session,
    String mode,
    String text,
    String languageCode,
  ) async {
    final authUserId = session.authenticated!.authUserId;
    final trimmedText = text.trim();
    if (trimmedText.isEmpty) {
      throw ArgumentError('History text cannot be empty.');
    }
    final normalizedMode = mode == 'READ_TEXT' ? 'READ_TEXT' : 'DESCRIBE_SCENE';
    final normalizedLang = const {'en', 'hi', 'mr'}.contains(languageCode)
        ? languageCode
        : 'en';

    final entry = ScanHistoryEntry(
      userId: authUserId,
      mode: normalizedMode,
      text: trimmedText,
      languageCode: normalizedLang,
      createdAt: DateTime.now(),
    );
    return ScanHistoryEntry.db.insertRow(session, entry);
  }

  /// Deletes a history entry by [id] only if it belongs to the signed-in user.
  Future<bool> deleteEntry(Session session, int id) async {
    final authUserId = session.authenticated!.authUserId;
    final deleted = await ScanHistoryEntry.db.deleteWhere(
      session,
      where: (t) => t.id.equals(id) & t.userId.equals(authUserId),
    );
    return deleted.isNotEmpty;
  }

  /// Clears all history entries owned by the signed-in user.
  Future<void> clearHistory(Session session) async {
    final authUserId = session.authenticated!.authUserId;
    await ScanHistoryEntry.db.deleteWhere(
      session,
      where: (t) => t.userId.equals(authUserId),
    );
  }
}
