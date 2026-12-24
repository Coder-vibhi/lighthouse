import 'dart:io';

import 'package:serverpod/serverpod.dart';

/// Server-only helper for reading Gemini API credentials and language metadata.
class GeminiConfig {
  GeminiConfig._();

  /// Resolves the Gemini API key from Serverpod passwords (`geminiApiKey`)
  /// or the `GEMINI_API_KEY` environment variable.
  static String? resolveApiKey(Session session) {
    final fromPasswords = session.passwords['geminiApiKey']?.trim();
    if (fromPasswords != null && fromPasswords.isNotEmpty) {
      return fromPasswords;
    }
    final fromEnv = Platform.environment['GEMINI_API_KEY']?.trim();
    if (fromEnv != null && fromEnv.isNotEmpty) {
      return fromEnv;
    }
    return null;
  }

  /// Maps language codes (`en`, `hi`, `mr`) to the spoken language name used in prompts.
  static String aiLanguageName(String languageCode) {
    switch (languageCode) {
      case 'hi':
        return 'simple everyday spoken Hindi in Devanagari';
      case 'mr':
        return 'simple everyday spoken Marathi in Devanagari';
      default:
        return 'simple everyday English';
    }
  }
}
