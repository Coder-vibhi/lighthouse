// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../l10n/app_strings.dart';
import '../state/lifelens_controller.dart';
import '../widgets/accessible_components.dart';

class ProcessingScreen extends StatelessWidget {
  const ProcessingScreen({
    super.key,
    required this.strings,
    required this.processingKind,
    required this.isSpeaking,
    required this.onStopSpeech,
    required this.onCancel,
  });

  final AppStrings strings;
  final ProcessingKind processingKind;
  final bool isSpeaking;
  final VoidCallback onStopSpeech;
  final VoidCallback onCancel;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    final (title, body, icon, badge, badgeIcon) = switch (processingKind) {
      ProcessingKind.readText => (
        strings.processingReadTitle,
        strings.processingReadBody,
        Icons.document_scanner,
        strings.ocrOnDeviceBadge,
        Icons.lock,
      ),
      ProcessingKind.describeScene => (
        strings.processingSceneTitle,
        strings.processingSceneBody,
        Icons.cloud_upload,
        strings.sceneCloudBadge,
        Icons.cloud_upload,
      ),
      ProcessingKind.followUp => (
        strings.processingFollowUpTitle,
        strings.processingFollowUpBody,
        Icons.question_answer,
        strings.sceneCloudBadge,
        Icons.cloud_upload,
      ),
    };

    return Scaffold(
      appBar: LifeLensTopBar(
        title: title,
        strings: strings,
        isSpeaking: isSpeaking,
        onBack: onCancel,
        onStopSpeech: onStopSpeech,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              StatusPill(
                label: badge,
                icon: badgeIcon,
                containerColor: scheme.surfaceContainer,
                contentColor: scheme.onSurface,
                borderColor: scheme.outline,
              ),
              const SizedBox(height: 32),
              Container(
                width: 148,
                height: 148,
                decoration: BoxDecoration(
                  color: scheme.surface,
                  borderRadius: BorderRadius.circular(36),
                  border: Border.all(color: scheme.primary, width: 2.5),
                ),
                alignment: Alignment.center,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    SizedBox(
                      width: 112,
                      height: 112,
                      child: CircularProgressIndicator(
                        color: scheme.primary,
                        backgroundColor: scheme.surfaceContainer,
                        strokeWidth: 7,
                      ),
                    ),
                    Icon(icon, size: 46, color: scheme.primary),
                  ],
                ),
              ),
              const SizedBox(height: 28),
              Semantics(
                header: true,
                liveRegion: true,
                child: Text(
                  title,
                  style: Theme.of(context).textTheme.headlineMedium,
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                body,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 40),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: onCancel,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: scheme.error,
                    foregroundColor: scheme.onError,
                    minimumSize: const Size(0, 64),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  icon: const Icon(Icons.close, size: 28),
                  label: Text(
                    strings.cancel,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: scheme.onError,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
