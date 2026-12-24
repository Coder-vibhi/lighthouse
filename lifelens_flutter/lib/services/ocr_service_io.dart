import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';

import '../models/app_language.dart';
import 'ocr_service.dart';

TextRecognizer? _latinRecognizer;
TextRecognizer? _devanagariRecognizer;

TextRecognizer _recognizerFor(AppLanguage language) {
  if (language.useDevanagari) {
    return _devanagariRecognizer ??= TextRecognizer(
      script: TextRecognitionScript.devanagiri,
    );
  }
  return _latinRecognizer ??= TextRecognizer(
    script: TextRecognitionScript.latin,
  );
}

Future<OcrOutcome> recognizeTextPlatform(
  Uint8List imageBytes,
  AppLanguage language,
) async {
  if (!Platform.isAndroid && !Platform.isIOS) {
    return const OcrOutcome(status: OcrStatus.unsupportedOnWeb);
  }

  Directory? tempDir;
  File? tempFile;
  try {
    tempDir = await Directory.systemTemp.createTemp('lifelens_ocr_');
    tempFile = File('${tempDir.path}/frame.jpg');
    await tempFile.writeAsBytes(imageBytes, flush: true);

    final inputImage = InputImage.fromFilePath(tempFile.path);
    final recognizer = _recognizerFor(language);
    final recognized = await recognizer.processImage(inputImage);
    final text = recognized.text.trim();

    if (_isReadableText(text)) {
      return OcrOutcome(status: OcrStatus.success, text: text);
    }
    return const OcrOutcome(
      status: OcrStatus.unclear,
      qualityHint: QualityHint.blurry,
    );
  } catch (e) {
    debugPrint('On-device ML Kit OCR failed: $e');
    return const OcrOutcome(
      status: OcrStatus.unclear,
      qualityHint: QualityHint.blurry,
    );
  } finally {
    try {
      if (tempFile != null && await tempFile.exists()) {
        await tempFile.delete();
      }
      if (tempDir != null && await tempDir.exists()) {
        await tempDir.delete(recursive: true);
      }
    } catch (_) {}
  }
}

bool _isReadableText(String text) {
  if (text.length < 2) return false;
  return RegExp(r'[\p{L}\p{N}]', unicode: true).hasMatch(text);
}

void disposeOcrPlatform() {
  _latinRecognizer?.close();
  _devanagariRecognizer?.close();
  _latinRecognizer = null;
  _devanagariRecognizer = null;
}
