import 'dart:typed_data';

import '../models/app_language.dart';
import 'ocr_service_web.dart'
    if (dart.library.io) 'ocr_service_io.dart'
    as impl;

enum OcrStatus {
  success,
  unclear,
  unsupportedOnWeb,
}

class OcrOutcome {
  const OcrOutcome({
    required this.status,
    this.text = '',
    this.qualityHint = QualityHint.good,
  });

  final OcrStatus status;
  final String text;
  final QualityHint qualityHint;
}

/// Platform-safe OCR service:
/// - On Android/iOS: uses on-device ML Kit Text Recognition (Latin + Devanagari) offline.
/// - On Web: returns [OcrStatus.unsupportedOnWeb] so the caller can use Serverpod
///   Gemini OCR after explicit cloud consent.
class OcrService {
  Future<OcrOutcome> recognizeText(
    Uint8List imageBytes,
    AppLanguage language,
  ) {
    return impl.recognizeTextPlatform(imageBytes, language);
  }

  void dispose() {
    impl.disposeOcrPlatform();
  }
}
