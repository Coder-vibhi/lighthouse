import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'gemini_config.dart';

class _CachedTtsEntry {
  _CachedTtsEntry(this.response, this.expiresAt);
  final TtsAudioResponse response;
  final DateTime expiresAt;
}

/// Endpoint for optional expressive Gemini TTS audio synthesis.
/// Returns `available: false` when unconfigured or unavailable so the client
/// seamlessly falls back to local `flutter_tts`.
class TtsEndpoint extends Endpoint {
  static const _ttsModel = 'gemini-2.5-flash-preview-tts';
  static const _timeout = Duration(seconds: 6);
  static const _cacheTtl = Duration(minutes: 10);
  static const _maxCacheEntries = 32;

  static final http.Client _httpClient = http.Client();
  static final Map<String, _CachedTtsEntry> _cache = {};

  /// Synthesizes expressive speech audio for [text] in [languageCode] using [voiceName].
  Future<TtsAudioResponse> synthesizeSpeech(
    Session session,
    String text,
    String languageCode,
    String voiceName,
  ) async {
    final clean = text.trim();
    if (clean.isEmpty) {
      return TtsAudioResponse(available: false, errorMessage: 'Empty text');
    }

    final apiKey = GeminiConfig.resolveApiKey(session);
    if (apiKey == null) {
      return TtsAudioResponse(
        available: false,
        errorMessage: 'API key not configured',
      );
    }

    final safeVoice =
        const {'Aoede', 'Kore', 'Puck', 'Charon'}.contains(voiceName)
        ? voiceName
        : 'Aoede';

    final cacheKey = '$languageCode|$safeVoice|$clean';
    final cached = _cache[cacheKey];
    if (cached != null) {
      if (DateTime.now().isBefore(cached.expiresAt)) {
        return cached.response;
      }
      _cache.remove(cacheKey);
    }

    final styleHint = switch (languageCode) {
      'hi' =>
        'एक अच्छे दोस्त की तरह आम बोलचाल की साफ़, सरल और प्यारी हिन्दी में बोलें। कॉमा और पूर्ण विराम पर हल्का रुकें। सिर्फ़ यह बात पढ़ें:',
      'mr' =>
        'एका चांगल्या मित्रासारखे साध्या, रोजच्या बोलण्यातल्या स्पष्ट आणि गोड मराठीत बोला. स्वल्पविराम आणि पूर्णविरामावर थोडे थांबा. फक्त हे वाचा:',
      _ =>
        'Speak warmly and naturally, like a kind friend talking in everyday life. Pause gently at commas and full stops, with easy conversational flow. Read only this text:',
    };

    try {
      final uri = Uri.parse(
        'https://generativelanguage.googleapis.com/v1beta/models/$_ttsModel:generateContent?key=$apiKey',
      );
      final body = jsonEncode({
        'contents': [
          {
            'role': 'user',
            'parts': [
              {'text': '$styleHint\n\n$clean'},
            ],
          },
        ],
        'generationConfig': {
          'responseModalities': ['AUDIO'],
          'speechConfig': {
            'voiceConfig': {
              'prebuiltVoiceConfig': {
                'voiceName': safeVoice,
              },
            },
          },
        },
      });

      final response = await _httpClient
          .post(
            uri,
            headers: {'Content-Type': 'application/json'},
            body: body,
          )
          .timeout(_timeout);

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body) as Map<String, dynamic>;
        final candidates = decoded['candidates'] as List<dynamic>?;
        final first = candidates?.isNotEmpty == true
            ? candidates!.first as Map<String, dynamic>
            : null;
        final content = first?['content'] as Map<String, dynamic>?;
        final parts = content?['parts'] as List<dynamic>?;
        if (parts != null) {
          for (final part in parts.whereType<Map<String, dynamic>>()) {
            final inlineData = part['inlineData'] as Map<String, dynamic>?;
            if (inlineData != null) {
              final mime = inlineData['mimeType'] as String? ?? '';
              final data = inlineData['data'] as String? ?? '';
              if (mime.startsWith('audio/') && data.isNotEmpty) {
                final result = TtsAudioResponse(
                  audioBase64: data,
                  mimeType: mime,
                  available: true,
                );
                if (_cache.length >= _maxCacheEntries) {
                  _cache.remove(_cache.keys.first);
                }
                _cache[cacheKey] = _CachedTtsEntry(
                  result,
                  DateTime.now().add(_cacheTtl),
                );
                return result;
              }
            }
          }
        }
      }
    } catch (e) {
      session.log('Gemini TTS unavailable: $e', level: LogLevel.info);
    }

    return TtsAudioResponse(
      available: false,
      errorMessage: 'TTS fallback to device',
    );
  }
}
