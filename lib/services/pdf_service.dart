import 'dart:io';
import 'package:flutter/services.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:path_provider/path_provider.dart';
import 'package:intl/intl.dart';

class PdfService {
  static Future<File> generateReport({
    required String diseaseName,
    required String confidence,
    required String severity,
    required String treatment,
    required String imagePath,
    required bool isHealthy,
  }) async {
    final pdf = pw.Document();

    // Load the scanned image
    final imageFile = File(imagePath);
    final imageBytes = await imageFile.readAsBytes();
    final scanImage = pw.MemoryImage(imageBytes);

    // Load app icon for header
    final iconBytes =
        await rootBundle.load('assets/images/app_icon.png').catchError((_) async {
      // If no custom icon exists, just skip it
      return ByteData(0);
    });

    final now = DateTime.now();
    final dateStr = DateFormat('dd MMM yyyy, hh:mm a').format(now);
    final fileDate = DateFormat('yyyyMMdd_HHmm').format(now);

    // Colours
    const headerGreen = PdfColor.fromInt(0xFF2E7D32);
    const lightGreen = PdfColor.fromInt(0xFFE8F5E9);
    const orange = PdfColor.fromInt(0xFFE65100);
    const lightOrange = PdfColor.fromInt(0xFFFFF3E0);
    const grey = PdfColor.fromInt(0xFF616161);
    const lightGrey = PdfColor.fromInt(0xFFF5F5F5);
    const red = PdfColor.fromInt(0xFFC62828);

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(32),
        build: (pw.Context context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              // ── Header ─────────────────────────────────────────────────
              pw.Container(
                width: double.infinity,
                padding: const pw.EdgeInsets.symmetric(
                    horizontal: 20, vertical: 14),
                decoration: pw.BoxDecoration(
                  color: headerGreen,
                  borderRadius: pw.BorderRadius.circular(10),
                ),
                child: pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                  children: [
                    pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        pw.Text(
                          'LeafScan',
                          style: pw.TextStyle(
                            fontSize: 22,
                            fontWeight: pw.FontWeight.bold,
                            color: PdfColors.white,
                          ),
                        ),
                        pw.SizedBox(height: 2),
                        pw.Text(
                          'Plant Disease Detection Report',
                          style: const pw.TextStyle(
                            fontSize: 11,
                            color: PdfColors.white,
                          ),
                        ),
                      ],
                    ),
                    pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.end,
                      children: [
                        pw.Text(
                          dateStr,
                          style: const pw.TextStyle(
                            fontSize: 10,
                            color: PdfColors.white,
                          ),
                        ),
                        pw.SizedBox(height: 2),
                        pw.Text(
                          'ASEP Project 2026',
                          style: const pw.TextStyle(
                            fontSize: 9,
                            color: PdfColors.white,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              pw.SizedBox(height: 20),

              // ── Two column layout: image + result ──────────────────────
              pw.Row(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  // Left: scanned image
                  pw.Container(
                    width: 180,
                    height: 180,
                    decoration: pw.BoxDecoration(
                      borderRadius: pw.BorderRadius.circular(8),
                      border: pw.Border.all(
                          color: PdfColors.grey300, width: 1),
                    ),
                    child: pw.ClipRRect(
                      horizontalRadius: 8,
                      verticalRadius: 8,
                      child: pw.Image(scanImage, fit: pw.BoxFit.cover),
                    ),
                  ),

                  pw.SizedBox(width: 20),

                  // Right: diagnosis info
                  pw.Expanded(
                    child: pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        // Status badge
                        pw.Container(
                          padding: const pw.EdgeInsets.symmetric(
                              horizontal: 10, vertical: 4),
                          decoration: pw.BoxDecoration(
                            color:
                                isHealthy ? lightGreen : lightOrange,
                            borderRadius: pw.BorderRadius.circular(20),
                            border: pw.Border.all(
                              color: isHealthy ? headerGreen : orange,
                              width: 0.5,
                            ),
                          ),
                          child: pw.Text(
                            isHealthy ? 'HEALTHY' : 'DISEASE DETECTED',
                            style: pw.TextStyle(
                              fontSize: 9,
                              fontWeight: pw.FontWeight.bold,
                              color: isHealthy ? headerGreen : orange,
                            ),
                          ),
                        ),

                        pw.SizedBox(height: 10),

                        // Disease name
                        pw.Text(
                          diseaseName,
                          style: pw.TextStyle(
                            fontSize: 15,
                            fontWeight: pw.FontWeight.bold,
                            color: PdfColors.grey900,
                          ),
                        ),

                        pw.SizedBox(height: 12),

                        // Confidence row
                        _infoRow('Confidence', confidence, grey),
                        pw.SizedBox(height: 6),

                        // Severity row (only for diseases)
                        if (!isHealthy && severity.isNotEmpty)
                          _infoRow('Severity', severity, grey),

                        pw.SizedBox(height: 12),

                        // Confidence bar
                        pw.Text(
                          'Confidence Level',
                          style: const pw.TextStyle(
                              fontSize: 9, color: grey),
                        ),
                        pw.SizedBox(height: 4),
                        pw.Stack(
                          children: [
                            pw.Container(
                              height: 8,
                              width: double.infinity,
                              decoration: pw.BoxDecoration(
                                color: PdfColors.grey200,
                                borderRadius:
                                    pw.BorderRadius.circular(4),
                              ),
                            ),
                            pw.Container(
                              height: 8,
                              width: (double.tryParse(confidence
                                              .replaceAll('%', '')) ??
                                          0) /
                                      100 *
                                      200,
                              decoration: pw.BoxDecoration(
                                color: isHealthy
                                    ? headerGreen
                                    : orange,
                                borderRadius:
                                    pw.BorderRadius.circular(4),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              pw.SizedBox(height: 20),

              // ── Treatment section ──────────────────────────────────────
              pw.Container(
                width: double.infinity,
                padding: const pw.EdgeInsets.all(16),
                decoration: pw.BoxDecoration(
                  color: isHealthy ? lightGreen : lightOrange,
                  borderRadius: pw.BorderRadius.circular(8),
                  border: pw.Border.all(
                    color: isHealthy
                        ? PdfColor.fromInt(0xFFA5D6A7)
                        : PdfColor.fromInt(0xFFFFCC80),
                    width: 0.5,
                  ),
                ),
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text(
                      isHealthy
                          ? 'Plant Status & Care'
                          : 'Treatment Recommendation',
                      style: pw.TextStyle(
                        fontSize: 12,
                        fontWeight: pw.FontWeight.bold,
                        color: isHealthy ? headerGreen : orange,
                      ),
                    ),
                    pw.SizedBox(height: 8),
                    pw.Text(
                      treatment,
                      style: pw.TextStyle(
                        fontSize: 10,
                        lineSpacing: 4,
                        color: PdfColors.grey800,
                      ),
                    ),
                  ],
                ),
              ),

              pw.SizedBox(height: 16),

              // ── Disclaimer ─────────────────────────────────────────────
              pw.Container(
                width: double.infinity,
                padding: const pw.EdgeInsets.all(10),
                decoration: pw.BoxDecoration(
                  color: lightGrey,
                  borderRadius: pw.BorderRadius.circular(6),
                  border: pw.Border.all(
                      color: PdfColors.grey300, width: 0.5),
                ),
                child: pw.Text(
                  'DISCLAIMER: This report is generated by an AI model (92.65% accuracy on PlantVillage dataset). '
                  'Real-world accuracy may vary. Always verify results with a local agronomist or '
                  'Krishi Vigyan Kendra (KVK) before applying any treatment.',
                  style: const pw.TextStyle(
                    fontSize: 8,
                    color: grey,
                  ),
                ),
              ),

              pw.Spacer(),

              // ── Footer ─────────────────────────────────────────────────
              pw.Divider(color: PdfColors.grey300),
              pw.SizedBox(height: 6),
              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Text(
                    'Generated by LeafScan — ASEP Project 2026',
                    style: const pw.TextStyle(
                        fontSize: 8, color: grey),
                  ),
                  pw.Text(
                    'Page 1 of 1',
                    style: const pw.TextStyle(
                        fontSize: 8, color: grey),
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );

    // Save to temp directory
    final dir = await getTemporaryDirectory();
    final file = File(
        '${dir.path}/LeafScan_Report_$fileDate.pdf');
    await file.writeAsBytes(await pdf.save());
    return file;
  }

  static pw.Widget _infoRow(
      String label, String value, PdfColor labelColor) {
    return pw.Row(
      children: [
        pw.Text(
          '$label: ',
          style: pw.TextStyle(
            fontSize: 10,
            color: labelColor,
          ),
        ),
        pw.Text(
          value,
          style: pw.TextStyle(
            fontSize: 10,
            fontWeight: pw.FontWeight.bold,
            color: PdfColors.grey900,
          ),
        ),
      ],
    );
  }
}