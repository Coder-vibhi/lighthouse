// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import '../client.dart';
import '../l10n/app_strings.dart';
import '../models/app_language.dart';
import '../models/lifelens_models.dart';
import '../widgets/accessible_components.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({
    super.key,
    required this.strings,
    required this.preferences,
    required this.historyCount,
    required this.isSpeaking,
    required this.isAuthenticated,
    required this.onLanguageSelected,
    required this.onSpeechRateChange,
    required this.onUseExpressiveAiVoiceChange,
    required this.onGeminiVoiceChange,
    required this.onNightVisionChange,
    required this.onAutoNightVisionChange,
    required this.onWakeWordChange,
    required this.onRespectTalkBackChange,
    required this.onResetConsent,
    required this.onHistoryEnabledChange,
    required this.onOpenHistory,
    required this.onClearHistory,
    required this.onOpenHelp,
    required this.onTryVoiceNow,
    required this.onTestSpeech,
    required this.onReadSafetyAloud,
    required this.onStopSpeech,
    required this.onBack,
    this.serverUrl = 'http://localhost:8080/',
    this.onUpdateServerUrl,
  });

  final AppStrings strings;
  final AppPreferencesState preferences;
  final int historyCount;
  final bool isSpeaking;
  final bool isAuthenticated;
  final void Function(AppLanguage language) onLanguageSelected;
  final void Function(double rate) onSpeechRateChange;
  final void Function(bool enabled) onUseExpressiveAiVoiceChange;
  final void Function(String voiceName) onGeminiVoiceChange;
  final void Function(bool enabled) onNightVisionChange;
  final void Function(bool enabled) onAutoNightVisionChange;
  final void Function(bool enabled) onWakeWordChange;
  final void Function(bool enabled) onRespectTalkBackChange;
  final VoidCallback onResetConsent;
  final void Function(bool enabled) onHistoryEnabledChange;
  final VoidCallback onOpenHistory;
  final VoidCallback onClearHistory;
  final VoidCallback onOpenHelp;
  final VoidCallback onTryVoiceNow;
  final VoidCallback onTestSpeech;
  final VoidCallback onReadSafetyAloud;
  final VoidCallback onStopSpeech;
  final VoidCallback onBack;
  final String serverUrl;
  final void Function(String? url)? onUpdateServerUrl;

  Future<void> _showClearDialog(BuildContext context) async {
    final scheme = Theme.of(context).colorScheme;
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        icon: Icon(Icons.delete_forever, color: scheme.error),
        title: Text(strings.clearHistoryConfirmTitle),
        content: Text(strings.clearHistoryConfirmBody),
        actions: [
          OutlinedButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text(strings.cancel),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(ctx).pop();
              onClearHistory();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: scheme.error,
              foregroundColor: scheme.onError,
            ),
            child: Text(strings.confirm),
          ),
        ],
      ),
    );
  }

  Future<void> _showSignInModal(BuildContext context) async {
    await showDialog<void>(
      context: context,
      builder: (ctx) => Dialog(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: SingleChildScrollView(
            child: SignInWidget(
              client: client,
              onAuthenticated: () => Navigator.of(ctx).pop(),
              onError: (err) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Sign-in failed: $err')),
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _showServerUrlDialog(BuildContext context) async {
    final textController = TextEditingController(text: serverUrl);
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Serverpod Backend URL'),
        content: TextField(
          controller: textController,
          decoration: const InputDecoration(
            hintText: 'https://your-server.example.com/',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(ctx).pop();
              onUpdateServerUrl?.call(null);
            },
            child: const Text('Reset'),
          ),
          ElevatedButton(
            onPressed: () {
              final value = textController.text.trim();
              Navigator.of(ctx).pop();
              onUpdateServerUrl?.call(value);
            },
            child: Text(strings.confirm),
          ),
        ],
      ),
    );
    textController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: LifeLensTopBar(
        title: strings.settingsTitle,
        strings: strings,
        isSpeaking: isSpeaking,
        onBack: onBack,
        onStopSpeech: onStopSpeech,
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
              children: [
                // 1. Language
                _SettingsCard(
                  title: strings.languageSection,
                  icon: Icons.language,
                  child: Row(
                    children: AppLanguage.values.map((lang) {
                      final selected = preferences.language == lang;
                      return Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4),
                          child: _ChoicePillButton(
                            label: lang.nativeLabel,
                            selected: selected,
                            onTap: () => onLanguageSelected(lang),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
                const SizedBox(height: 16),

                // 2. Camera & Night Vision
                _SettingsCard(
                  title: strings.cameraSectionTitle,
                  icon: Icons.bedtime,
                  child: Column(
                    children: [
                      _SimpleSwitchRow(
                        title: strings.nightVisionLabel,
                        description: strings.nightVisionDesc,
                        value: preferences.nightVisionEnabled,
                        onChanged: onNightVisionChange,
                      ),
                      const SizedBox(height: 8),
                      _SimpleSwitchRow(
                        title: strings.autoNightVisionLabel,
                        description: strings.autoNightVisionDesc,
                        value: preferences.autoNightVision,
                        onChanged: onAutoNightVisionChange,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                // 3. AI & Voice
                _SettingsCard(
                  title: strings.aiSectionTitle,
                  icon: Icons.mic,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _SimpleSwitchRow(
                        title: strings.wakeWordLabel,
                        description: strings.wakeWordDesc,
                        value: preferences.wakeWordEnabled,
                        onChanged: onWakeWordChange,
                      ),
                      const SizedBox(height: 10),
                      ElevatedButton.icon(
                        onPressed: onTryVoiceNow,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: scheme.secondary,
                          foregroundColor: scheme.onSecondary,
                          minimumSize: const Size(0, 52),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                        ),
                        icon: const Icon(Icons.mic),
                        label: Text(strings.btnTryVoiceNow),
                      ),
                      const SizedBox(height: 14),
                      Text(
                        strings.speechRateSection,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Expanded(
                            child: _ChoicePillButton(
                              label: strings.speedSlow,
                              selected: preferences.speechRate < 0.85,
                              onTap: () => onSpeechRateChange(0.75),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: _ChoicePillButton(
                              label: strings.speedNormal,
                              selected:
                                  preferences.speechRate >= 0.85 &&
                                  preferences.speechRate <= 1.1,
                              onTap: () => onSpeechRateChange(0.95),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: _ChoicePillButton(
                              label: strings.speedFast,
                              selected: preferences.speechRate > 1.1,
                              onTap: () => onSpeechRateChange(1.25),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      _SimpleSwitchRow(
                        title: strings.expressiveAiVoiceLabel,
                        description: strings.expressiveAiVoiceDesc,
                        value: preferences.useExpressiveAiVoice,
                        onChanged: onUseExpressiveAiVoiceChange,
                      ),
                      if (preferences.useExpressiveAiVoice) ...[
                        const SizedBox(height: 8),
                        DropdownButtonFormField<String>(
                          initialValue: GeminiVoice.fromApiName(
                            preferences.geminiVoiceName,
                          ).apiName,
                          decoration: InputDecoration(
                            labelText: strings.expressiveVoiceChoiceLabel,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                          items: GeminiVoice.values
                              .map(
                                (v) => DropdownMenuItem(
                                  value: v.apiName,
                                  child: Text(v.label),
                                ),
                              )
                              .toList(),
                          onChanged: (v) {
                            if (v != null) onGeminiVoiceChange(v);
                          },
                        ),
                      ],
                      const SizedBox(height: 12),
                      OutlinedButton.icon(
                        onPressed: onTestSpeech,
                        style: OutlinedButton.styleFrom(
                          minimumSize: const Size(0, 50),
                          side: BorderSide(color: scheme.primary, width: 2),
                        ),
                        icon: const Icon(Icons.volume_up),
                        label: Text(strings.testSpeech),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                // 4. Accessibility & Safety
                _SettingsCard(
                  title: strings.helpTitle,
                  icon: Icons.record_voice_over,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _SimpleSwitchRow(
                        title: strings.respectTalkBackLabel,
                        description: strings.respectTalkBackDesc,
                        value: preferences.respectTalkBack,
                        onChanged: onRespectTalkBackChange,
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: onReadSafetyAloud,
                              style: ElevatedButton.styleFrom(
                                minimumSize: const Size(0, 50),
                              ),
                              icon: const Icon(Icons.volume_up),
                              label: Text(strings.readSafetyAloud),
                            ),
                          ),
                          const SizedBox(width: 10),
                          OutlinedButton(
                            onPressed: onOpenHelp,
                            style: OutlinedButton.styleFrom(
                              minimumSize: const Size(0, 50),
                            ),
                            child: Text(strings.helpAndSafety),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                // 5. Privacy & Saved Text
                _SettingsCard(
                  title: strings.privacySection,
                  icon: Icons.lock,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        preferences.cloudConsentGranted
                            ? strings.cloudConsentStatusOn
                            : strings.cloudConsentStatusOff,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      const SizedBox(height: 8),
                      OutlinedButton(
                        onPressed: onResetConsent,
                        child: Text(strings.resetConsent),
                      ),
                      const SizedBox(height: 12),
                      _SimpleSwitchRow(
                        title: strings.historyOptInLabel,
                        description: strings.historyOptInDesc,
                        value: preferences.historyEnabled,
                        onChanged: onHistoryEnabledChange,
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: onOpenHistory,
                              style: OutlinedButton.styleFrom(
                                minimumSize: const Size(0, 50),
                              ),
                              icon: const Icon(Icons.history),
                              label: Text(
                                '${strings.viewSavedText} ($historyCount)',
                              ),
                            ),
                          ),
                          if (historyCount > 0) ...[
                            const SizedBox(width: 8),
                            IconButton(
                              onPressed: () => _showClearDialog(context),
                              tooltip: strings.clearHistory,
                              icon: Icon(
                                Icons.delete_forever,
                                color: scheme.error,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                // 6. Account & Cloud Sync (Serverpod Auth)
                _SettingsCard(
                  title: 'Account & Cloud Sync',
                  icon: Icons.cloud_done,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      if (isAuthenticated)
                        OutlinedButton.icon(
                          onPressed: () => client.auth.signOutDevice(),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: scheme.error,
                            side: BorderSide(color: scheme.error, width: 1.5),
                            minimumSize: const Size(0, 48),
                          ),
                          icon: const Icon(Icons.logout),
                          label: const Text('Sign out'),
                        )
                      else
                        ElevatedButton.icon(
                          onPressed: () => _showSignInModal(context),
                          style: ElevatedButton.styleFrom(
                            minimumSize: const Size(0, 48),
                          ),
                          icon: const Icon(Icons.login),
                          label: const Text('Sign in to sync history'),
                        ),
                      if (onUpdateServerUrl != null) ...[
                        const SizedBox(height: 12),
                        Text(
                          'Server: $serverUrl',
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(color: scheme.onSurfaceVariant),
                        ),
                        const SizedBox(height: 6),
                        OutlinedButton.icon(
                          onPressed: () => _showServerUrlDialog(context),
                          icon: const Icon(Icons.dns_outlined),
                          label: const Text('Change Server URL'),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SettingsCard extends StatelessWidget {
  const _SettingsCard({
    required this.title,
    required this.icon,
    required this.child,
  });

  final String title;
  final IconData icon;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: scheme.outlineVariant, width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: scheme.primary),
              const SizedBox(width: 8),
              Semantics(
                header: true,
                child: Text(
                  title,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }
}

class _ChoicePillButton extends StatelessWidget {
  const _ChoicePillButton({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Semantics(
      button: true,
      selected: selected,
      child: Material(
        color: selected ? scheme.primary : scheme.surfaceContainer,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Container(
            constraints: const BoxConstraints(minHeight: 48),
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: selected ? scheme.primary : scheme.outline,
                width: 1.5,
              ),
            ),
            alignment: Alignment.center,
            child: Text(
              label,
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: selected ? scheme.onPrimary : scheme.onSurface,
              ),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ),
      ),
    );
  }
}

class _SimpleSwitchRow extends StatelessWidget {
  const _SimpleSwitchRow({
    required this.title,
    required this.description,
    required this.value,
    required this.onChanged,
  });

  final String title;
  final String description;
  final bool value;
  final void Function(bool) onChanged;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              Text(
                description,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 10),
        Switch(value: value, onChanged: onChanged),
      ],
    );
  }
}
