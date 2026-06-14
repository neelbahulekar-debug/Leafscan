🌿 LeafScan — Plant Disease Detection App

<p align="center">
  <img src="assets/icons/app_icon.png" alt="LeafScan Logo" width="100"/>
</p>
<p align="center">
  <b>AI-powered plant disease detection for farmers in rural Maharashtra</b><br/>
  Built with Flutter · TensorFlow Lite · CNN on PlantVillage Dataset
</p>
<p align="center">
  <img src="https://img.shields.io/badge/Flutter-3.41.5-blue?logo=flutter" />
  <img src="https://img.shields.io/badge/TFLite-CNN%20Model-orange?logo=tensorflow" />
  <img src="https://img.shields.io/badge/Accuracy-92.65%25-green" />
  <img src="https://img.shields.io/badge/Platform-Android-brightgreen?logo=android" />
  <img src="https://img.shields.io/badge/Languages-EN%20%7C%20मराठी%20%7C%20हिंदी-purple" />
</p>

📖 About

LeafScan helps farmers identify plant diseases by simply photographing a leaf. The app runs a CNN model on-device (no internet required) and provides:


Disease name in English, Marathi, and Hindi
Confidence score with severity indicator (Severe / Moderate / Mild)
India-specific treatment suggestions using locally available pesticides (Dithane M-45, Blitox 50, Ridomil Gold, etc.)
Maharashtra season context for relevant advice
Scan history stored locally on device


Built as an ASEP (Applied Science & Engineering Project) at Visvesvaraya Institute of Technology, Pune.


✨ Features

FeatureDescription🔍 ML InferenceOn-device CNN via TFLite — no internet needed🌐 MultilingualEnglish / मराठी / हिंदी toggle in AppBar📊 Top-2 PredictionsBoth top results shown with confidence bars⚠️ Uncertain Scan WarningAmber alert when confidence < 80%🩺 Severity IndicatorSevere / Moderate / Mild chip based on confidence📋 Scan HistoryHive local storage with permanent image saving📤 Share ResultShare image + diagnosis via any app📡 Offline BannerAnimated banner when device goes offline🔄 Scan AgainOne-tap re-scan from result screenℹ️ About ScreenModel info, dataset details, disclaimer


🌱 Supported Crops & Diseases (15 Classes)

CropDiseases Detected🫑 Pepper (Bell)Bacterial Spot, Healthy🥔 PotatoEarly Blight, Late Blight, Healthy🍅 TomatoBacterial Spot, Early Blight, Late Blight, Leaf Mold, Septoria Leaf Spot, Spider Mites, Target Spot, Yellow Leaf Curl Virus, Mosaic Virus, Healthy


🧠 ML Model


Architecture: Convolutional Neural Network (CNN)
Dataset: PlantVillage (Kaggle)
Classes: 15
Input Shape: [1, 128, 128, 3]
Accuracy: 92.65%
Format: .tflite (on-device inference)
Runtime: tflite_flutter ^0.12.0



⚠️ Known Limitation: Model is trained on controlled lab images from PlantVillage. Real-world field images (varied lighting, angles, backgrounds) may reduce accuracy. Top-2 predictions and the confidence warning partially mitigate this. Retraining with Indian field images is planned.




🚀 Getting Started

Prerequisites


Flutter 3.41.5 or above
Android device (API 21+) or emulator
Android Studio / VS Code


Steps

bash# 1. Clone the repo
git clone https://github.com/YOUR_USERNAME/leafscan.git
cd leafscan

# 2. Install dependencies
flutter pub get

# 3. Generate Hive adapter (if scan_result.g.dart is missing)
dart run build_runner build --delete-conflicting-outputs

# 4. Run on device
flutter run


Model file: plant_disease_model.tflite is included in assets/. If the file is missing (Git LFS or size limit), download it from [Google Drive link] and place it in assets/.




📁 Project Structure

lib/
├── main.dart                  # App entry, ML inference, result screen
├── translations.dart          # EN / Marathi / Hindi strings + treatments
├── models/
│   ├── scan_result.dart       # Hive model
│   └── scan_result.g.dart     # Generated — do not edit manually
├── screens/
│   ├── history_screen.dart    # Scan history with Hive
│   └── about_screen.dart      # App info & disclaimer
└── widgets/
    └── offline_banner.dart    # Connectivity banner

assets/
├── plant_disease_model.tflite
└── class_names.json


🛠️ Tech Stack


Framework: Flutter 3.41.5
ML Runtime: tflite_flutter ^0.12.0
Local Storage: Hive + hive_flutter
Image Handling: image_picker, image
Connectivity: connectivity_plus
Sharing: share_plus
Language: Dart



🗺️ Roadmap


 Retrain model with Indian field images (wheat, jowar, bajra)
 Transfer learning with MobileNetV2 for better real-world accuracy
 Field testing with farmers in rural Maharashtra
 Expand to 30+ crop-disease classes
 Weather-based disease risk alerts



👨‍💻 Developer

Neel — First Year ENTC, Division A, Roll No. 34

Visvesvaraya Institute of Technology (VIT), Pune

ASEP Project — 2024–25


⚠️ Disclaimer

LeafScan is an academic project and an AI-based tool. Predictions are indicative only. Always consult a certified agricultural expert or Krishi Vigyan Kendra (KVK) before applying any pesticide or treatment.


📄 License

This project is for academic and educational purposes.

© 2025 Neel | VIT Pune