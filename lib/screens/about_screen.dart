import 'package:flutter/material.dart';
import '../translations.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(Tr.aboutTitle),
        backgroundColor: Colors.green[700],
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // ── App header ───────────────────────────────────────────
            Center(
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.green[50],
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.green[200]!),
                    ),
                    child: Icon(Icons.eco, size: 48, color: Colors.green[700]),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    Tr.appTitle,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.green[800],
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    Tr.aboutVersion,
                    style: TextStyle(fontSize: 13, color: Colors.grey[500]),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),

            // ── Model info ───────────────────────────────────────────
            _buildSection(
              icon: Icons.model_training,
              title: Tr.aboutModelTitle,
              children: [
                _buildRow(Tr.aboutAccuracyLabel, '92.65%'),
                _buildRow(Tr.aboutArchLabel, 'CNN (Convolutional Neural Network)'),
                _buildRow(Tr.aboutDatasetLabel, 'PlantVillage Dataset'),
                _buildRow(Tr.aboutInputLabel, '128 × 128 px (RGB)'),
                _buildRow(Tr.aboutFormatLabel, 'TensorFlow Lite (.tflite)'),
              ],
            ),
            const SizedBox(height: 20),

            // ── Supported crops ──────────────────────────────────────
            _buildSection(
              icon: Icons.grass,
              title: Tr.aboutCropsTitle,
              children: [
                _buildCropTile('🌶️', Tr.aboutCropPepper, '2 ${Tr.aboutClasses}'),
                _buildCropTile('🥔', Tr.aboutCropPotato, '3 ${Tr.aboutClasses}'),
                _buildCropTile('🍅', Tr.aboutCropTomato, '10 ${Tr.aboutClasses}'),
              ],
            ),
            const SizedBox(height: 20),

            // ── Disclaimer ───────────────────────────────────────────
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.amber[50],
                border: Border.all(color: Colors.amber[300]!),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.info_outline, color: Colors.amber[800], size: 18),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      Tr.aboutDisclaimer,
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.amber[900],
                        height: 1.5,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // ── Developer ────────────────────────────────────────────
            _buildSection(
              icon: Icons.person_outline,
              title: Tr.aboutDevTitle,
              children: [
                _buildRow(Tr.aboutDevNameLabel, 'Neel'),
                _buildRow(Tr.aboutCourseLabel, 'ASEP — ENTC Engineering'),
                _buildRow(Tr.aboutCollegeLabel, 'Pune, Maharashtra'),
              ],
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildSection({
    required IconData icon,
    required String title,
    required List<Widget> children,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 18, color: Colors.green[700]),
            const SizedBox(width: 8),
            Text(
              title,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: Colors.green[800],
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: Colors.grey[50],
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Colors.grey[200]!),
          ),
          child: Column(children: children),
        ),
      ],
    );
  }

  Widget _buildRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 130,
            child: Text(
              label,
              style: TextStyle(
                fontSize: 13,
                color: Colors.grey[600],
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCropTile(String emoji, String crop, String classes) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          Text(emoji, style: const TextStyle(fontSize: 18)),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              crop,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Text(
            classes,
            style: TextStyle(fontSize: 12, color: Colors.grey[500]),
          ),
        ],
      ),
    );
  }
}