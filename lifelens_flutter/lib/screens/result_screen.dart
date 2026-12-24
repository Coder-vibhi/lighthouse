// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../l10n/app_strings.dart';
import '../models/app_language.dart';
import '../models/lifelens_models.dart';
import '../widgets/accessible_components.dart';

class ResultScreen extends StatefulWidget {
  const ResultScreen({
    super.key,
    required this.strings,
    required this.result,
    required this.followUps,
    required this.isAskingFollowUp,
    required this.hasActiveImage,
    required this.isSpeaking,
    required this.isListening,
    required this.onRepeat,
    required this.onSlower,
    required this.onStopSpeech,
    required this.onSpeakText,
    required this.onAskFollowUp,
    required this.onAskByVoice,
    required this.onStopListening,
    required this.onNewScan,
    required this.onReturnHome,
  });

  final AppStrings strings;
  final ScanResult? result;
  final List<FollowUpMessage> followUps;
  final bool isAskingFollowUp;
  final bool hasActiveImage;
  final bool isSpeaking;
  final bool isListening;
  final VoidCallback onRepeat;
  final VoidCallback onSlower;
  final VoidCallback onStopSpeech;
  final void Function(String text) onSpeakText;
  final void Function(String question) onAskFollowUp;
  final VoidCallback onAskByVoice;
  final VoidCallback onStopListening;
  final void Function(ScanMode mode) onNewScan;
  final VoidCallback onReturnHome;

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> {
  final TextEditingController _questionController = TextEditingController();

  @override
  void dispose() {
    _questionController.dispose();
    super.dispose();
  }

  void _submitQuestion() {
    final text = _questionController.text.trim();
    if (text.isEmpty) return;
    _questionController.clear();
    widget.onAskFollowUp(text);
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final res = widget.result;

    final screenTitle = switch (res?.kind) {
      ResultKind.textOcr => widget.strings.resultReadTitle,
      ResultKind.sceneDescription => widget.strings.resultSceneTitle,
      ResultKind.error => widget.strings.resultErrorTitle,
      null => widget.strings.resultReadTitle,
    };

    return Scaffold(
      appBar: LifeLensTopBar(
        title: screenTitle,
        strings: widget.strings,
        isSpeaking: widget.isSpeaking,
        onBack: () {
          widget.onStopSpeech();
          widget.onReturnHome();
        },
        onStopSpeech: widget.onStopSpeech,
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
              children: [
                if (res != null) ...[
                  Align(
                    alignment: Alignment.centerLeft,
                    child: switch (res.kind) {
                      ResultKind.textOcr => StatusPill(
                        label: widget.strings.ocrOnDeviceBadge,
                        icon: Icons.lock,
                        containerColor: scheme.secondaryContainer,
                        contentColor: scheme.onSecondaryContainer,
                        borderColor: scheme.secondary,
                      ),
                      ResultKind.sceneDescription => StatusPill(
                        label: widget.strings.sceneCloudBadge,
                        icon: Icons.cloud_upload,
                        containerColor: scheme.primaryContainer,
                        contentColor: scheme.onPrimaryContainer,
                        borderColor: scheme.primary,
                      ),
                      ResultKind.error => StatusPill(
                        label: widget.strings.resultErrorTitle,
                        icon: Icons.error_outline,
                        containerColor: scheme.errorContainer,
                        contentColor: scheme.onErrorContainer,
                        borderColor: scheme.error,
                      ),
                    },
                  ),
                  const SizedBox(height: 14),
                  Semantics(
                    liveRegion: true,
                    child: Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: scheme.surface,
                        borderRadius: BorderRadius.circular(22),
                        border: Border.all(
                          color: res.kind == ResultKind.error
                              ? scheme.error
                              : scheme.outline,
                          width: 2.5,
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(
                                switch (res.kind) {
                                  ResultKind.textOcr => Icons.document_scanner,
                                  ResultKind.sceneDescription =>
                                    Icons.cloud_upload,
                                  ResultKind.error => Icons.error_outline,
                                },
                                color: res.kind == ResultKind.error
                                    ? scheme.error
                                    : scheme.primary,
                                size: 28,
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  screenTitle,
                                  style: Theme.of(context).textTheme.titleLarge,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          SelectableText(
                            res.text,
                            style: Theme.of(context).textTheme.bodyLarge
                                ?.copyWith(
                                  fontSize: 20,
                                  height: 1.45,
                                ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  AudioControlBar(
                    strings: widget.strings,
                    isSpeaking: widget.isSpeaking,
                    onRepeat: widget.onRepeat,
                    onSlower: widget.onSlower,
                    onStop: widget.onStopSpeech,
                  ),
                  if (res.warningBanner != null) ...[
                    const SizedBox(height: 14),
                    SafetyWarningBanner(text: res.warningBanner!),
                  ],
                ],

                // Follow-up Q&A section
                if (widget.hasActiveImage) ...[
                  const SizedBox(height: 20),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: scheme.surface,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: scheme.outline, width: 1.5),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.question_answer, color: scheme.primary),
                            const SizedBox(width: 8),
                            Text(
                              widget.strings.followUpTitle,
                              style: Theme.of(context).textTheme.titleMedium
                                  ?.copyWith(fontWeight: FontWeight.w700),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(
                          widget.strings.followUpEmptyNote,
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(
                                color: scheme.onSurfaceVariant,
                              ),
                        ),
                        const SizedBox(height: 12),
                        TextField(
                          controller: _questionController,
                          textInputAction: TextInputAction.send,
                          onSubmitted: (_) => _submitQuestion(),
                          decoration: InputDecoration(
                            hintText: widget.strings.followUpHint,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            Expanded(
                              child: ElevatedButton.icon(
                                onPressed: widget.isAskingFollowUp
                                    ? null
                                    : _submitQuestion,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: scheme.primary,
                                  foregroundColor: scheme.onPrimary,
                                  minimumSize: const Size(0, 50),
                                ),
                                icon: widget.isAskingFollowUp
                                    ? const SizedBox(
                                        width: 18,
                                        height: 18,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                        ),
                                      )
                                    : const Icon(Icons.send),
                                label: Text(widget.strings.askButton),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: OutlinedButton.icon(
                                onPressed: widget.isListening
                                    ? widget.onStopListening
                                    : widget.onAskByVoice,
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
                                  minimumSize: const Size(0, 50),
                                ),
                                icon: Icon(
                                  widget.isListening ? Icons.stop : Icons.mic,
                                ),
                                label: Text(
                                  widget.isListening
                                      ? widget.strings.stopListening
                                      : widget.strings.askByVoice,
                                ),
                              ),
                            ),
                          ],
                        ),
                        if (widget.followUps.isNotEmpty) ...[
                          const SizedBox(height: 14),
                          ...widget.followUps.map(
                            (item) => Padding(
                              padding: const EdgeInsets.only(bottom: 10),
                              child: Container(
                                width: double.infinity,
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: scheme.surfaceContainer,
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      item.question,
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelLarge
                                          ?.copyWith(color: scheme.primary),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      item.answer,
                                      style: Theme.of(
                                        context,
                                      ).textTheme.bodyLarge,
                                    ),
                                    Align(
                                      alignment: Alignment.centerRight,
                                      child: IconButton(
                                        onPressed: () =>
                                            widget.onSpeakText(item.answer),
                                        icon: const Icon(Icons.volume_up),
                                        tooltip: widget.strings.repeat,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],

                const SizedBox(height: 18),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () => widget.onNewScan(
                          res?.mode ?? ScanMode.describeScene,
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: scheme.secondary,
                          foregroundColor: scheme.onSecondary,
                          minimumSize: const Size(0, 56),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        icon: const Icon(Icons.camera_alt),
                        label: Text(widget.strings.newScan),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () {
                          widget.onStopSpeech();
                          widget.onReturnHome();
                        },
                        style: OutlinedButton.styleFrom(
                          minimumSize: const Size(0, 56),
                          side: BorderSide(color: scheme.outline, width: 2),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        icon: const Icon(Icons.home),
                        label: Text(widget.strings.back),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
