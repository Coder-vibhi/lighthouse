import 'package:flutter/foundation.dart';
import 'package:speech_to_text/speech_to_text.dart';

import '../models/app_language.dart';

class VoiceCommandService extends ChangeNotifier {
  final SpeechToText _speech = SpeechToText();

  bool _initialized = false;
  bool _available = false;
  bool get isAvailable => _available;

  bool _isListening = false;
  bool get isListening => _isListening;

  String _lastTranscript = '';
  String get lastTranscript => _lastTranscript;

  Future<bool> ensureInitialized() async {
    if (_initialized) return _available;
    _initialized = true;
    try {
      _available = await _speech.initialize(
        onStatus: (status) {
          if (status == 'done' || status == 'notListening') {
            if (_isListening) {
              _isListening = false;
              notifyListeners();
            }
          }
        },
        onError: (error) {
          debugPrint('SpeechToText error: ${error.errorMsg}');
          _isListening = false;
          notifyListeners();
        },
      );
    } catch (e) {
      debugPrint('SpeechToText init failed: $e');
      _available = false;
    }
    return _available;
  }

  Future<bool> startListening({
    required AppLanguage language,
    required void Function(String finalTranscript) onFinalResult,
    VoidCallback? onUnavailable,
  }) async {
    final ready = await ensureInitialized();
    if (!ready) {
      onUnavailable?.call();
      return false;
    }

    _lastTranscript = '';
    _isListening = true;
    notifyListeners();

    try {
      await _speech.listen(
        localeId: language.bcp47,
        listenOptions: SpeechListenOptions(
          listenMode: ListenMode.confirmation,
          cancelOnError: true,
        ),
        onResult: (result) {
          _lastTranscript = result.recognizedWords;
          notifyListeners();
          if (result.finalResult) {
            _isListening = false;
            notifyListeners();
            onFinalResult(result.recognizedWords);
          }
        },
      );
      return true;
    } catch (e) {
      debugPrint('SpeechToText listen failed: $e');
      _isListening = false;
      notifyListeners();
      onUnavailable?.call();
      return false;
    }
  }

  Future<void> stopListening() async {
    if (!_isListening) return;
    try {
      await _speech.stop();
    } catch (_) {}
    _isListening = false;
    notifyListeners();
  }
}
