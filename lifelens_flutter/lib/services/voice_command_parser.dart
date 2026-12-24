import '../models/app_language.dart';

class VoiceParseResult {
  const VoiceParseResult({
    required this.command,
    this.requestedLanguage,
  });

  final VoiceCommand command;
  final AppLanguage? requestedLanguage;
}

/// Parses spoken voice commands across English, Hindi, and Marathi.
class VoiceCommandParser {
  VoiceCommandParser._();

  static VoiceParseResult parse(String rawTranscript) {
    final lower = rawTranscript.trim().toLowerCase();
    if (lower.isEmpty) {
      return const VoiceParseResult(command: VoiceCommand.unknown);
    }

    // Language switch detection
    if (_containsAny(lower, ['hindi', 'हिन्दी', 'हिंदी'])) {
      return const VoiceParseResult(
        command: VoiceCommand.changeLanguage,
        requestedLanguage: AppLanguage.hindi,
      );
    }
    if (_containsAny(lower, ['marathi', 'मराठी'])) {
      return const VoiceParseResult(
        command: VoiceCommand.changeLanguage,
        requestedLanguage: AppLanguage.marathi,
      );
    }
    if (_containsAny(lower, ['english', 'अंग्रेज़ी', 'अंग्रेजी', 'इंग्रजी'])) {
      return const VoiceParseResult(
        command: VoiceCommand.changeLanguage,
        requestedLanguage: AppLanguage.english,
      );
    }
    if (_containsAny(lower, [
      'change language',
      'switch language',
      'भाषा बदलो',
      'भाषा बदला',
    ])) {
      return const VoiceParseResult(command: VoiceCommand.changeLanguage);
    }

    if (_containsAny(lower, [
      'stop',
      'quiet',
      'silence',
      'रुको',
      'रोको',
      'बंद करो',
      'थांब',
      'थांबा',
    ])) {
      return const VoiceParseResult(command: VoiceCommand.stop);
    }

    if (_containsAny(lower, [
      'repeat',
      'again',
      'फिर से',
      'दोहराओ',
      'पुन्हा',
    ])) {
      return const VoiceParseResult(command: VoiceCommand.repeat);
    }

    if (_containsAny(lower, [
      'night vision on',
      'enable night vision',
      'नाइट विजन चालू',
      'नाइट व्हिजन सुरू',
    ])) {
      return const VoiceParseResult(command: VoiceCommand.nightVisionOn);
    }

    if (_containsAny(lower, [
      'night vision off',
      'disable night vision',
      'नाइट विजन बंद',
      'नाइट व्हिजन बंद',
    ])) {
      return const VoiceParseResult(command: VoiceCommand.nightVisionOff);
    }

    if (_containsAny(lower, ['night vision', 'नाइट विजन', 'नाइट व्हिजन'])) {
      return const VoiceParseResult(command: VoiceCommand.nightVisionToggle);
    }

    if (_containsAny(lower, [
      'light on',
      'torch on',
      'flash on',
      'लाइट चालू',
      'लाइट लाव',
    ])) {
      return const VoiceParseResult(command: VoiceCommand.lightOn);
    }

    if (_containsAny(lower, [
      'light off',
      'torch off',
      'flash off',
      'लाइट बंद',
    ])) {
      return const VoiceParseResult(command: VoiceCommand.lightOff);
    }

    if (_containsAny(lower, [
      'read text',
      'read this',
      'read words',
      'पढ़ो',
      'लिखा हुआ पढ़ो',
      'वाचा',
      'लिहिलेले वाचा',
    ])) {
      return const VoiceParseResult(command: VoiceCommand.readText);
    }

    if (_containsAny(lower, [
      'describe',
      'what is in front',
      'look around',
      'देखो',
      'आसपास देखो',
      'बघा',
      'आजूबाजूला बघा',
    ])) {
      return const VoiceParseResult(command: VoiceCommand.describeThis);
    }

    if (_containsAny(lower, [
      'start camera',
      'open camera',
      'camera',
      'कैमरा',
      'कॅमेरा',
    ])) {
      return const VoiceParseResult(command: VoiceCommand.startCamera);
    }

    if (_containsAny(lower, ['settings', 'सेटिंग'])) {
      return const VoiceParseResult(command: VoiceCommand.openSettings);
    }

    if (_containsAny(lower, ['help', 'safety', 'मदद', 'सुरक्षा'])) {
      return const VoiceParseResult(command: VoiceCommand.openHelp);
    }

    if (_containsAny(lower, ['home', 'go back', 'घर', 'मुख्य'])) {
      return const VoiceParseResult(command: VoiceCommand.goHome);
    }

    return const VoiceParseResult(command: VoiceCommand.unknown);
  }

  static bool _containsAny(String source, List<String> needles) {
    return needles.any(source.contains);
  }
}
