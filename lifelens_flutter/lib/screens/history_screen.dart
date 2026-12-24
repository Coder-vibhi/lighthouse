// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../l10n/app_strings.dart';
import '../models/lifelens_models.dart';
import '../widgets/accessible_components.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({
    super.key,
    required this.strings,
    required this.historyEnabled,
    required this.entries,
    required this.isSpeaking,
    required this.onSpeakEntry,
    required this.onDeleteEntry,
    required this.onClearAll,
    required this.onStopSpeech,
    required this.onBack,
  });

  final AppStrings strings;
  final bool historyEnabled;
  final List<LocalHistoryItem> entries;
  final bool isSpeaking;
  final void Function(String text) onSpeakEntry;
  final void Function(int id) onDeleteEntry;
  final VoidCallback onClearAll;
  final VoidCallback onStopSpeech;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: LifeLensTopBar(
        title: strings.historyTitle,
        strings: strings,
        isSpeaking: isSpeaking,
        onBack: () {
          onStopSpeech();
          onBack();
        },
        onStopSpeech: onStopSpeech,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          child: Column(
            children: [
              if (!historyEnabled) ...[
                SafetyWarningBanner(text: strings.historyOffNotice),
                const SizedBox(height: 12),
              ],
              if (entries.isEmpty)
                Expanded(
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.history,
                          size: 64,
                          color: scheme.onSurfaceVariant,
                        ),
                        const SizedBox(height: 14),
                        Text(
                          strings.historyEmptyTitle,
                          style: Theme.of(context).textTheme.headlineSmall,
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          strings.historyEmptyBody,
                          style: Theme.of(context).textTheme.bodyLarge
                              ?.copyWith(
                                color: scheme.onSurfaceVariant,
                              ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                )
              else ...[
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: onClearAll,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: scheme.error,
                      side: BorderSide(color: scheme.error, width: 2),
                      minimumSize: const Size(0, 50),
                    ),
                    icon: const Icon(Icons.delete_forever),
                    label: Text(strings.clearHistory),
                  ),
                ),
                const SizedBox(height: 12),
                Expanded(
                  child: ListView.separated(
                    itemCount: entries.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final entry = entries[index];
                      final isRead = entry.mode == 'READ_TEXT';
                      final localTime = entry.createdAt.toLocal();
                      final dateText =
                          '${localTime.year}-${localTime.month.toString().padLeft(2, '0')}-${localTime.day.toString().padLeft(2, '0')} '
                          '${localTime.hour.toString().padLeft(2, '0')}:${localTime.minute.toString().padLeft(2, '0')}';

                      return Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: scheme.surface,
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(
                            color: scheme.outlineVariant,
                            width: 1.5,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                StatusPill(
                                  label: isRead
                                      ? strings.readText
                                      : strings.describeScene,
                                  icon: isRead
                                      ? Icons.document_scanner
                                      : Icons.visibility,
                                  containerColor: scheme.surfaceContainer,
                                  contentColor: scheme.onSurface,
                                  borderColor: scheme.outline,
                                ),
                                Text(
                                  dateText,
                                  style: Theme.of(context).textTheme.labelMedium
                                      ?.copyWith(
                                        color: scheme.onSurfaceVariant,
                                      ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Text(
                              entry.text,
                              style: Theme.of(context).textTheme.bodyLarge
                                  ?.copyWith(
                                    fontWeight: FontWeight.w500,
                                  ),
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                IconButton(
                                  onPressed: () => onSpeakEntry(entry.text),
                                  tooltip: strings.repeat,
                                  icon: Icon(
                                    Icons.volume_up,
                                    color: scheme.primary,
                                  ),
                                ),
                                if (entry.id != null)
                                  IconButton(
                                    onPressed: () => onDeleteEntry(entry.id!),
                                    tooltip: strings.deleteEntry,
                                    icon: Icon(
                                      Icons.delete,
                                      color: scheme.error,
                                    ),
                                  ),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
