import 'dart:async';
import 'dart:convert';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_tts/flutter_tts.dart';

import '../client.dart';
import '../models/app_language.dart';
import 'natural_text_processor.dart';

class SpeechService extends ChangeNotifier {
  final FlutterTts _tts = FlutterTts();
  final AudioPlayer _audioPlayer = AudioPlayer();

  bool _isSpeaking = false;
  bool get isSpeaking => _isSpeaking;

  String _lastSpokenText = '';
  String get lastSpokenText => _lastSpokenText;

  bool _cancelled = false;
  bool _initialized = false;
  DateTime? _serverTtsCooldownUntil;

  Future<void> _ensureInitialized() async {
    if (_initialized) return;
    _initialized = true;
    try {
      await _tts.awaitSpeakCompletion(true);
      _tts.setCompletionHandler(() {
        // Handled sequentially in speak()
      });
      _tts.setErrorHandler((msg) {
        debugPrint('FlutterTts error: $msg');
        _setSpeaking(false);
      });
      _audioPlayer.onPlayerComplete.listen((_) {
        _setSpeaking(false);
      });
    } catch (e) {
      debugPrint('SpeechService init warning: $e');
    }
  }

  void _setSpeaking(bool value) {
    if (_isSpeaking != value) {
      _isSpeaking = value;
      notifyListeners();
    }
  }

  Future<void> speak(
    String text, {
    required AppLanguage language,
    required double speechRate,
    required bool useExpressiveAiVoice,
    required String geminiVoiceName,
    required bool isOnline,
    bool preferInstantLocal = false,
    bool saveAsLast = true,
  }) async {
    final clean = text.trim();
    if (clean.isEmpty) return;

    await stop();
    await _ensureInitialized();
    _cancelled = false;
    if (saveAsLast) {
      _lastSpokenText = clean;
    }

    _setSpeaking(true);

    // Try expressive server Gemini TTS when online, enabled, and not in cooldown
    final inCooldown =
        _serverTtsCooldownUntil != null &&
        DateTime.now().isBefore(_serverTtsCooldownUntil!);
    if (!preferInstantLocal &&
        useExpressiveAiVoice &&
        isOnline &&
        !inCooldown) {
      try {
        final response = await client.tts
            .synthesizeSpeech(clean, language.code, geminiVoiceName)
            .timeout(const Duration(milliseconds: 3500));
        if (_cancelled) {
          _setSpeaking(false);
          return;
        }
        if (response.available &&
            response.audioBase64 != null &&
            response.audioBase64!.isNotEmpty) {
          final bytes = base64Decode(response.audioBase64!);
          await _audioPlayer.setPlaybackRate(speechRate.clamp(0.6, 1.5));
          await _audioPlayer.play(BytesSource(bytes));
          return;
        }
        // Avoid repeated failed network round-trips when server TTS is unconfigured.
        _serverTtsCooldownUntil = DateTime.now().add(
          const Duration(seconds: 60),
        );
      } catch (e) {
        debugPrint('Expressive TTS fallback to local: $e');
        _serverTtsCooldownUntil = DateTime.now().add(
          const Duration(seconds: 30),
        );
      }
    }

    if (_cancelled) {
      _setSpeaking(false);
      return;
    }

    // Local TTS with NaturalTextProcessor segmentation
    try {
      await _tts.setLanguage(language.bcp47);
      final segments = NaturalTextProcessor.segment(clean, language);
      if (segments.isEmpty) {
        await _tts.setSpeechRate(_normalizeTtsRate(speechRate));
        await _tts.speak(clean);
      } else {
        for (final seg in segments) {
          if (_cancelled) break;
          await _tts.setPitch(seg.pitchMultiplier.clamp(0.85, 1.15));
          await _tts.setSpeechRate(
            _normalizeTtsRate(speechRate * seg.rateMultiplier),
          );
          await _tts.speak(seg.text);
          if (_cancelled) break;
          if (seg.pauseAfterMs > 0) {
            await Future<void>.delayed(
              Duration(milliseconds: seg.pauseAfterMs),
            );
          }
        }
      }
    } catch (e) {
      debugPrint('Local TTS error: $e');
    } finally {
      _setSpeaking(false);
    }
  }

  double _normalizeTtsRate(double rate) {
    // flutter_tts uses ~0.5 as normal on many platforms, or 0.0..1.0 scale
    final mapped = (rate * 0.52).clamp(0.25, 0.9);
    return mapped;
  }

  Future<void> stop() async {
    _cancelled = true;
    try {
      await _tts.stop();
    } catch (_) {}
    try {
      await _audioPlayer.stop();
    } catch (_) {}
    _setSpeaking(false);
  }

  @override
  void dispose() {
    unawaited(stop());
    unawaited(_audioPlayer.dispose());
    super.dispose();
  }
}
