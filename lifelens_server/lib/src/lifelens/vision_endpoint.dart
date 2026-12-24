import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'gemini_config.dart';

/// Endpoint for secure server-side Gemini Vision scene description, Web OCR fallback,
/// and follow-up Q&A. Keeps all Gemini API credentials exclusively on the server.
class VisionEndpoint extends Endpoint {
  static const _primaryModel = 'gemini-2.5-flash';
  static const _fallbackModel = 'gemini-2.0-flash-lite';
  static const _timeout = Duration(seconds: 25);

  /// Describes a scene from [imageBase64] in the requested [languageCode].
  Future<VisionAnalysisResponse> describeScene(
    Session session,
    String imageBase64,
    String mimeType,
    String languageCode, {
    String? customPrompt,
  }) async {
    final prompt = (customPrompt != null && customPrompt.trim().isNotEmpty)
        ? customPrompt.trim()
        : 'Describe the most important things in front of the user in 1 to 2 short sentences.';
    return _callGeminiVision(
      session: session,
      imageBase64: imageBase64,
      mimeType: mimeType,
      languageCode: languageCode,
      prompt: prompt,
    );
  }

  /// Extracts and reads visible printed or handwritten text from [imageBase64]
  /// (used on Web where on-device ML Kit OCR is unavailable, after explicit cloud consent).
  Future<VisionAnalysisResponse> readText(
    Session session,
    String imageBase64,
    String mimeType,
    String languageCode,
  ) async {
    const prompt =
        'Read all clearly visible printed or handwritten text in this image accurately. '
        'If no readable text is visible or the image is too blurry or dark, say so plainly in 1 short sentence. Never guess.';
    return _callGeminiVision(
      session: session,
      imageBase64: imageBase64,
      mimeType: mimeType,
      languageCode: languageCode,
      prompt: prompt,
    );
  }

  /// Answers a follow-up [question] about the active image.
  Future<VisionAnalysisResponse> askFollowUp(
    Session session,
    String imageBase64,
    String mimeType,
    String languageCode,
    String question, {
    String? previousContext,
  }) async {
    final cleanQ = question.trim();
    if (cleanQ.isEmpty) {
      return VisionAnalysisResponse(
        text: 'Please ask a question.',
        isError: true,
        errorCode: 'empty_question',
      );
    }
    final contextPrefix =
        (previousContext != null && previousContext.trim().isNotEmpty)
        ? 'Previous description: ${previousContext.trim()}\n'
        : '';
    return _callGeminiVision(
      session: session,
      imageBase64: imageBase64,
      mimeType: mimeType,
      languageCode: languageCode,
      prompt: '${contextPrefix}User question: $cleanQ',
    );
  }

  Future<VisionAnalysisResponse> _callGeminiVision({
    required Session session,
    required String imageBase64,
    required String mimeType,
    required String languageCode,
    required String prompt,
  }) async {
    final apiKey = GeminiConfig.resolveApiKey(session);
    if (apiKey == null) {
      return VisionAnalysisResponse(
        text:
            'Cloud vision service is not configured yet. Please set geminiApiKey on the server.',
        isError: true,
        errorCode: 'missing_api_key',
      );
    }

    if (imageBase64.trim().isEmpty) {
      return VisionAnalysisResponse(
        text: 'No camera image was provided.',
        isError: true,
        errorCode: 'empty_image',
      );
    }

    final safeMime = mimeType.startsWith('image/') ? mimeType : 'image/jpeg';
    final systemPrompt = _systemPromptFor(languageCode);

    for (final model in [_primaryModel, _fallbackModel]) {
      try {
        final uri = Uri.parse(
          'https://generativelanguage.googleapis.com/v1beta/models/$model:generateContent?key=$apiKey',
        );
        final body = jsonEncode({
          'systemInstruction': {
            'parts': [
              {'text': systemPrompt},
            ],
          },
          'contents': [
            {
              'role': 'user',
              'parts': [
                {
                  'inlineData': {
                    'mimeType': safeMime,
                    'data': imageBase64,
                  },
                },
                {'text': prompt},
              ],
            },
          ],
          'generationConfig': {
            'maxOutputTokens': 180,
            'temperature': 0.3,
          },
        });

        final response = await http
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
          final text = parts
              ?.whereType<Map<String, dynamic>>()
              .map((p) => p['text'] as String?)
              .whereType<String>()
              .join(' ')
              .trim();

          if (text != null && text.isNotEmpty) {
            return VisionAnalysisResponse(text: text, isError: false);
          }
        } else {
          session.log(
            'Gemini Vision ($model) returned HTTP ${response.statusCode}',
            level: LogLevel.warning,
          );
          if (response.statusCode != 429 &&
              response.statusCode != 503 &&
              response.statusCode != 504) {
            break;
          }
        }
      } catch (e) {
        session.log(
          'Gemini Vision ($model) failed: $e',
          level: LogLevel.warning,
        );
      }
    }

    return VisionAnalysisResponse(
      text: 'Could not analyze the image right now. Please try again.',
      isError: true,
      errorCode: 'vision_unavailable',
    );
  }

  String _systemPromptFor(String languageCode) {
    final langName = GeminiConfig.aiLanguageName(languageCode);
    return '''
You are LifeLens, a helpful everyday voice assistant for blind and low-vision users.
Talk strictly in simple, everyday $langName.
Rules:
1. Keep answers VERY SHORT: 1 to 2 short sentences (under 22 words total).
2. Only say the most important things (objects, position, obstacles, or clear text). No filler, no greetings.
3. Avoid difficult or textbook words. Use daily spoken Hindi/Marathi when requested.
4. Read printed or handwritten text accurately if visible; if blurry or dark, say so plainly. Never guess.
5. NEVER say it is safe to walk or cross a road.
6. For medicine, allergies, or money papers, remind briefly to verify with a trusted person.
7. Plain spoken text only — no markdown, bullets, or emojis.
'''
        .trim();
  }
}
