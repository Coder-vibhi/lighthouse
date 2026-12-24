import 'package:lifelens_server/src/generated/protocol.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given LifeLens History and Preferences endpoints', (
    sessionBuilder,
    endpoints,
  ) {
    const userAId = '550e8400-e29b-41d4-a716-446655440001';
    const userBId = '550e8400-e29b-41d4-a716-446655440002';

    final userASession = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(userAId, {}),
    );
    final userBSession = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(userBId, {}),
    );
    final unauthedSession = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.unauthenticated(),
    );

    group('when unauthenticated', () {
      test('then history endpoints reject access', () async {
        await expectLater(
          endpoints.history.listHistory(unauthedSession, limit: 100),
          throwsA(isA<ServerpodUnauthenticatedException>()),
        );
        await expectLater(
          endpoints.history.saveEntry(
            unauthedSession,
            'READ_TEXT',
            'Sample',
            'en',
          ),
          throwsA(isA<ServerpodUnauthenticatedException>()),
        );
      });

      test('then preferences endpoints reject access', () async {
        await expectLater(
          endpoints.preferences.getPreferences(unauthedSession),
          throwsA(isA<ServerpodUnauthenticatedException>()),
        );
        await expectLater(
          endpoints.preferences.updatePreferences(
            unauthedSession,
            UserPreference(),
          ),
          throwsA(isA<ServerpodUnauthenticatedException>()),
        );
      });
    });

    group('when authenticated as User A and User B', () {
      test('then history entries are isolated per user', () async {
        final savedA = await endpoints.history.saveEntry(
          userASession,
          'READ_TEXT',
          'Medicine label 500mg',
          'en',
        );
        expect(savedA.id, isNotNull);
        expect(savedA.text, 'Medicine label 500mg');

        final listA = await endpoints.history.listHistory(
          userASession,
          limit: 100,
        );
        expect(listA, hasLength(1));
        expect(listA.first.text, 'Medicine label 500mg');

        final listB = await endpoints.history.listHistory(
          userBSession,
          limit: 100,
        );
        expect(listB, isEmpty);

        // User B cannot delete User A's entry
        final deletedByB = await endpoints.history.deleteEntry(
          userBSession,
          savedA.id!,
        );
        expect(deletedByB, isFalse);

        // User A can delete their own entry
        final deletedByA = await endpoints.history.deleteEntry(
          userASession,
          savedA.id!,
        );
        expect(deletedByA, isTrue);
        expect(
          await endpoints.history.listHistory(userASession, limit: 100),
          isEmpty,
        );
      });

      test('then preferences are isolated and sanitized per user', () async {
        final prefsA = await endpoints.preferences.getPreferences(userASession);
        expect(prefsA.languageCode, 'en');
        expect(prefsA.speechRate, closeTo(0.95, 0.001));

        final updatedA = await endpoints.preferences.updatePreferences(
          userASession,
          prefsA.copyWith(
            languageCode: 'hi',
            speechRate: 5.0, // Should be clamped to 1.5
            nightVisionEnabled: true,
          ),
        );
        expect(updatedA.languageCode, 'hi');
        expect(updatedA.speechRate, closeTo(1.5, 0.001));
        expect(updatedA.nightVisionEnabled, isTrue);

        // User B still has defaults
        final prefsB = await endpoints.preferences.getPreferences(userBSession);
        expect(prefsB.languageCode, 'en');
        expect(prefsB.nightVisionEnabled, isFalse);
      });
    });

    group('when calling Vision and TTS endpoints', () {
      test('then empty question or empty text is handled safely', () async {
        final followUp = await endpoints.vision.askFollowUp(
          unauthedSession,
          'dGVzdA==',
          'image/jpeg',
          'en',
          '   ',
        );
        expect(followUp.isError, isTrue);
        expect(followUp.errorCode, 'empty_question');

        final tts = await endpoints.tts.synthesizeSpeech(
          unauthedSession,
          '   ',
          'en',
          'Aoede',
        );
        expect(tts.available, isFalse);
      });
    });
  });
}
