import 'dart:async';

import 'package:camera/camera.dart';
import 'package:flutter/foundation.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../l10n/app_strings.dart';
import '../models/app_language.dart';
import '../theme/lifelens_colors.dart';
import '../widgets/accessible_components.dart';

class CameraScreen extends StatefulWidget {
  const CameraScreen({
    super.key,
    required this.strings,
    required this.activeScanMode,
    required this.launchMode,
    required this.isSpeaking,
    required this.isListening,
    required this.isLivePaused,
    required this.isLiveAnalyzing,
    required this.liveUsingOfflineOcr,
    required this.liveTranscript,
    required this.pendingConsent,
    required this.nightVisionEnabled,
    required this.torchEnabled,
    required this.onScanModeChanged,
    required this.onCaptureImage,
    required this.onTogglePause,
    required this.onAskLive,
    required this.onStopListening,
    required this.onRepeatLast,
    required this.onToggleNightVision,
    required this.onToggleTorch,
    required this.onOpenSettings,
    required this.onApproveConsent,
    required this.onDeclineConsent,
    required this.onBack,
  });

  final AppStrings strings;
  final ScanMode activeScanMode;
  final CameraLaunchMode launchMode;
  final bool isSpeaking;
  final bool isListening;
  final bool isLivePaused;
  final bool isLiveAnalyzing;
  final bool liveUsingOfflineOcr;
  final String liveTranscript;
  final bool pendingConsent;
  final bool nightVisionEnabled;
  final bool torchEnabled;
  final void Function(ScanMode mode) onScanModeChanged;
  final Future<void> Function(Uint8List bytes) onCaptureImage;
  final VoidCallback onTogglePause;
  final VoidCallback onAskLive;
  final VoidCallback onStopListening;
  final VoidCallback onRepeatLast;
  final void Function(bool enabled) onToggleNightVision;
  final void Function(bool enabled) onToggleTorch;
  final VoidCallback onOpenSettings;
  final void Function(bool rememberChoice) onApproveConsent;
  final VoidCallback onDeclineConsent;
  final VoidCallback onBack;

  @override
  State<CameraScreen> createState() => _CameraScreenState();
}

