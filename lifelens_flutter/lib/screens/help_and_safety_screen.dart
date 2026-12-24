// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../l10n/app_strings.dart';
import '../widgets/accessible_components.dart';

class HelpAndSafetyScreen extends StatelessWidget {
  const HelpAndSafetyScreen({
    super.key,
    required this.strings,
    required this.isSpeaking,
    required this.onReadSafetyAloud,
    required this.onStopSpeech,
    required this.onBack,
  });

  final AppStrings strings;
  final bool isSpeaking;
  final VoidCallback onReadSafetyAloud;
  final VoidCallback onStopSpeech;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: LifeLensTopBar(
        title: strings.helpTitle,
        strings: strings,
        isSpeaking: isSpeaking,
        onBack: () {
          onStopSpeech();
          onBack();
        },
        onStopSpeech: onStopSpeech,
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
              children: [
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: scheme.tertiaryContainer,
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(color: scheme.tertiary, width: 2),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Semantics(
                        header: true,
                        child: Text(
                          strings.safetyHeroTitle,
                          style: Theme.of(context).textTheme.headlineSmall
                              ?.copyWith(
                                fontWeight: FontWeight.w700,
                                color: scheme.onTertiaryContainer,
                              ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: isSpeaking
                              ? onStopSpeech
                              : onReadSafetyAloud,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: isSpeaking
                                ? scheme.error
                                : scheme.primary,
                            foregroundColor: isSpeaking
                                ? scheme.onError
                                : scheme.onPrimary,
                            minimumSize: const Size(0, 56),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                          icon: Icon(
                            isSpeaking ? Icons.stop : Icons.volume_up,
                            size: 24,
                          ),
                          label: Text(
                            isSpeaking
                                ? strings.stopSpeech
                                : strings.readSafetyAloud,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                _SafetyInfoCard(
                  title: strings.safetyCardAiTitle,
                  body: strings.safetyCardAiBody,
                  icon: Icons.warning,
                  accentColor: scheme.primary,
                  accentOnColor: scheme.onPrimary,
                ),
                const SizedBox(height: 14),
                _SafetyInfoCard(
                  title: strings.safetyCardMobilityTitle,
                  body: strings.safetyCardMobilityBody,
                  icon: Icons.accessibility_new,
                  accentColor: scheme.error,
                  accentOnColor: scheme.onError,
                ),
                const SizedBox(height: 14),
                _SafetyInfoCard(
                  title: strings.safetyCardCriticalTitle,
                  body: strings.safetyCardCriticalBody,
                  icon: Icons.medication,
                  accentColor: scheme.tertiary,
                  accentOnColor: scheme.onTertiary,
                ),
                const SizedBox(height: 14),
                _SafetyInfoCard(
                  title: strings.safetyCardPrivacyTitle,
                  body: strings.safetyCardPrivacyBody,
                  icon: Icons.lock,
                  accentColor: scheme.secondary,
                  accentOnColor: scheme.onSecondary,
                ),
                const SizedBox(height: 14),
                _SafetyInfoCard(
                  title: strings.voiceCommandsTitle,
                  body: strings.voiceCommandsList,
                  icon: Icons.mic,
                  accentColor: scheme.primary,
                  accentOnColor: scheme.onPrimary,
                ),
                const SizedBox(height: 12),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SafetyInfoCard extends StatelessWidget {
  const _SafetyInfoCard({
    required this.title,
    required this.body,
    required this.icon,
    required this.accentColor,
    required this.accentOnColor,
  });

  final String title;
  final String body;
  final IconData icon;
  final Color accentColor;
  final Color accentOnColor;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Semantics(
      container: true,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: scheme.surface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: scheme.outlineVariant, width: 2),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: accentColor,
                borderRadius: BorderRadius.circular(14),
              ),
              alignment: Alignment.center,
              child: Icon(icon, size: 26, color: accentOnColor),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Semantics(
                    header: true,
                    child: Text(
                      title,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    body,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
