import 'dart:io';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:tflite_flutter/tflite_flutter.dart';
import 'package:image/image.dart' as img;
import 'package:share_plus/share_plus.dart';
import 'translations.dart';
import 'widgets/offline_banner.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'models/scan_result.dart';
import 'package:path_provider/path_provider.dart';
import 'screens/history_screen.dart';
import 'screens/about_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(ScanResultAdapter());
  await Hive.openBox<ScanResult>('scan_history');
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LeafScan',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Interpreter? _interpreter;
  List<String> _classNames = [];
  File? _selectedImage;

  // Top prediction
  String _result = '';
  String _confidence = '';
  String _rawClassName = '';

  // Second prediction
  String _secondResult = '';
  String _secondConfidence = '';

  // Uncertainty flag — true when top confidence < 80%
  bool _isUncertain = false;

  bool _isLoading = false;
  bool _modelLoaded = false;
  AppLanguage _language = AppLanguage.en;

  @override
  void initState() {
    super.initState();
    _loadModel();
  }

  // ── Language toggle ────────────────────────────────────────────────────────

  void _toggleLanguage() {
    setState(() {
      if (_language == AppLanguage.en) {
        _language = AppLanguage.mr;
      } else if (_language == AppLanguage.mr) {
        _language = AppLanguage.hi;
      } else {
        _language = AppLanguage.en;
      }
      Tr.lang = _language;
    });
  }

  // ── Model loading ──────────────────────────────────────────────────────────

  Future<void> _loadModel() async {
    try {
      final String classJsonString =
          await rootBundle.loadString('assets/class_names.json');
      final decoded = json.decode(classJsonString);
      if (decoded is List) {
        _classNames = decoded.map((e) => e.toString()).toList();
      } else if (decoded is Map) {
        final map = Map<String, dynamic>.from(decoded);
        final sortedKeys = map.keys.toList()
          ..sort((a, b) => int.parse(a).compareTo(int.parse(b)));
        _classNames = sortedKeys.map((k) => map[k].toString()).toList();
      }

      _interpreter =
          await Interpreter.fromAsset('assets/plant_disease_model.tflite');

      setState(() => _modelLoaded = true);
      print('Model loaded! Classes: ${_classNames.length}');
    } catch (e) {
      print('Error loading model: $e');
      setState(() => _result = 'Error loading model: $e');
    }
  }

  // ── Image picking ──────────────────────────────────────────────────────────

  Future<void> _pickImage(ImageSource source) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: source);

    if (pickedFile != null) {
      final appDir = await getApplicationDocumentsDirectory();
      final fileName = '${DateTime.now().millisecondsSinceEpoch}.jpg';
      final savedImage =
          await File(pickedFile.path).copy('${appDir.path}/$fileName');

      setState(() {
        _selectedImage = savedImage;
        _result = '';
        _confidence = '';
        _rawClassName = '';
        _secondResult = '';
        _secondConfidence = '';
        _isUncertain = false;
      });
      await _runInference();
    }
  }

  // ── TFLite inference ───────────────────────────────────────────────────────

  Future<void> _runInference() async {
    if (_interpreter == null || _selectedImage == null) return;

    setState(() => _isLoading = true);

    try {
      final imageBytes = await _selectedImage!.readAsBytes();
      img.Image? image = img.decodeImage(imageBytes);
      if (image == null) throw Exception('Could not decode image');

      print('Input shape: ${_interpreter!.getInputTensor(0).shape}');
      print('Output shape: ${_interpreter!.getOutputTensor(0).shape}');

      img.Image resized = img.copyResize(image, width: 128, height: 128);

      var input = List.generate(
        1,
        (_) => List.generate(
          128,
          (y) => List.generate(
            128,
            (x) {
              final pixel = resized.getPixel(x, y);
              return [
                pixel.r / 255.0,
                pixel.g / 255.0,
                pixel.b / 255.0,
              ];
            },
          ),
        ),
      );

      var output =
          List.generate(1, (_) => List.filled(_classNames.length, 0.0));

      _interpreter!.run(input, output);

      List<double> scores = List<double>.from(output[0]);

      // Sort indices by score descending — gives us Top-N easily
      List<int> sortedIndices = List.generate(scores.length, (i) => i)
        ..sort((a, b) => scores[b].compareTo(scores[a]));

      final topIndex = sortedIndices[0];
      final secondIndex = sortedIndices[1];
      final topScore = scores[topIndex];
      final secondScore = scores[secondIndex];

      setState(() {
        // Top prediction
        _rawClassName = _classNames[topIndex];
        _result =
            _rawClassName.replaceAll('___', ' - ').replaceAll('_', ' ');
        _confidence = '${(topScore * 100).toStringAsFixed(1)}%';

        // Second prediction
        _secondResult = _classNames[secondIndex]
            .replaceAll('___', ' - ')
            .replaceAll('_', ' ');
        _secondConfidence = '${(secondScore * 100).toStringAsFixed(1)}%';

        // Flag uncertain results (below 80%)
        _isUncertain = topScore < 0.80;

        _isLoading = false;
      });

      print('DEBUG rawClassName: "$_rawClassName"');
      print('DEBUG key exists: ${Tr.treatments.containsKey(_rawClassName)}');
      print(
          'DEBUG top: $_result ($_confidence) | second: $_secondResult ($_secondConfidence) | uncertain: $_isUncertain');

      // Save to Hive history
      final severityLabel = _getSeverityLabel(topScore * 100);
      final box = Hive.box<ScanResult>('scan_history');
      box.add(ScanResult(
        disease: _classNames[topIndex],
        confidence: topScore,
        imagePath: _selectedImage!.path,
        timestamp: DateTime.now(),
        severity: severityLabel,
      ));
    } catch (e) {
      print('Inference error: $e');
      setState(() {
        _result = 'Error: $e';
        _isLoading = false;
      });
    }
  }

  // ── Share ──────────────────────────────────────────────────────────────────

  Future<void> _shareResult() async {
    if (_selectedImage == null || _result.isEmpty) return;

    final treatment = Tr.treatments[_rawClassName] ?? Tr.noTreatment;
    final severityLine = _severity.isNotEmpty
        ? '\n🔴 ${Tr.severity}: ${_severity['label']}'
        : '';
    final uncertainLine = _isUncertain
        ? '\n⚠️ ${Tr.uncertainWarning}'
        : '';
    final secondLine = _secondResult.isNotEmpty
        ? '\n\n${Tr.alsoConsider} $_secondResult ($_secondConfidence)'
        : '';

    final shareText = '''
🌿 Plant Disease Detector

🔍 ${Tr.detectionResult}: $_result
📊 ${Tr.confidence}: $_confidence$severityLine$uncertainLine$secondLine

💊 ${_isHealthy ? Tr.healthyStatus : Tr.treatmentTitle}:
$treatment

— Scanned with Plant Disease Detector App
''';

    final xFile = XFile(_selectedImage!.path);
    await Share.shareXFiles(
      [xFile],
      text: shareText,
    );
  }

  // ── Helpers ────────────────────────────────────────────────────────────────

  @override
  void dispose() {
    _interpreter?.close();
    super.dispose();
  }

  bool get _isError => _result.toLowerCase().contains('error');
  bool get _isHealthy => _result.toLowerCase().contains('healthy');

  String _getSeverityLabel(double score) {
    if (score >= 85) return Tr.severityHigh;
    if (score >= 60) return Tr.severityModerate;
    return Tr.severityLow;
  }

  Map<String, dynamic> get _severity {
    if (_confidence.isEmpty || _isHealthy || _isError) return {};
    final score = double.tryParse(_confidence.replaceAll('%', '')) ?? 0;
    if (score >= 85) {
      return {
        'label': Tr.severityHigh,
        'color': Colors.red[700]!,
        'icon': Icons.warning_rounded,
      };
    }
    if (score >= 60) {
      return {
        'label': Tr.severityModerate,
        'color': Colors.orange[700]!,
        'icon': Icons.warning_amber_rounded,
      };
    }
    return {
      'label': Tr.severityLow,
      'color': Colors.yellow[800]!,
      'icon': Icons.info_outline_rounded,
    };
  }

  // Reusable confidence bar widget
  Widget _buildConfidenceBar(double value, Color color, String label) {
    return Row(
      children: [
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: value,
              backgroundColor: Colors.grey[200],
              valueColor: AlwaysStoppedAnimation<Color>(color),
              minHeight: 5,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: color,
          ),
        ),
      ],
    );
  }

  // ── Build ──────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final treatment = _rawClassName.isNotEmpty
        ? (Tr.treatments[_rawClassName] ?? Tr.noTreatment)
        : '';

    return Scaffold(
      appBar: AppBar(
        title: Text(Tr.appTitle),
        backgroundColor: Colors.green[700],
        foregroundColor: Colors.white,
        actions: [
  IconButton(
    icon: const Icon(Icons.info_outline),
    color: Colors.white,
    onPressed: () => Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const AboutScreen()),
    ),
  ),
  IconButton(
    icon: const Icon(Icons.history),
            color: Colors.white,
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const HistoryScreen()),
            ),
          ),
          TextButton(
            onPressed: _toggleLanguage,
            child: Text(
              _language == AppLanguage.en
                  ? 'EN'
                  : _language == AppLanguage.mr
                      ? 'मर'
                      : 'हि',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
      body: OfflineBanner(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // ── Model status ───────────────────────────────────────────
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: _modelLoaded ? Colors.green[50] : Colors.orange[50],
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                      color: _modelLoaded ? Colors.green : Colors.orange),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                        _modelLoaded
                            ? Icons.check_circle
                            : Icons.hourglass_empty,
                        color: _modelLoaded ? Colors.green : Colors.orange),
                    const SizedBox(width: 8),
                    Text(
                      _modelLoaded
                          ? '${Tr.modelReady} (${_classNames.length} ${Tr.classes})'
                          : Tr.loadingModel,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // ── Image display ──────────────────────────────────────────
              Container(
                width: double.infinity,
                height: 280,
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.grey[300]!),
                ),
                child: _selectedImage != null
                    ? ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child:
                            Image.file(_selectedImage!, fit: BoxFit.cover),
                      )
                    : Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.eco,
                              size: 64, color: Colors.green[300]),
                          const SizedBox(height: 12),
                          Text(
                            Tr.selectImage,
                            style: TextStyle(
                                color: Colors.grey[500], fontSize: 16),
                          ),
                        ],
                      ),
              ),
              const SizedBox(height: 20),

              // ── Camera / Gallery buttons ───────────────────────────────
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: _modelLoaded
                          ? () => _pickImage(ImageSource.camera)
                          : null,
                      icon: const Icon(Icons.camera_alt),
                      label: Text(Tr.camera),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green[700],
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: _modelLoaded
                          ? () => _pickImage(ImageSource.gallery)
                          : null,
                      icon: const Icon(Icons.photo_library),
                      label: Text(Tr.gallery),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green[600],
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // ── Result card ────────────────────────────────────────────
              if (_isLoading)
                const CircularProgressIndicator(color: Colors.green)
              else if (_result.isNotEmpty)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: _isError ? Colors.red[50] : Colors.green[50],
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: _isError
                          ? Colors.red[200]!
                          : Colors.green[200]!,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Header
                      Center(
                        child: Text(
                          Tr.detectionResult,
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.green[800],
                              fontSize: 14),
                        ),
                      ),
                      const SizedBox(height: 10),

                      // ── Uncertain warning banner ─────────────────────
                      if (_isUncertain) ...[
                        Container(
                          width: double.infinity,
                          margin: const EdgeInsets.only(bottom: 12),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 8),
                          decoration: BoxDecoration(
                            color: Colors.amber[50],
                            border:
                                Border.all(color: Colors.amber[700]!),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            children: [
                              Icon(Icons.warning_amber_rounded,
                                  color: Colors.amber[800], size: 18),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  Tr.uncertainWarning,
                                  style: TextStyle(
                                    color: Colors.amber[900],
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],

                      // ── Top prediction name ──────────────────────────
                      Center(
                        child: Text(
                          _result,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600),
                        ),
                      ),

                      // ── Top confidence bar ───────────────────────────
                      if (_confidence.isNotEmpty) ...[
                        const SizedBox(height: 8),
                        _buildConfidenceBar(
                          (double.tryParse(
                                      _confidence.replaceAll('%', '')) ??
                                  0) /
                              100,
                          Colors.green[700]!,
                          _confidence,
                        ),
                      ],

                      // ── Severity chip ────────────────────────────────
                      if (_severity.isNotEmpty) ...[
                        const SizedBox(height: 10),
                        Center(
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 4),
                            decoration: BoxDecoration(
                              color: (_severity['color'] as Color)
                                  .withOpacity(0.12),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                  color:
                                      _severity['color'] as Color),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  _severity['icon'] as IconData,
                                  size: 15,
                                  color: _severity['color'] as Color,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  '${Tr.severity}: ${_severity['label']}',
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                    color:
                                        _severity['color'] as Color,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],

                      // ── Second prediction ────────────────────────────
                      if (_secondResult.isNotEmpty && !_isError) ...[
                        const SizedBox(height: 14),
                        Divider(color: Colors.green[100]),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            Icon(Icons.looks_two_outlined,
                                size: 15, color: Colors.grey[500]),
                            const SizedBox(width: 5),
                            Text(
                              Tr.alsoConsider,
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey[600],
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(
                          _secondResult,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Colors.grey[700],
                          ),
                        ),
                        const SizedBox(height: 4),
                        _buildConfidenceBar(
                          (double.tryParse(_secondConfidence
                                      .replaceAll('%', '')) ??
                                  0) /
                              100,
                          Colors.grey[500]!,
                          _secondConfidence,
                        ),
                      ],

                      // ── Treatment section ────────────────────────────
                      if (!_isError && treatment.isNotEmpty) ...[
                        const SizedBox(height: 16),
                        Divider(color: Colors.green[200]),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Icon(
                              _isHealthy
                                  ? Icons.check_circle_outline
                                  : Icons.local_pharmacy_outlined,
                              color: _isHealthy
                                  ? Colors.green[600]
                                  : Colors.orange[700],
                              size: 18,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              _isHealthy
                                  ? Tr.healthyStatus
                                  : Tr.treatmentTitle,
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 13,
                                color: _isHealthy
                                    ? Colors.green[700]
                                    : Colors.orange[800],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          treatment,
                          style: const TextStyle(
                              fontSize: 14, height: 1.6),
                        ),
                      ],

                      // ── Scan Again + Share buttons ────────────────────────────────────────
if (!_isError) ...[
  const SizedBox(height: 16),
  Divider(color: Colors.green[200]),
  const SizedBox(height: 8),
  Row(
    children: [
      // Scan Again
      Expanded(
        child: ElevatedButton.icon(
          onPressed: () => _pickImage(ImageSource.camera),
          icon: const Icon(Icons.camera_alt, size: 18),
          label: Text(Tr.scanAgain),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.green[700],
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 10),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
      ),
      const SizedBox(width: 10),
      // Share
      Expanded(
        child: OutlinedButton.icon(
          onPressed: _shareResult,
          icon: const Icon(Icons.share, size: 18),
          label: Text(Tr.shareResult),
          style: OutlinedButton.styleFrom(
            foregroundColor: Colors.green[800],
            side: BorderSide(color: Colors.green[400]!),
            padding: const EdgeInsets.symmetric(vertical: 10),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
      ),
    ],
  ),
],
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}