class _CameraScreenState extends State<CameraScreen> {
  CameraController? _cameraController;
  bool _cameraReady = false;
  String? _cameraUnavailableReason;
  Uint8List? _lastPickedPreview;
  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    unawaited(_initCamera());
  }

  Future<void> _initCamera() async {
    try {
      final cameras = await availableCameras();
      if (cameras.isEmpty) {
        if (mounted) {
          setState(() {
            _cameraUnavailableReason = widget.strings.cameraUnavailableError;
          });
        }
        return;
      }

      final back = cameras.firstWhere(
        (c) => c.lensDirection == CameraLensDirection.back,
        orElse: () => cameras.first,
      );

      final controller = CameraController(
        back,
        ResolutionPreset.medium,
        enableAudio: false,
        imageFormatGroup: ImageFormatGroup.jpeg,
      );
      await controller.initialize();
      if (!mounted) {
        await controller.dispose();
        return;
      }
      setState(() {
        _cameraController = controller;
        _cameraReady = true;
      });
    } catch (e) {
      if (mounted) {
        setState(() {
          _cameraUnavailableReason = widget.strings.cameraUnavailableError;
        });
      }
    }
  }

  @override
  void dispose() {
    unawaited(_cameraController?.dispose());
    super.dispose();
  }

  Future<void> _captureOrPick() async {
    if (_cameraReady && _cameraController != null) {
      try {
        final file = await _cameraController!.takePicture();
        final bytes = await file.readAsBytes();
        if (mounted) {
          setState(() => _lastPickedPreview = bytes);
        }
        await widget.onCaptureImage(bytes);
        return;
      } catch (_) {}
    }

    // Fallback for Web preview or devices without live CameraController
    final picked = await _picker.pickImage(
      source: ImageSource.gallery,
      maxWidth: 960,
      imageQuality: 72,
    );
    if (picked == null) return;
    final bytes = await picked.readAsBytes();
    if (mounted) {
      setState(() => _lastPickedPreview = bytes);
    }
    await widget.onCaptureImage(bytes);
  }

  Future<void> _toggleTorch() async {
    final next = !widget.torchEnabled;
    widget.onToggleTorch(next);
    if (!kIsWeb && _cameraReady && _cameraController != null) {
      try {
        await _cameraController!.setFlashMode(
          next ? FlashMode.torch : FlashMode.off,
        );
      } catch (_) {}
    }
  }

  Widget _applyNightVisionIfEnabled(Widget child) {
    if (!widget.nightVisionEnabled) return child;
    // Balanced gain + shadow offset matrix matching NightVisionEnhancer.kt
    return ColorFiltered(
      colorFilter: const ColorFilter.matrix([
        1.75,
        0,
        0,
        0,
        36,
        0,
        1.85,
        0,
        0,
        42,
        0,
        0,
        1.75,
        0,
        36,
        0,
        0,
        0,
        1,
        0,
      ]),
      child: child,
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isRead = widget.activeScanMode == ScanMode.readText;

    return Stack(
      children: [
        Scaffold(
          appBar: LifeLensTopBar(
            title: isRead
                ? widget.strings.cameraTitleRead
                : widget.strings.cameraTitleScene,
            strings: widget.strings,
            isSpeaking: widget.isSpeaking,
            onBack: widget.onBack,
          ),
          body: SafeArea(
            child: Column(
              children: [
                // Mode switcher + Night Vision + Torch + Settings row
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 6,
                  ),
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        ChoiceChip(
                          label: Text(widget.strings.liveSurroundingsTab),
                          selected: !isRead,
                          onSelected: (_) => widget.onScanModeChanged(
                            ScanMode.describeScene,
                          ),
                        ),
                        const SizedBox(width: 8),
                        ChoiceChip(
                          label: Text(widget.strings.liveTextTab),
                          selected: isRead,
                          onSelected: (_) => widget.onScanModeChanged(
                            ScanMode.readText,
                          ),
                        ),
                        const SizedBox(width: 8),
                        FilterChip(
                          avatar: const Icon(Icons.bedtime, size: 18),
                          label: Text(widget.strings.nightVisionLabel),
                          selected: widget.nightVisionEnabled,
                          onSelected: widget.onToggleNightVision,
                        ),
                        if (!kIsWeb && _cameraReady) ...[
                          const SizedBox(width: 8),
                          FilterChip(
                            avatar: Icon(
                              widget.torchEnabled
                                  ? Icons.flash_on
                                  : Icons.flash_off,
                              size: 18,
                            ),
                            label: Text(widget.strings.lightShort),
                            selected: widget.torchEnabled,
                            onSelected: (_) => _toggleTorch(),
                          ),
                        ],
                        const SizedBox(width: 8),
                        IconButton(
                          onPressed: widget.onOpenSettings,
                          tooltip: widget.strings.settings,
                          icon: const Icon(Icons.settings),
                        ),
                      ],
                    ),
                  ),
                ),

                // Status pills
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    children: [
                      StatusPill(
                        label: widget.isLiveAnalyzing
                            ? widget.strings.liveAnalyzingBadge
                            : widget.isLivePaused
                            ? widget.strings.livePausedBadge
                            : widget.strings.liveWatchingBadge,
                        icon: widget.isLivePaused
                            ? Icons.pause
                            : Icons.visibility,
                        containerColor: widget.isLivePaused
                            ? LifeLensColors.amberAlertContainer
                            : scheme.primaryContainer,
                        contentColor: widget.isLivePaused
                            ? LifeLensColors.amberAlertDark
                            : scheme.onPrimaryContainer,
                        borderColor: widget.isLivePaused
                            ? LifeLensColors.amberAlert
                            : scheme.primary,
                      ),
                      if (widget.nightVisionEnabled)
                        StatusPill(
                          label: widget.strings.nightVisionOnBadge,
                          icon: Icons.bedtime,
                          containerColor: scheme.secondaryContainer,
                          contentColor: scheme.onSecondaryContainer,
                          borderColor: scheme.secondary,
                        ),
                      StatusPill(
                        label: widget.strings.photosNotSavedBadge,
                        icon: Icons.lock,
                        containerColor: scheme.surfaceContainer,
                        contentColor: scheme.onSurface,
                        borderColor: scheme.outline,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),

                // Camera preview or Web fallback
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(22),
                      child: Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: LifeLensColors.charcoalInk,
                          borderRadius: BorderRadius.circular(22),
                          border: Border.all(
                            color: scheme.outline,
                            width: 2,
                          ),
                        ),
                        child: _cameraReady && _cameraController != null
                            ? _applyNightVisionIfEnabled(
                                CameraPreview(_cameraController!),
                              )
                            : _lastPickedPreview != null
                            ? _applyNightVisionIfEnabled(
                                Image.memory(
                                  _lastPickedPreview!,
                                  fit: BoxFit.contain,
                                ),
                              )
                            : Center(
                                child: Padding(
                                  padding: const EdgeInsets.all(24),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      const Icon(
                                        Icons.camera_alt_outlined,
                                        size: 56,
                                        color: LifeLensColors.pureWhite,
                                      ),
                                      const SizedBox(height: 12),
                                      Text(
                                        _cameraUnavailableReason ??
                                            (isRead
                                                ? widget.strings.cameraGuideRead
                                                : widget
                                                      .strings
                                                      .cameraGuideScene),
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyLarge
                                            ?.copyWith(
                                              color: LifeLensColors.pureWhite,
                                            ),
                                        textAlign: TextAlign.center,
                                      ),
                                      const SizedBox(height: 16),
                                      ElevatedButton.icon(
                                        onPressed: _captureOrPick,
                                        icon: const Icon(Icons.photo_library),
                                        label: Text(widget.strings.capture),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                      ),
                    ),
                  ),
                ),

                // Live transcript card
                if (widget.liveTranscript.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(14, 10, 14, 0),
                    child: Semantics(
                      liveRegion: true,
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: scheme.surface,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: scheme.primary, width: 2),
                        ),
                        child: Text(
                          widget.liveTranscript,
                          style: Theme.of(context).textTheme.bodyLarge,
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ),
                  ),

                // Bottom control bar
                Padding(
                  padding: const EdgeInsets.all(14),
                  child: Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: _captureOrPick,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: scheme.primary,
                            foregroundColor: scheme.onPrimary,
                            minimumSize: const Size(0, 56),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                          icon: const Icon(Icons.camera),
                          label: Text(widget.strings.capture),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: widget.isListening
                              ? widget.onStopListening
                              : widget.onAskLive,
                          style: OutlinedButton.styleFrom(
                            foregroundColor: widget.isListening
                                ? scheme.error
                                : scheme.secondary,
                            side: BorderSide(
                              color: widget.isListening
                                  ? scheme.error
                                  : scheme.secondary,
                              width: 2,
                            ),
                            minimumSize: const Size(0, 56),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                          icon: Icon(
                            widget.isListening ? Icons.stop : Icons.mic,
                          ),
                          label: Text(
                            widget.isListening
                                ? widget.strings.stopShort
                                : widget.strings.liveAsk,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      IconButton.filledTonal(
                        onPressed: widget.onRepeatLast,
                        tooltip: widget.strings.repeat,
                        icon: const Icon(Icons.replay),
                        style: IconButton.styleFrom(
                          minimumSize: const Size(52, 56),
                        ),
                      ),
                      const SizedBox(width: 6),
                      IconButton.filledTonal(
                        onPressed: widget.onTogglePause,
                        tooltip: widget.isLivePaused
                            ? widget.strings.liveResume
                            : widget.strings.livePause,
                        icon: Icon(
                          widget.isLivePaused ? Icons.play_arrow : Icons.pause,
                        ),
                        style: IconButton.styleFrom(
                          minimumSize: const Size(52, 56),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        if (widget.pendingConsent)
          Container(
            color: Colors.black54,
            child: CloudConsentDialog(
              strings: widget.strings,
              bodyOverride: widget.strings.liveConsentBody,
              onAllow: widget.onApproveConsent,
              onDecline: widget.onDeclineConsent,
            ),
          ),
      ],
    );
  }
}
