// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../l10n/app_strings.dart';
import '../theme/lifelens_colors.dart';

/// Preserves the exact Home screen layout from the original Kotlin app:
/// - Top: centered horizontally elongated rounded rectangle with the app name.
/// - Middle: 2x2 grid of four equal square colorful jewel-and-pastel tiles.
/// - Bottom: full-width "Voice Commands" horizontal section with clear border.
class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.strings,
    required this.isListening,
    required this.onStartCamera,
    required this.onReadText,
    required this.onDescribeScene,
    required this.onOpenSettings,
    required this.onVoiceCommandsClick,
  });

  final AppStrings strings;
  final bool isListening;
  final VoidCallback onStartCamera;
  final VoidCallback onReadText;
  final VoidCallback onDescribeScene;
  final VoidCallback onOpenSettings;
  final VoidCallback onVoiceCommandsClick;

  @override
  Widget build(BuildContext context) {
    const double outlineStroke = 3.0;
    final bottomDividerColor = isListening
        ? LifeLensColors.crimsonAlertDark
        : LifeLensColors.royalNavyDark;
    final bottomBgColor = isListening
        ? LifeLensColors.crimsonAlert
        : LifeLensColors.royalNavy;
    final bottomLabel = isListening
        ? strings.voiceListening
        : strings.voiceCommandsSectionLabel;

    return Scaffold(
      backgroundColor: LifeLensColors.cleanLightBg,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            // Top: Centered horizontally elongated rounded rectangle
            Padding(
              padding: const EdgeInsets.only(top: 28, bottom: 12),
              child: Center(
                child: Semantics(
                  header: true,
                  child: FractionallySizedBox(
                    widthFactor: 0.84,
                    child: Container(
                      constraints: const BoxConstraints(minHeight: 66),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 14,
                      ),
                      decoration: BoxDecoration(
                        color: LifeLensColors.pureWhite,
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(
                          color: LifeLensColors.royalNavy,
                          width: outlineStroke,
                        ),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        strings.appName,
                        style: Theme.of(context).textTheme.headlineMedium
                            ?.copyWith(
                              fontWeight: FontWeight.w700,
                              color: LifeLensColors.royalNavyDark,
                            ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ),
              ),
            ),

            // Middle: 2x2 grid of four equal square boxes
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 16,
                ),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final gap = constraints.maxWidth >= 520 ? 24.0 : 18.0;
                    final maxByWidth = (constraints.maxWidth - gap) / 2;
                    final maxByHeight = (constraints.maxHeight - gap) / 2;
                    final squareSize =
                        (maxByWidth < maxByHeight ? maxByWidth : maxByHeight)
                            .clamp(108.0, 260.0);
                    final iconSize = (squareSize * 0.28).clamp(32.0, 56.0);

                    return Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              _HomeSquareTile(
                                title: strings.startCamera,
                                semanticLabel:
                                    '${strings.startCamera}. ${strings.startCameraDesc}',
                                icon: Icons.camera_alt_outlined,
                                size: squareSize,
                                iconSize: iconSize,
                                strokeWidth: outlineStroke,
                                surfaceColor: LifeLensColors.royalNavyContainer,
                                outlineColor: LifeLensColors.royalNavy,
                                contentColor: LifeLensColors.royalNavyDark,
                                onTap: onStartCamera,
                              ),
                              SizedBox(width: gap),
                              _HomeSquareTile(
                                title: strings.readText,
                                semanticLabel:
                                    '${strings.readText}. ${strings.readTextDesc}',
                                icon: Icons.document_scanner_outlined,
                                size: squareSize,
                                iconSize: iconSize,
                                strokeWidth: outlineStroke,
                                surfaceColor: LifeLensColors.deepTealContainer,
                                outlineColor: LifeLensColors.deepTeal,
                                contentColor: LifeLensColors.deepTealDark,
                                onTap: onReadText,
                              ),
                            ],
                          ),
                          SizedBox(height: gap),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              _HomeSquareTile(
                                title: strings.describeScene,
                                semanticLabel:
                                    '${strings.describeScene}. ${strings.describeSceneDesc}',
                                icon: Icons.visibility_outlined,
                                size: squareSize,
                                iconSize: iconSize,
                                strokeWidth: outlineStroke,
                                surfaceColor: LifeLensColors.indigoContainer,
                                outlineColor: LifeLensColors.indigoAccent,
                                contentColor: LifeLensColors.indigoDark,
                                onTap: onDescribeScene,
                              ),
                              SizedBox(width: gap),
                              _HomeSquareTile(
                                title: strings.settings,
                                semanticLabel: strings.settings,
                                icon: Icons.settings_outlined,
                                size: squareSize,
                                iconSize: iconSize,
                                strokeWidth: outlineStroke,
                                surfaceColor:
                                    LifeLensColors.terracottaContainer,
                                outlineColor: LifeLensColors.terracottaAccent,
                                contentColor: LifeLensColors.terracottaDark,
                                onTap: onOpenSettings,
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),

            // Bottom: Full-width Voice Commands section
            Container(
              height: 3.5,
              width: double.infinity,
              color: bottomDividerColor,
            ),
            Semantics(
              button: true,
              label: isListening
                  ? '${strings.voiceListening}. ${strings.stopListening}'
                  : strings.voiceCommandsSectionLabel,
              child: Material(
                color: bottomBgColor,
                child: InkWell(
                  onTap: onVoiceCommandsClick,
                  child: SafeArea(
                    top: false,
                    child: Container(
                      width: double.infinity,
                      constraints: const BoxConstraints(minHeight: 76),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 18,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          if (isListening) ...[
                            const Icon(
                              Icons.mic_none,
                              color: LifeLensColors.pureWhite,
                              size: 26,
                            ),
                            const SizedBox(width: 12),
                          ],
                          Flexible(
                            child: Text(
                              bottomLabel,
                              style: Theme.of(context).textTheme.headlineSmall
                                  ?.copyWith(
                                    fontSize: 24,
                                    fontWeight: FontWeight.w500,
                                    color: LifeLensColors.pureWhite,
                                  ),
                              textAlign: TextAlign.center,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HomeSquareTile extends StatelessWidget {
  const _HomeSquareTile({
    required this.title,
    required this.semanticLabel,
    required this.icon,
    required this.size,
    required this.iconSize,
    required this.strokeWidth,
    required this.surfaceColor,
    required this.outlineColor,
    required this.contentColor,
    required this.onTap,
  });

  final String title;
  final String semanticLabel;
  final IconData icon;
  final double size;
  final double iconSize;
  final double strokeWidth;
  final Color surfaceColor;
  final Color outlineColor;
  final Color contentColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: semanticLabel,
      child: Material(
        color: surfaceColor,
        child: InkWell(
          onTap: onTap,
          child: Container(
            width: size,
            height: size,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              border: Border.all(color: outlineColor, width: strokeWidth),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, size: iconSize, color: outlineColor),
                const SizedBox(height: 12),
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: contentColor,
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
