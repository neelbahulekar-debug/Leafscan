// lib/screens/history_screen.dart

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:share_plus/share_plus.dart';
import '../models/scan_result.dart';
import '../translations.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  /// Builds share payload for a history item and triggers share sheet.
  Future<void> _shareHistoryItem(ScanResult r) async {
    final imageFile = File(r.imagePath);
    final treatment =
        Tr.treatments[r.disease] ?? Tr.noTreatment;
    final isHealthy = r.disease.toLowerCase().contains('healthy');
    final confidenceStr = '${(r.confidence * 100).toStringAsFixed(1)}%';
    final diseaseName =
        r.disease.replaceAll('___', ' - ').replaceAll('_', ' ');

    final shareText = '''
🌿 Plant Disease Detector

🔍 ${Tr.detectionResult}: $diseaseName
📊 ${Tr.confidence}: $confidenceStr
🔴 ${Tr.severity}: ${r.severity}

💊 ${isHealthy ? Tr.healthyStatus : Tr.treatmentTitle}:
$treatment

— Scanned with Plant Disease Detector App
''';

    if (imageFile.existsSync()) {
      await Share.shareXFiles(
        [XFile(r.imagePath)],
        text: shareText,
      );
    } else {
      // Image missing — share text only
      await Share.share(shareText);
    }
  }

  @override
  Widget build(BuildContext context) {
    final box = Hive.box<ScanResult>('scan_history');

    return Scaffold(
      appBar: AppBar(
        title: Text(Tr.historyTitle),
        backgroundColor: Colors.green[700],
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_forever, color: Colors.red),
            tooltip: 'Clear all',
            onPressed: () async {
              final confirm = await showDialog<bool>(
                context: context,
                builder: (_) => AlertDialog(
                  title: Text(Tr.historyClearTitle),
                  content: Text(Tr.historyClearMsg),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context, false),
                      child: Text(Tr.cancel),
                    ),
                    TextButton(
                      onPressed: () => Navigator.pop(context, true),
                      child: Text(
                        Tr.clear,
                        style: const TextStyle(color: Colors.red),
                      ),
                    ),
                  ],
                ),
              );
              if (confirm == true) await box.clear();
            },
          ),
        ],
      ),
      body: ValueListenableBuilder(
        valueListenable: box.listenable(),
        builder: (context, Box<ScanResult> box, _) {
          if (box.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.history, size: 64, color: Colors.grey[300]),
                  const SizedBox(height: 12),
                  Text(
                    Tr.historyEmpty,
                    style: TextStyle(color: Colors.grey[500], fontSize: 16),
                  ),
                ],
              ),
            );
          }

          final items = box.values.toList().reversed.toList();

          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: items.length,
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemBuilder: (_, i) {
              final r = items[i];
              final imageFile = File(r.imagePath);
              final imageExists = imageFile.existsSync();

              return Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey[200]!),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.04),
                      blurRadius: 6,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    // Thumbnail
                    ClipRRect(
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(12),
                        bottomLeft: Radius.circular(12),
                      ),
                      child: imageExists
                          ? Image.file(
                              imageFile,
                              width: 80,
                              height: 80,
                              fit: BoxFit.cover,
                            )
                          : Container(
                              width: 80,
                              height: 80,
                              color: Colors.grey[100],
                              child: Icon(Icons.image_not_supported,
                                  color: Colors.grey[400]),
                            ),
                    ),
                    const SizedBox(width: 12),

                    // Info
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              r.disease
                                  .replaceAll('___', ' - ')
                                  .replaceAll('_', ' '),
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 13,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${_formatDate(r.timestamp)} · ${(r.confidence * 100).toStringAsFixed(1)}%',
                              style: TextStyle(
                                  color: Colors.grey[600], fontSize: 12),
                            ),
                            const SizedBox(height: 4),
                            _SeverityChip(severity: r.severity),
                          ],
                        ),
                      ),
                    ),

                    // ── Share icon ────────────────────────────────────
                    IconButton(
                      icon: Icon(
                        Icons.share,
                        color: Colors.green[700],
                        size: 20,
                      ),
                      tooltip: Tr.shareResult,
                      onPressed: () => _shareHistoryItem(r),
                    ),
                    // ─────────────────────────────────────────────────
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }

  String _formatDate(DateTime dt) {
    final now = DateTime.now();
    final diff = now.difference(dt);
    if (diff.inDays == 0) return 'Today';
    if (diff.inDays == 1) return 'Yesterday';
    return '${dt.day}/${dt.month}/${dt.year}';
  }
}

class _SeverityChip extends StatelessWidget {
  final String severity;
  const _SeverityChip({required this.severity});

  @override
  Widget build(BuildContext context) {
    Color color;
    if (severity == Tr.severityHigh) {
      color = Colors.red[700]!;
    } else if (severity == Tr.severityModerate) {
      color = Colors.orange[700]!;
    } else {
      color = Colors.yellow[800]!;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color),
      ),
      child: Text(
        severity,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: color,
        ),
      ),
    );
  }
}