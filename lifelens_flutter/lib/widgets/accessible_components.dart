// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../l10n/app_strings.dart';
import '../theme/lifelens_colors.dart';

class LifeLensTopBar extends StatelessWidget implements PreferredSizeWidget {
  const LifeLensTopBar({
    super.key,
    required this.title,
    required this.strings,
    required this.isSpeaking,
    this.onBack,
    this.onStopSpeech,
  });

  final String title;
  final AppStrings strings;
  final bool isSpeaking;
  final VoidCallback? onBack;
  final VoidCallback? onStopSpeech;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return AppBar(
      backgroundColor: scheme.surface,
      foregroundColor: scheme.onSurface,
      elevation: 0,
      leading: onBack != null
          ? IconButton(
              onPressed: onBack,
              tooltip: strings.back,
              icon: const Icon(Icons.arrow_back, size: 28),
            )
          : null,
      title: Semantics(
        header: true,
        child: Text(
          title,
          style: Theme.of(context).textTheme.titleLarge,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
      actions: [
        if (isSpeaking && onStopSpeech != null)
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: OutlinedButton.icon(
              onPressed: onStopSpeech,
              style: OutlinedButton.styleFrom(
                backgroundColor: scheme.errorContainer,
                foregroundColor: scheme.onErrorContainer,
                side: BorderSide(color: scheme.error, width: 2),
                minimumSize: const Size(48, 44),
              ),
              icon: const Icon(Icons.stop, size: 20),
              label: Text(
                strings.stopSpeech,
                style: Theme.of(context).textTheme.labelMedium,
              ),
            ),
          ),
      ],
    );
  }
}

class StatusPill extends StatelessWidget {
  const StatusPill({
    super.key,
    required this.label,
    required this.icon,
    required this.containerColor,
    required this.contentColor,
    required this.borderColor,
  });

  final String label;
  final IconData icon;
  final Color containerColor;
  final Color contentColor;
  final Color borderColor;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      container: true,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
        decoration: BoxDecoration(
          color: containerColor,
          borderRadius: BorderRadius.circular(50),
          border: Border.all(color: borderColor, width: 1.5),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 18, color: contentColor),
            const SizedBox(width: 6),
            Flexible(
              child: Text(
                label,
                style: Theme.of(
                  context,
                ).textTheme.labelMedium?.copyWith(color: contentColor),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class AudioControlBar extends StatelessWidget {
  const AudioControlBar({
    super.key,
    required this.strings,
    required this.isSpeaking,
    required this.onRepeat,
    required this.onSlower,
    required this.onStop,
  });

  final AppStrings strings;
  final bool isSpeaking;
  final VoidCallback onRepeat;
  final VoidCallback onSlower;
  final VoidCallback onStop;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (isSpeaking) ...[
          Semantics(
            liveRegion: true,
            child: StatusPill(
              label: strings.speakingNow,
              icon: Icons.volume_up,
              containerColor: scheme.primaryContainer,
              contentColor: scheme.onPrimaryContainer,
              borderColor: scheme.primary,
            ),
          ),
          const SizedBox(height: 8),
        ],
        Row(
          children: [
            Expanded(
              child: ElevatedButton.icon(
                onPressed: onRepeat,
                style: ElevatedButton.styleFrom(
                  backgroundColor: scheme.primary,
                  foregroundColor: scheme.onPrimary,
                  minimumSize: const Size(0, 56),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                icon: const Icon(Icons.replay, size: 22),
                label: Text(strings.repeat, maxLines: 1),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: OutlinedButton.icon(
                onPressed: onSlower,
                style: OutlinedButton.styleFrom(
                  backgroundColor: scheme.secondaryContainer,
                  foregroundColor: scheme.onSecondaryContainer,
                  side: BorderSide(color: scheme.secondary, width: 2),
                  minimumSize: const Size(0, 56),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                icon: const Icon(Icons.slow_motion_video, size: 22),
                label: Text(strings.slower, maxLines: 1),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: OutlinedButton.icon(
                onPressed: onStop,
                style: OutlinedButton.styleFrom(
                  backgroundColor: scheme.errorContainer,
                  foregroundColor: scheme.onErrorContainer,
                  side: BorderSide(color: scheme.error, width: 2),
                  minimumSize: const Size(0, 56),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                icon: const Icon(Icons.stop, size: 22),
                label: Text(strings.stopShort, maxLines: 1),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class CloudConsentDialog extends StatefulWidget {
  const CloudConsentDialog({
    super.key,
    required this.strings,
    required this.onAllow,
    required this.onDecline,
    this.bodyOverride,
  });

  final AppStrings strings;
  final void Function(bool rememberChoice) onAllow;
  final VoidCallback onDecline;
  final String? bodyOverride;

  @override
  State<CloudConsentDialog> createState() => _CloudConsentDialogState();
}

class _CloudConsentDialogState extends State<CloudConsentDialog> {
  bool _rememberChoice = true;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return AlertDialog(
      icon: Icon(Icons.cloud_upload, size: 36, color: scheme.primary),
      title: Text(
        widget.strings.consentTitle,
        style: Theme.of(context).textTheme.headlineSmall,
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            widget.bodyOverride ?? widget.strings.consentBody,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: 12),
          InkWell(
            onTap: () => setState(() => _rememberChoice = !_rememberChoice),
            borderRadius: BorderRadius.circular(12),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
              decoration: BoxDecoration(
                color: LifeLensColors.softSurface,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: scheme.outlineVariant),
              ),
              child: Row(
                children: [
                  Checkbox(
                    value: _rememberChoice,
                    onChanged: (v) =>
                        setState(() => _rememberChoice = v ?? true),
                  ),
                  Expanded(
                    child: Text(
                      widget.strings.consentRemember,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      actions: [
        OutlinedButton(
          onPressed: widget.onDecline,
          style: OutlinedButton.styleFrom(
            minimumSize: const Size(80, 48),
            side: BorderSide(color: scheme.outline, width: 2),
          ),
          child: Text(widget.strings.consentDecline),
        ),
        ElevatedButton.icon(
          onPressed: () => widget.onAllow(_rememberChoice),
          style: ElevatedButton.styleFrom(
            minimumSize: const Size(100, 48),
            backgroundColor: scheme.primary,
            foregroundColor: scheme.onPrimary,
          ),
          icon: const Icon(Icons.check_circle, size: 20),
          label: Text(widget.strings.consentAllow),
        ),
      ],
    );
  }
}

class SafetyWarningBanner extends StatelessWidget {
  const SafetyWarningBanner({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Semantics(
      liveRegion: true,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: scheme.tertiaryContainer,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: scheme.tertiary, width: 2),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.warning, color: scheme.tertiary, size: 24),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                text,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: scheme.onTertiaryContainer,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
