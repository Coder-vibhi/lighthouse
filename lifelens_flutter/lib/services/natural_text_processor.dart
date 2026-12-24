import '../models/app_language.dart';

class SpeechSegment {
  const SpeechSegment({
    required this.text,
    required this.pauseAfterMs,
    required this.pitchMultiplier,
    required this.rateMultiplier,
  });

  final String text;
  final int pauseAfterMs;
  final double pitchMultiplier;
  final double rateMultiplier;
}

/// Normalizes text and breaks paragraphs into natural sentences and clauses with
/// punctuation-driven pauses and subtle pitch/cadence contours for English,
/// Hindi, and Marathi (including Devanagari danda `।` and double danda `॥`).
class NaturalTextProcessor {
  NaturalTextProcessor._();

  static const _cautionWords = [
    'caution',
    'warning',
    'danger',
    'careful',
    'stop',
    'hazard',
    'stairs',
    'steps',
    'obstacle',
    'सावधान',
    'चेतावनी',
    'खतरा',
    'सीढ़ियाँ',
    'बाधा',
    'रुकें',
    'काळजी',
    'इशारा',
    'धोका',
    'पायऱ्या',
    'अडथळा',
    'थांबा',
  ];

  static String normalizeForSpeech(String raw, AppLanguage language) {
    final andWord = switch (language) {
      AppLanguage.hindi => ' और ',
      AppLanguage.marathi => ' आणि ',
      AppLanguage.english => ' and ',
    };
    final percentWord = switch (language) {
      AppLanguage.hindi => ' प्रतिशत ',
      AppLanguage.marathi => ' टक्के ',
      AppLanguage.english => ' percent ',
    };
    final rupeeWord = switch (language) {
      AppLanguage.hindi => ' रुपये ',
      AppLanguage.marathi => ' रुपये ',
      AppLanguage.english => ' rupees ',
    };
    final dollarWord = switch (language) {
      AppLanguage.hindi => ' डॉलर ',
      AppLanguage.marathi => ' डॉलर ',
      AppLanguage.english => ' dollars ',
    };

    var t = raw
        .replaceAll(RegExp(r'[*_`#~]+'), '')
        .replaceAll(RegExp(r'^\s*[-•+]\s+', multiLine: true), '')
        .replaceAll('…', '. ')
        .replaceAll('...', '. ')
        .replaceAll('–', ' — ')
        .replaceAll('--', ' — ')
        .replaceAll('&', andWord)
        .replaceAll('%', percentWord)
        .replaceAll('₹', rupeeWord)
        .replaceAll(r'$', dollarWord)
        .replaceAll(RegExp(r'\bDr\.\s*', caseSensitive: false), 'Doctor ')
        .replaceAll(RegExp(r'\bMr\.\s*', caseSensitive: false), 'Mister ')
        .replaceAll(RegExp(r'\bMrs\.\s*', caseSensitive: false), 'Misses ')
        .replaceAll(
          RegExp(r'\bapprox\.\s*', caseSensitive: false),
          'approximately ',
        )
        .replaceAll(RegExp(r'\betc\.', caseSensitive: false), 'etcetera.')
        .replaceAll(
          RegExp(r'\be\.g\.\s*', caseSensitive: false),
          'for example, ',
        )
        .replaceAll(RegExp(r'\bi\.e\.\s*', caseSensitive: false), 'that is, ');

    t = t
        .replaceAll(RegExp(r'[ \t]+'), ' ')
        .replaceAll(RegExp(r'\n{2,}'), '\n\n')
        .trim();
    return t;
  }

  static List<SpeechSegment> segment(String raw, AppLanguage language) {
    final normalized = normalizeForSpeech(raw, language);
    if (normalized.isEmpty) return const [];

    final result = <SpeechSegment>[];
    final paragraphs = normalized.split(RegExp(r'\n\s*\n'));

    for (var pIndex = 0; pIndex < paragraphs.length; pIndex++) {
      final lines = paragraphs[pIndex]
          .split('\n')
          .map((l) => l.trim())
          .where((l) => l.isNotEmpty)
          .toList();

      for (var lIndex = 0; lIndex < lines.length; lIndex++) {
        final clauses = _splitPreservingPunctuation(lines[lIndex]);
        for (var cIndex = 0; cIndex < clauses.length; cIndex++) {
          final trimmed = clauses[cIndex].trim();
          if (trimmed.isEmpty || !_containsSpeakableChar(trimmed)) continue;

          final lastChar = trimmed[trimmed.length - 1];
          final isQuestion = lastChar == '?' || trimmed.endsWith('क्या');
          final isExclamation = lastChar == '!' || trimmed.endsWith('॥');
          final isSentenceEnd =
              lastChar == '.' || lastChar == '।' || isQuestion || isExclamation;
          final isMediumPause =
              lastChar == ';' || lastChar == ':' || lastChar == '—';
          final isComma = lastChar == ',';

          final lower = trimmed.toLowerCase();
          final hasCaution = _cautionWords.any((w) => lower.contains(w));

          final pitch = isQuestion
              ? 1.045
              : (hasCaution || isExclamation)
              ? 1.025
              : isSentenceEnd
              ? 0.965
              : 1.0;

          final rate = hasCaution
              ? 0.92
              : isComma
              ? 1.01
              : 1.0;

          final isLastClause = cIndex == clauses.length - 1;
          final isLastLine = lIndex == lines.length - 1;
          final isLastParagraph = pIndex == paragraphs.length - 1;

          int pauseMs;
          if (isLastClause && isLastLine && !isLastParagraph) {
            pauseMs = 420;
          } else if (isSentenceEnd) {
            pauseMs = 260;
          } else if (isMediumPause) {
            pauseMs = 190;
          } else if (isComma) {
            pauseMs = 120;
          } else {
            pauseMs = 80;
          }

          result.add(
            SpeechSegment(
              text: trimmed,
              pauseAfterMs: pauseMs,
              pitchMultiplier: pitch,
              rateMultiplier: rate,
            ),
          );
        }
      }
    }
    return result;
  }

  static List<String> _splitPreservingPunctuation(String line) {
    final matches = RegExp(r'[^.।॥!?;:—,\n]+[.।॥!?;:—,]?').allMatches(line);
    return matches
        .map((m) => m.group(0)?.trim() ?? '')
        .where((s) => s.isNotEmpty)
        .toList();
  }

  static bool _containsSpeakableChar(String value) {
    return RegExp(r'[\p{L}\p{N}]', unicode: true).hasMatch(value);
  }
}
