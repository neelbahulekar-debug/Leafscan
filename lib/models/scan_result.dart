// lib/models/scan_result.dart

import 'package:hive/hive.dart';

part 'scan_result.g.dart';

@HiveType(typeId: 0)
class ScanResult extends HiveObject {
  @HiveField(0)
  final String disease;

  @HiveField(1)
  final double confidence;

  @HiveField(2)
  final String imagePath;

  @HiveField(3)
  final DateTime timestamp;

  @HiveField(4)
  final String severity;

  ScanResult({
    required this.disease,
    required this.confidence,
    required this.imagePath,
    required this.timestamp,
    required this.severity,
  });
}