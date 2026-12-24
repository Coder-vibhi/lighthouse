import 'dart:typed_data';

import '../models/app_language.dart';
import 'ocr_service.dart';

Future<OcrOutcome> recognizeTextPlatform(
  Uint8List imageBytes,
  AppLanguage language,
) async {
  // On Web, on-device ML Kit is not available; caller routes to Gemini OCR
  // only after explicit cloud consent.
  return const OcrOutcome(status: OcrStatus.unsupportedOnWeb);
}

void disposeOcrPlatform() {}
