import 'package:flutter_test/flutter_test.dart';
import 'package:lifelens/models/app_language.dart';
import 'package:lifelens/models/lifelens_models.dart';
import 'package:lifelens/services/natural_text_processor.dart';
import 'package:lifelens/services/voice_command_parser.dart';

void main() {
  group('NaturalTextProcessor', () {
    test('normalizes symbols and abbreviations per language', () {
      final en = NaturalTextProcessor.normalizeForSpeech(
        '**Dr. Smith** paid ₹50 & 10%',
        AppLanguage.english,
      );
      expect(en, 'Doctor Smith paid rupees 50 and 10 percent');

      final hi = NaturalTextProcessor.normalizeForSpeech(
        'दवा & 50%',
        AppLanguage.hindi,
      );
      expect(hi, 'दवा और 50 प्रतिशत');
    });

    test('segments English and Devanagari sentences with pauses', () {
      final enSegments = NaturalTextProcessor.segment(
        'Careful, stairs ahead! Turn left.',
        AppLanguage.english,
      );
      expect(enSegments.length, greaterThanOrEqualTo(2));
      expect(enSegments.first.rateMultiplier, lessThan(1.0));

      final hiSegments = NaturalTextProcessor.segment(
        'सामने कुर्सी है। कृपया ध्यान दें।',
        AppLanguage.hindi,
      );
      expect(hiSegments, hasLength(2));
      expect(hiSegments.first.pauseAfterMs, 260);
    });
  });

  group('VoiceCommandParser', () {
    test('parses English, Hindi, and Marathi commands', () {
      expect(
        VoiceCommandParser.parse('Read this please').command,
        VoiceCommand.readText,
      );
      expect(
        VoiceCommandParser.parse('आसपास देखो').command,
        VoiceCommand.describeThis,
      );
      expect(
        VoiceCommandParser.parse('थांबा').command,
        VoiceCommand.stop,
      );
      expect(
        VoiceCommandParser.parse('Light on').command,
        VoiceCommand.lightOn,
      );
      expect(
        VoiceCommandParser.parse('Night vision on').command,
        VoiceCommand.nightVisionOn,
      );
      final hindiSwitch = VoiceCommandParser.parse('Switch to हिन्दी');
      expect(hindiSwitch.command, VoiceCommand.changeLanguage);
      expect(hindiSwitch.requestedLanguage, AppLanguage.hindi);
    });
  });

  group('AppPreferencesState', () {
    test('clamps speechRate and converts to/from server model', () {
      const prefs = AppPreferencesState();
      final updated = prefs.copyWith(
        language: AppLanguage.marathi,
        speechRate: 9.0,
        nightVisionEnabled: true,
      );
      expect(updated.speechRate, 1.5);

      final serverModel = updated.toServer();
      expect(serverModel.languageCode, 'mr');
      expect(serverModel.nightVisionEnabled, isTrue);

      final roundTrip = AppPreferencesState.fromServer(serverModel);
      expect(roundTrip.language, AppLanguage.marathi);
      expect(roundTrip.speechRate, 1.5);
    });
  });
}
