// lib/translations.dart

enum AppLanguage { en, mr, hi }

class Tr {
  static AppLanguage lang = AppLanguage.en;

  // ── UI Strings ─────────────────────────────────────────────────────────────
  static String get appTitle => _s('LeafScan', 'LeafScan', 'LeafScan');
  static String get modelReady => _s('Model Ready', 'मॉडेल तयार आहे', 'मॉडेल तैयार है');
  static String get loadingModel => _s('Loading model...', 'मॉडेल लोड होत आहे...', 'मॉडेल लोड हो रहा है...');
  static String get classes => _s('classes', 'वर्ग', 'वर्ग');
  static String get selectImage => _s('Select a plant leaf image', 'झाडाच्या पानाचा फोटो निवडा', 'पौधे की पत्ती की फोटो चुनें');
  static String get camera => _s('Camera', 'कॅमेरा', 'कैमरा');
  static String get gallery => _s('Gallery', 'गॅलरी', 'गैलरी');
  static String get detectionResult => _s('Detection Result', 'रोग तपासणी निकाल', 'रोग जांच परिणाम');
  static String get confidence => _s('Confidence', 'खात्री', 'विश्वास');
  static String get treatmentTitle => _s('Treatment Recommendation', 'उपाय व उपचार', 'उपाय और इलाज');
  static String get healthyStatus => _s('Plant Status', 'पिकाची स्थिती', 'फसल की स्थिति');
  static String get noTreatment => _s('No treatment data available.', 'उपचार माहिती उपलब्ध नाही.', 'उपचार जानकारी उपलब्ध नहीं है.');
  static String get severity => _s('Severity', 'तीव्रता', 'गंभीरता');
  static String get severityHigh => _s('Severe', 'जास्त', 'गंभीर');
  static String get severityModerate => _s('Moderate', 'मध्यम', 'मध्यम');
  static String get severityLow => _s('Mild', 'सौम्य', 'हल्का');
  static String get offlineBanner => _s(
    'You\'re offline — results use on-device model only',
    'तुम्ही ऑफलाइन आहात — निकाल फक्त डिव्हाइसवरील मॉडेल वापरतो',
    'आप ऑफलाइन हैं — परिणाम केवल डिवाइस के मॉडेल का उपयोग करते हैं',
  );
  static String get historyTitle => _s('Scan History', 'तपासणी इतिहास', 'स्कैन इतिहास');
  static String get historyEmpty => _s('No scans yet', 'अद्याप कोणतीही तपासणी नाही', 'अभी तक कोई स्कैन नहीं');
  static String get historyClearTitle => _s('Clear History', 'इतिहास साफ करा', 'इतिहास साफ करें');
  static String get historyClearMsg => _s('Delete all scan records?', 'सर्व नोंदी हटवायच्या का?', 'सभी रिकॉर्ड हटाएं?');
  static String get cancel => _s('Cancel', 'रद्द करा', 'रद्द करें');
  static String get clear => _s('Clear', 'साफ करा', 'साफ करें');
  static String get shareResult => _s('Share Result', 'निकाल शेअर करा', 'परिणाम साझा करें');
  static String get uncertainWarning => _s('Low confidence — verify with an agronomist', 'कमी खात्री — कृषी तज्ञांशी पडताळा करा', 'कम भरोसा — कृषि विशेषज्ञ से जांच करें');
  static String get alsoConsider => _s('Also consider:', 'हे पण पहा:', 'इसे भी देखें:');
  static String get scanAgain => _s('Scan Again', 'पुन्हा स्कॅन करा', 'फिर से स्कैन करें');
  static String get aboutTitle => _s('About', 'माहिती', 'जानकारी');
  static String get aboutVersion => _s('Version 1.0 — ASEP Project', 'आवृत्ती १.० — ASEP प्रकल्प', 'संस्करण 1.0 — ASEP प्रोजेक्ट');
  static String get aboutModelTitle => _s('ML Model', 'ML मॉडेल', 'ML मॉडल');
  static String get aboutAccuracyLabel => _s('Accuracy', 'अचूकता', 'सटीकता');
  static String get aboutArchLabel => _s('Architecture', 'आर्किटेक्चर', 'आर्किटेक्चर');
  static String get aboutDatasetLabel => _s('Dataset', 'डेटासेट', 'डेटासेट');
  static String get aboutInputLabel => _s('Input Size', 'इनपुट आकार', 'इनपुट साइज़');
  static String get aboutFormatLabel => _s('Model Format', 'मॉडेल फॉर्मेट', 'मॉडल फॉर्मेट');
  static String get aboutCropsTitle => _s('Supported Crops', 'समर्थित पिके', 'समर्थित फसलें');
  static String get aboutCropPepper => _s('Bell Pepper (Mirchi)', 'मिरची', 'मिर्ची');
  static String get aboutCropPotato => _s('Potato (Batata)', 'बटाटा', 'आलू');
  static String get aboutCropTomato => _s('Tomato (Tamatar)', 'टोमॅटो', 'टमाटर');
  static String get aboutClasses => _s('classes', 'वर्ग', 'वर्ग');
  static String get aboutDisclaimer => _s(
    'This app is for guidance only. Real-world accuracy may vary. Always verify results with a local agronomist before applying any treatment.',
    'हे अॅप केवळ मार्गदर्शनासाठी आहे. प्रत्यक्ष अचूकता वेगळी असू शकते. कोणताही उपाय करण्यापूर्वी स्थानिक कृषी तज्ञांशी पडताळणी करा.',
    'यह ऐप केवल मार्गदर्शन के लिए है। वास्तविक सटीकता भिन्न हो सकती है। कोई भी उपचार करने से पहले स्थानिक कृषि विशेषज्ञ से सत्यापित करें।',
  );
  static String get aboutDevTitle => _s('Developer', 'विकसक', 'डेवलपर');
  static String get aboutDevNameLabel => _s('Developer', 'नाव', 'नाम');
  static String get aboutCourseLabel => _s('Course', 'कोर्स', 'कोर्स');
  static String get aboutCollegeLabel => _s('Location', 'स्थान', 'स्थान');

  // ── Voice Output Strings ───────────────────────────────────────────────────
  static String get voiceSpeak => _s('Speak', 'ऐका', 'सुनें');
  static String get voiceStop => _s('Stop', 'थांबा', 'रोकें');
  static String get voiceDetected => _s('Detected', 'आढळले', 'पाया गया');
  static String get voiceConfidence => _s('Confidence', 'खात्री', 'भरोसा');
  static String get voiceTreatment => _s('Treatment', 'उपाय', 'उपाय');
  static String get voiceHealthy => _s('Your plant is healthy.', 'तुमचे झाड निरोगी आहे.', 'आपका पौधा स्वस्थ है.');
  static String get voiceNotLeaf => _s(
    'This does not appear to be a plant leaf. Please take a clear photo of a leaf.',
    'हे झाडाचे पान नाही. कृपया पानाचा स्पष्ट फोटो घ्या.',
    'यह पौधे की पत्ती नहीं लगती। कृपया पत्ती का स्पष्ट फोटो लें।',
  );
  static String get voiceUncertain => _s(
    'Low confidence result. Please verify with an agronomist.',
    'कमी खात्रीचा निकाल. कृपया कृषी तज्ञांशी पडताळा करा.',
    'कम भरोसे का परिणाम। कृपया कृषि विशेषज्ञ से जांच करें।',
  );

  // ── TTS language codes ─────────────────────────────────────────────────────
  static String get ttsLanguageCode => _s('en-IN', 'mr-IN', 'hi-IN');

  // ── Helper ─────────────────────────────────────────────────────────────────
  static String _s(String en, String mr, String hi) {
    switch (lang) {
      case AppLanguage.mr: return mr;
      case AppLanguage.hi: return hi;
      default: return en;
    }
  }

  // ── Treatment Map ──────────────────────────────────────────────────────────
  static Map<String, String> get treatments {
    switch (lang) {
      case AppLanguage.mr: return _treatmentsMr;
      case AppLanguage.hi: return _treatmentsHi;
      default: return _treatmentsEn;
    }
  }

  // ── English ────────────────────────────────────────────────────────────────
  static const _treatmentsEn = {

    // ── Mirchi / Pepper ───────────────────────────────────────────────────────
    'Pepper__bell___Bacterial_spot':
        'Crop: Mirchi (Bell Pepper)\n'
        'Season Watch: Most common during Kharif (July–October) when humidity is high.\n\n'
        'Dark water-soaked spots are appearing on your pepper leaves and fruit. '
        'Spray Copper Oxychloride (Blitox 50) — mix 3g per litre of water — every 7–10 days. '
        'Alternatively use Streptomycin Sulphate + Copper Oxychloride combination available at agro shops. '
        'Do not water from above — water only at the base of the plant. '
        'Remove and burn all spotted leaves immediately. '
        'Avoid working in the field when leaves are wet, as this spreads the bacteria. '
        'Next season, rotate — grow a different crop in this spot.',

    'Pepper__bell___healthy':
        'Crop: Mirchi (Bell Pepper)\n'
        'Season Watch: Keep extra watch during July–September (Kharif) for bacterial and fungal diseases.\n\n'
        'Your pepper plant looks healthy — good work! '
        'Continue watering at the base only. '
        'Apply a balanced NPK fertiliser (19:19:19) once a month. '
        'Inspect leaves every 3–4 days, especially the undersides, for any early signs of spots or insects.',

    // ── Batata / Potato ───────────────────────────────────────────────────────
    'Potato___Early_blight':
        'Crop: Batata (Potato)\n'
        'Season Watch: Common during Rabi season (October–February). Watch closely after 30 days of planting.\n\n'
        'Brown spots with concentric rings (like a target board) are appearing on older lower leaves. '
        'Remove all affected leaves and burn them — do not leave them on the ground or in the field. '
        'Spray Mancozeb 75% WP (Dithane M-45) — mix 2.5g per litre of water — every 10 days. '
        'Or use Chlorothalonil (Kavach) as an alternative. '
        'Give plants enough space (30–40 cm apart) so air flows between them. '
        'Avoid overhead watering — use drip irrigation if possible. '
        'Mulch the base with dry straw to prevent soil splash.',

    'Potato___Late_blight':
        'Crop: Batata (Potato)\n'
        'Season Watch: High risk during cool, wet weather — November to January in Maharashtra. Acts within 48 hours in wet conditions.\n\n'
        'URGENT — this disease can destroy your entire crop in 3–5 days if not acted on immediately. '
        'Water-soaked dark patches on leaves, with white fungal growth on the underside — act today. '
        'Remove and destroy all heavily infected plants immediately — do not compost them, burn them. '
        'Spray Metalaxyl + Mancozeb (Ridomil Gold) — mix 2.5g per litre — on remaining plants right away. '
        'Repeat spray every 7 days until symptoms stop. '
        'Do not water from above. '
        'After harvest, remove all plant debris from the field.',

    'Potato___healthy':
        'Crop: Batata (Potato)\n'
        'Season Watch: Stay alert during November–January (cool, wet periods) for Late Blight — the most dangerous potato disease in Maharashtra.\n\n'
        'Your potato plant looks healthy — keep it that way! '
        'Do a preventive spray of Mancozeb (Dithane M-45) every 15 days during the growing season. '
        'Check leaves every 3–4 days, especially after rain. '
        'Ensure good drainage in the field — waterlogging invites disease.',

    // ── Tamatar / Tomato ──────────────────────────────────────────────────────
    'Tomato_Bacterial_spot':
        'Crop: Tamatar (Tomato)\n'
        'Season Watch: Common in Kharif (June–October). Spreads fast after rain and humid nights.\n\n'
        'Small dark water-soaked spots with yellow edges are appearing on leaves and fruit. '
        'Spray Copper Oxychloride (Blitox 50) — 3g per litre — every 7–10 days. '
        'You can also use Bordeaux Mixture (1%) available at local agro shops. '
        'Remove infected leaves carefully and dispose of them away from the field. '
        'Water only at the base — never on the leaves. '
        'Clean your tools with a dilute bleach solution before moving plant to plant. '
        'Avoid touching plants when wet.',

    'Tomato_Early_blight':
        'Crop: Tamatar (Tomato)\n'
        'Season Watch: Appears in Kharif (July–September) and again in Rabi (November–January) during cool nights.\n\n'
        'Yellow and brown circular spots with rings are appearing on the lower older leaves first. '
        'Remove all affected leaves immediately and dispose of them far from the field. '
        'Spray Mancozeb 75% WP (Dithane M-45) — 2.5g per litre — every 10 days. '
        'Or use Chlorothalonil (Kavach) or Iprodione as alternatives. '
        'Mulch the base of plants with dry straw to prevent mud from splashing up onto leaves. '
        'Always water at the base — drip irrigation is ideal for tomatoes.',

    'Tomato_Late_blight':
        'Crop: Tamatar (Tomato)\n'
        'Season Watch: High risk during cool wet weather — October to January. Spreads within 1–2 days after rain.\n\n'
        'URGENT — dark greasy patches on leaves with white mould on underside. This spreads extremely fast. '
        'Remove and destroy all badly infected plants immediately — burn them, do not compost. '
        'Spray Metalaxyl + Mancozeb (Ridomil Gold) — 2.5g per litre — on healthy plants right away. '
        'Repeat every 7 days. '
        'Do not water from above. '
        'Do not enter the field unnecessarily as you can carry the spores on clothing.',

    'Tomato_Leaf_Mold':
        'Crop: Tamatar (Tomato)\n'
        'Season Watch: Most common in protected/greenhouse tomatoes. Outdoors, watch during humid Kharif months (July–September).\n\n'
        'Yellow patches on top of leaves, with an olive-grey velvety coating on the underside. '
        'This happens when humidity stays above 85% and airflow is poor. '
        'If growing under a net or shade, open covers to improve ventilation. '
        'Remove and destroy all affected leaves. '
        'Spray Copper Oxychloride (Blitox 50) — 3g per litre — or Mancozeb (Dithane M-45). '
        'Space plants at least 45–60 cm apart to improve air circulation.',

    'Tomato_Septoria_leaf_spot':
        'Crop: Tamatar (Tomato)\n'
        'Season Watch: Peaks during warm humid weather — July to September in Maharashtra.\n\n'
        'Small circular spots with dark brown borders and a lighter centre are spreading upward from lower leaves. '
        'Remove all affected leaves immediately — dispose of them away from the field. '
        'Spray Mancozeb (Dithane M-45) — 2.5g per litre — every 10–14 days. '
        'Or use Copper Oxychloride (Blitox 50) as an alternative. '
        'Avoid wetting the leaves when watering. '
        'Do not grow tomatoes in the same plot for 2 seasons in a row — rotate with onion or cabbage.',

    'Tomato_Spider_mites_Two_spotted_spider_mite':
        'Crop: Tamatar (Tomato)\n'
        'Season Watch: Worst during hot dry weather — March to June and again October to November.\n\n'
        'Tiny reddish-brown mites (barely visible) are sucking juice from leaves, causing pale yellowing and fine webbing. '
        'Spray Dicofol 18.5% EC or Abamectin 1.8% EC (available at agro shops as Vertimec) — follow label dosage. '
        'For organic option: spray Neem Oil (5ml per litre) + a few drops of liquid soap on the undersides of leaves. '
        'Ensure plants are getting enough water — drought stress makes mite attacks worse. '
        'Repeat spray every 5–7 days for at least 3 rounds. '
        'Avoid using the same pesticide repeatedly — rotate between two different ones.',

    'Tomato__Target_Spot':
        'Crop: Tamatar (Tomato)\n'
        'Season Watch: Common during Kharif (July–October) in warm humid conditions.\n\n'
        'Round brown spots with concentric rings (target-board pattern) are appearing on leaves and sometimes fruit. '
        'Remove and burn all affected leaves. '
        'Spray Mancozeb (Dithane M-45) — 2.5g per litre — or Tebuconazole (Folicur) every 10–14 days. '
        'Ensure plants are not overcrowded — maintain 45–60 cm spacing for good airflow. '
        'Water only at the base, and avoid evening watering which keeps leaves wet overnight.',

    'Tomato__Tomato_YellowLeaf__Curl_Virus':
        'Crop: Tamatar (Tomato)\n'
        'Season Watch: Spreads year-round via whiteflies, but worst during dry hot periods — March to June and October to November.\n\n'
        'Leaves are curling upward, turning yellow, and the plant appears stunted. This is a virus — no chemical cure exists once infected. '
        'Remove and destroy all infected plants immediately to stop spread — burn them. '
        'Hang yellow sticky traps (Hari Chipkao Patta — available at agro shops) near plants to catch whiteflies. '
        'Spray Imidacloprid 17.8% SL (Confidor) — 0.3ml per litre — to control the whitefly population on healthy plants. '
        'Cover young seedlings with 40-mesh nylon net for the first 30 days after transplanting. '
        'Next season, buy TYLCV-resistant hybrid seeds (ask your agro dealer specifically for virus-resistant varieties).',

    'Tomato__Tomato_mosaic_virus':
        'Crop: Tamatar (Tomato)\n'
        'Season Watch: Can occur any time. Spreads through hands, tools, and infected seedlings — not insects.\n\n'
        'Leaves show a patchy yellow-green mosaic pattern, and plants may be stunted or distorted. No cure once infected. '
        'Remove and destroy infected plants immediately — burn them, do not compost. '
        'Wash hands thoroughly with soap after handling infected plants. '
        'Disinfect all tools with a 10% bleach solution or dip in boiling water before use. '
        'Do not smoke near tomato plants — Tobacco Mosaic Virus can transfer from tobacco to tomato via hands. '
        'Next season, buy certified disease-free seedlings and virus-resistant hybrid seeds.',

    'Tomato_healthy':
        'Crop: Tamatar (Tomato)\n'
        'Season Watch: Do a preventive spray of Mancozeb (Dithane M-45) every 15 days during Kharif. Watch for whiteflies in dry months.\n\n'
        'Your tomato plant looks healthy — great! '
        'Continue watering at the base only. '
        'Apply fertiliser with higher Potassium (like 13:00:45 NPK) during fruiting stage for better yield. '
        'Check the undersides of leaves every 3–4 days for mites, whiteflies, or early disease spots.',
  };

  // ── Marathi ────────────────────────────────────────────────────────────────
  static const _treatmentsMr = {

    'Pepper__bell___Bacterial_spot':
        'पीक: मिरची\n'
        'हंगाम सावधानी: खरीप हंगामात (जुलै–ऑक्टोबर) जास्त आर्द्रतेमुळे हा रोग सर्वाधिक आढळतो.\n\n'
        'मिरचीच्या पानांवर आणि फळांवर काळे ओले डाग पडत आहेत. '
        'कॉपर ऑक्सिक्लोराइड (Blitox 50) — १ लिटर पाण्यात ३ ग्रॅम मिसळून — दर ७–१० दिवसांनी फवारा. '
        'किंवा कृषी दुकानात मिळणारे स्ट्रेप्टोमायसिन सल्फेट + कॉपर ऑक्सिक्लोराइड मिश्रण वापरा. '
        'वरून पाणी देऊ नका — फक्त मुळाशी द्या. '
        'डाग असलेली पाने ताबडतोब काढून जाळा. '
        'पाने ओली असताना शेतात जाणे टाळा — बॅक्टेरिया पसरतो. '
        'पुढील हंगामात पीक बदला — त्याच जागी वेगळे पीक घ्या.',

    'Pepper__bell___healthy':
        'पीक: मिरची\n'
        'हंगाम सावधानी: जुलै–सप्टेंबर (खरीप) मध्ये बॅक्टेरियल आणि बुरशीजन्य रोगांसाठी विशेष लक्ष ठेवा.\n\n'
        'तुमची मिरचीची झाडे निरोगी दिसत आहेत — उत्तम! '
        'फक्त मुळाशी पाणी द्या. '
        'महिन्यातून एकदा NPK (१९:१९:१९) खत द्या. '
        'दर ३–४ दिवसांनी पानांचा खालचा भाग तपासा — लवकर डाग किंवा किडे दिसल्यास लगेच उपाय करा.',

    'Potato___Early_blight':
        'पीक: बटाटा\n'
        'हंगाम सावधानी: रब्बी हंगामात (ऑक्टोबर–फेब्रुवारी) सामान्य. लागवडीनंतर ३० दिवसांनी लक्ष ठेवा.\n\n'
        'जुन्या खालच्या पानांवर गोल वर्तुळाकार तपकिरी डाग (target board सारखे) पडत आहेत. '
        'सर्व प्रभावित पाने काढून जाळा — जमिनीवर टाकू नका. '
        'मॅन्कोझेब ७५% WP (Dithane M-45) — १ लिटर पाण्यात २.५ ग्रॅम — दर १० दिवसांनी फवारा. '
        'किंवा क्लोरोथॅलोनिल (Kavach) वापरा. '
        'झाडांमध्ये ३०–४० सेमी अंतर ठेवा. '
        'शक्य असल्यास ठिबक सिंचन वापरा. '
        'मुळाशी वाळलेला पालापाचोळा घाला.',

    'Potato___Late_blight':
        'पीक: बटाटा\n'
        'हंगाम सावधानी: थंड ओल्या हवामानात (नोव्हेंबर–जानेवारी) सर्वाधिक धोका. पावसानंतर ४८ तासांत पसरतो.\n\n'
        'तातडीचे — हा रोग ३–५ दिवसांत संपूर्ण पीक नष्ट करू शकतो. आजच कारवाई करा. '
        'पानांवर ओले काळे डाग आणि खालच्या बाजूला पांढरी बुरशी दिसत असल्यास ताबडतोब उपाय करा. '
        'जास्त बाधित झाडे लगेच काढून जाळा — कंपोस्टमध्ये टाकू नका. '
        'उरलेल्या झाडांवर लगेच मेटालॅक्सिल + मॅन्कोझेब (Ridomil Gold) — २.५ ग्रॅम प्रति लिटर — फवारा. '
        'दर ७ दिवसांनी फवारणी पुन्हा करा. '
        'वरून पाणी देऊ नका. '
        'काढणीनंतर शेतातील सर्व वनस्पती अवशेष काढा.',

    'Potato___healthy':
        'पीक: बटाटा\n'
        'हंगाम सावधानी: नोव्हेंबर–जानेवारीत Late Blight साठी विशेष सतर्क राहा — महाराष्ट्रातील बटाट्याचा सर्वात धोकादायक रोग.\n\n'
        'तुमची बटाट्याची झाडे निरोगी दिसत आहेत — उत्तम! '
        'वाढीच्या हंगामात दर १५ दिवसांनी मॅन्कोझेब (Dithane M-45) चा प्रतिबंधक फवारा करा. '
        'पावसानंतर दर ३–४ दिवसांनी पाने तपासा. '
        'शेतात चांगला निचरा असल्याची खात्री करा — पाणी साचल्याने रोग येतो.',

    'Tomato_Bacterial_spot':
        'पीक: टोमॅटो\n'
        'हंगाम सावधानी: खरीप (जून–ऑक्टोबर) मध्ये सामान्य. पाऊस आणि दमट रात्रींनंतर वेगाने पसरतो.\n\n'
        'पानांवर आणि फळांवर पिवळ्या कडांसह लहान काळे ओले डाग पडत आहेत. '
        'कॉपर ऑक्सिक्लोराइड (Blitox 50) — ३ ग्रॅम प्रति लिटर — दर ७–१० दिवसांनी फवारा. '
        'किंवा बोर्डो मिश्रण (१%) वापरा जे स्थानिक कृषी दुकानात मिळते. '
        'संसर्गित पाने काळजीपूर्वक काढा आणि शेतापासून दूर नष्ट करा. '
        'फक्त मुळाशी पाणी द्या — पानांवर कधीच नाही. '
        'एका झाडावरून दुसऱ्यावर जाण्यापूर्वी साधने ब्लीच द्रावणाने स्वच्छ करा.',

    'Tomato_Early_blight':
        'पीक: टोमॅटो\n'
        'हंगाम सावधानी: खरीप (जुलै–सप्टेंबर) आणि रब्बीत (नोव्हेंबर–जानेवारी) थंड रात्रींमध्ये आढळतो.\n\n'
        'खालच्या जुन्या पानांवर वर्तुळाकार पिवळे-तपकिरी डाग प्रथम दिसतात. '
        'सर्व प्रभावित पाने ताबडतोब काढा आणि शेतापासून दूर नष्ट करा. '
        'मॅन्कोझेब (Dithane M-45) — २.५ ग्रॅम प्रति लिटर — दर १० दिवसांनी फवारा. '
        'किंवा क्लोरोथॅलोनिल (Kavach) वापरा. '
        'मातीचा उडणारा चिखल रोखण्यासाठी मुळाशी वाळलेला पालापाचोळा घाला. '
        'नेहमी मुळाशी पाणी द्या — ठिबक सिंचन सर्वोत्तम.',

    'Tomato_Late_blight':
        'पीक: टोमॅटो\n'
        'हंगाम सावधानी: थंड ओल्या हवामानात (ऑक्टोबर–जानेवारी) सर्वाधिक धोका. पावसानंतर १–२ दिवसांत पसरतो.\n\n'
        'तातडीचे — पानांवर तेलकट काळे डाग आणि खालच्या बाजूला पांढरी बुरशी दिसत आहे. हे अत्यंत वेगाने पसरते. '
        'जास्त बाधित झाडे लगेच काढून जाळा — कंपोस्टमध्ये टाकू नका. '
        'निरोगी झाडांवर लगेच मेटालॅक्सिल + मॅन्कोझेब (Ridomil Gold) — २.५ ग्रॅम प्रति लिटर — फवारा. '
        'दर ७ दिवसांनी फवारणी करा. '
        'वरून पाणी देऊ नका. '
        'कपड्यांवर बीजाणू असतात — शेतात अनावश्यक जाणे टाळा.',

    'Tomato_Leaf_Mold':
        'पीक: टोमॅटो\n'
        'हंगाम सावधानी: संरक्षित/नेट हाऊस टोमॅटोमध्ये सर्वाधिक. उघड्यावर खरीप (जुलै–सप्टेंबर) मध्ये लक्ष ठेवा.\n\n'
        'पानांच्या वरच्या बाजूला पिवळे डाग आणि खालच्या बाजूला ऑलिव्ह-राखाडी मखमली थर दिसतो. '
        'हे ८५% पेक्षा जास्त आर्द्रता आणि कमी हवा खेळती असल्यामुळे होते. '
        'नेट किंवा शेड असल्यास उघडा — हवा खेळती असणे महत्त्वाचे. '
        'सर्व प्रभावित पाने काढून नष्ट करा. '
        'कॉपर ऑक्सिक्लोराइड (Blitox 50) — ३ ग्रॅम प्रति लिटर — किंवा मॅन्कोझेब फवारा. '
        'झाडांमध्ये किमान ४५–६० सेमी अंतर ठेवा.',

    'Tomato_Septoria_leaf_spot':
        'पीक: टोमॅटो\n'
        'हंगाम सावधानी: उष्ण दमट हवामानात (जुलै–सप्टेंबर) सर्वाधिक आढळतो.\n\n'
        'खालच्या पानांपासून वर पसरत गडद काठ आणि फिकट मध्य असलेले लहान गोल डाग दिसत आहेत. '
        'प्रभावित पाने ताबडतोब काढा आणि शेतापासून दूर नष्ट करा. '
        'मॅन्कोझेब (Dithane M-45) — २.५ ग्रॅम प्रति लिटर — दर १०–१४ दिवसांनी फवारा. '
        'किंवा कॉपर ऑक्सिक्लोराइड (Blitox 50) वापरा. '
        'पाणी देताना पाने ओली होणार नाहीत याची काळजी घ्या. '
        'सलग २ हंगाम एकाच जागी टोमॅटो लावू नका — कांदा किंवा कोबीसोबत पीक फेरपालट करा.',

    'Tomato_Spider_mites_Two_spotted_spider_mite':
        'पीक: टोमॅटो\n'
        'हंगाम सावधानी: उष्ण कोरड्या हवामानात (मार्च–जून आणि ऑक्टोबर–नोव्हेंबर) सर्वाधिक त्रास.\n\n'
        'अत्यंत लहान लालसर-तपकिरी माइट्स पानांचा रस शोषत आहेत — पाने फिकट, पिवळी आणि बारीक जाळे दिसते. '
        'डायकोफॉल १८.५% EC किंवा अ‍ॅबामेक्टिन १.८% EC (Vertimec) — लेबलवरील प्रमाणानुसार — फवारा. '
        'सेंद्रिय पर्याय: कडुलिंब तेल (५ मि.ली. प्रति लिटर) + काही थेंब द्रव साबण पानांच्या खालच्या बाजूला फवारा. '
        'झाडांना पुरेसे पाणी मिळत असल्याची खात्री करा — दुष्काळामुळे माइट्स जास्त वाढतात. '
        'दर ५–७ दिवसांनी किमान ३ वेळा फवारणी करा. '
        'एकाच कीटकनाशकाचा वारंवार वापर टाळा — दोन वेगळ्या औषधांमध्ये आलटून-पालटून वापरा.',

    'Tomato__Target_Spot':
        'पीक: टोमॅटो\n'
        'हंगाम सावधानी: खरीप (जुलै–ऑक्टोबर) मध्ये उष्ण दमट परिस्थितीत सामान्य.\n\n'
        'पानांवर आतमध्ये वर्तुळे असलेले गोल तपकिरी डाग (target board सारखे) दिसत आहेत. '
        'प्रभावित पाने काढून जाळा. '
        'मॅन्कोझेब (Dithane M-45) — २.५ ग्रॅम प्रति लिटर — किंवा टेबुकोनाझोल (Folicur) दर १०–१४ दिवसांनी फवारा. '
        'झाडांमध्ये ४५–६० सेमी अंतर ठेवा — चांगली हवा खेळती असणे आवश्यक. '
        'संध्याकाळी पाणी देणे टाळा — रात्री पाने ओली राहिल्यास रोग वाढतो.',

    'Tomato__Tomato_YellowLeaf__Curl_Virus':
        'पीक: टोमॅटो\n'
        'हंगाम सावधानी: पांढऱ्या माश्यांमुळे वर्षभर पसरतो — कोरड्या उष्ण काळात (मार्च–जून, ऑक्टोबर–नोव्हेंबर) सर्वाधिक.\n\n'
        'पाने वर कुरळी होत आहेत, पिवळी पडत आहेत, आणि झाड बुटके दिसत आहे. हा विषाणू आहे — औषध नाही. '
        'संसर्गित झाडे ताबडतोब काढून जाळा — निरोगी झाडांना पसरू देऊ नका. '
        'पांढऱ्या माश्या पकडण्यासाठी पिवळे चिकट सापळे (हरी चिपको पट्टा) झाडांजवळ लावा. '
        'निरोगी झाडांवर इमिडाक्लोप्रिड (Confidor) — ०.३ मि.ली. प्रति लिटर — फवारा. '
        'लावणीनंतर पहिले ३० दिवस रोपांना ४०-मेश नायलॉन जाळ्याने झाका. '
        'पुढील हंगामात TYLCV-प्रतिरोधक हायब्रिड बियाणे घ्या — कृषी दुकानदाराला विशेषत: विचारा.',

    'Tomato__Tomato_mosaic_virus':
        'पीक: टोमॅटो\n'
        'हंगाम सावधानी: कधीही येऊ शकतो. हात, साधने आणि संसर्गित रोपांद्वारे पसरतो — किड्यांमुळे नाही.\n\n'
        'पानांवर पिवळे-हिरवे ठिपकेदार नमुने आणि झाड वाकडे किंवा खुरटलेले दिसते. हा असाध्य विषाणू आहे. '
        'संसर्गित झाडे ताबडतोब काढून जाळा — कंपोस्टमध्ये टाकू नका. '
        'संसर्गित झाडांना स्पर्श केल्यानंतर साबणाने हात धुवा. '
        'सर्व साधने १०% ब्लीच द्रावणाने किंवा उकळत्या पाण्यात बुडवून निर्जंतुक करा. '
        'टोमॅटो झाडांजवळ तंबाखू सेवन करू नका — Tobacco Mosaic Virus हातांद्वारे टोमॅटोला जातो. '
        'पुढील हंगामात प्रमाणित रोगमुक्त रोपे आणि विषाणू-प्रतिरोधक हायब्रिड बियाणे वापरा.',

    'Tomato_healthy':
        'पीक: टोमॅटो\n'
        'हंगाम सावधानी: खरीप हंगामात दर १५ दिवसांनी मॅन्कोझेब (Dithane M-45) चा प्रतिबंधक फवारा करा. कोरड्या महिन्यांत पांढऱ्या माश्यांवर लक्ष ठेवा.\n\n'
        'तुमची टोमॅटोची झाडे निरोगी दिसत आहेत — उत्तम! '
        'फक्त मुळाशी पाणी द्या. '
        'फळधारणेच्या काळात जास्त पोटॅशियम असलेले खत (NPK १३:००:४५) द्या — उत्पादन वाढते. '
        'दर ३–४ दिवसांनी पानांचा खालचा भाग माइट्स, पांढऱ्या माश्या किंवा लवकर डागांसाठी तपासा.',
  };

  // ── Hindi ──────────────────────────────────────────────────────────────────
  static const _treatmentsHi = {

    'Pepper__bell___Bacterial_spot':
        'फसल: मिर्ची\n'
        'मौसम सावधानी: खरीफ मौसम (जुलाई–अक्टूबर) में उच्च नमी के कारण यह रोग सबसे ज्यादा फैलता है।\n\n'
        'मिर्च की पत्तियों और फलों पर काले गीले धब्बे आ रहे हैं। '
        'कॉपर ऑक्सीक्लोराइड (Blitox 50) — 1 लीटर पानी में 3 ग्राम मिलाकर — हर 7–10 दिन में स्प्रे करें। '
        'या कृषि दुकान से मिलने वाला स्ट्रेप्टोमायसिन सल्फेट + कॉपर ऑक्सीक्लोराइड मिश्रण उपयोग करें। '
        'ऊपर से पानी मत दें — सिर्फ जड़ में दें। '
        'धब्बेदार पत्तियां तुरंत तोड़कर जला दें। '
        'गीली पत्तियों में खेत में जाने से बचें — बैक्टीरिया फैलता है। '
        'अगले मौसम में फसल चक्र अपनाएं — उसी जगह अलग फसल लगाएं।',

    'Pepper__bell___healthy':
        'फसल: मिर्ची\n'
        'मौसम सावधानी: जुलाई–सितंबर (खरीफ) में बैक्टीरियल और फफूंद रोगों के लिए विशेष ध्यान रखें।\n\n'
        'आपका मिर्च का पौधा स्वस्थ दिखता है — बढ़िया! '
        'सिर्फ जड़ में पानी दें। '
        'महीने में एक बार NPK (19:19:19) खाद दें। '
        'हर 3–4 दिन में पत्तियों का निचला हिस्सा जांचें — जल्दी धब्बे या कीड़े दिखें तो तुरंत उपाय करें।',

    'Potato___Early_blight':
        'फसल: आलू\n'
        'मौसम सावधानी: रबी मौसम (अक्टूबर–फरवरी) में आम। रोपाई के 30 दिन बाद से ध्यान रखें।\n\n'
        'पुरानी निचली पत्तियों पर गोल भूरे धब्बे (निशाने जैसे) दिख रहे हैं। '
        'सभी प्रभावित पत्तियां तोड़कर जला दें — जमीन पर मत छोड़ें। '
        'मैन्कोजेब 75% WP (Dithane M-45) — 1 लीटर पानी में 2.5 ग्राम — हर 10 दिन में स्प्रे करें। '
        'या क्लोरोथैलोनिल (Kavach) का उपयोग करें। '
        'पौधों के बीच 30–40 सेमी की दूरी रखें। '
        'हो सके तो ड्रिप सिंचाई का उपयोग करें। '
        'जड़ के पास सूखा भूसा डालें।',

    'Potato___Late_blight':
        'फसल: आलू\n'
        'मौसम सावधानी: ठंडे गीले मौसम में (नवंबर–जनवरी) सबसे ज्यादा खतरा। बारिश के बाद 48 घंटों में फैलता है।\n\n'
        'तुरंत करें — यह रोग 3–5 दिन में पूरी फसल बर्बाद कर सकता है। आज ही कदम उठाएं। '
        'पत्तियों पर गीले काले धब्बे और नीचे सफेद फफूंद दिख रही है — अभी उपाय करें। '
        'ज्यादा संक्रमित पौधों को तुरंत उखाड़कर जला दें — खाद में मत डालें। '
        'बचे पौधों पर तुरंत मेटालेक्सिल + मैन्कोजेब (Ridomil Gold) — 2.5 ग्राम प्रति लीटर — स्प्रे करें। '
        'हर 7 दिन में दोबारा स्प्रे करें। '
        'ऊपर से पानी मत दें। '
        'कटाई के बाद खेत से सभी पौधे अवशेष हटाएं।',

    'Potato___healthy':
        'फसल: आलू\n'
        'मौसम सावधानी: नवंबर–जनवरी में Late Blight के लिए खास सतर्क रहें — महाराष्ट्र में आलू का सबसे खतरनाक रोग।\n\n'
        'आपका आलू का पौधा स्वस्थ दिखता है — शाबाश! '
        'बढ़ते मौसम में हर 15 दिन में मैन्कोजेब (Dithane M-45) का निवारक स्प्रे करें। '
        'बारिश के बाद हर 3–4 दिन में पत्तियां जांचें। '
        'खेत में अच्छी जल निकासी सुनिश्चित करें — पानी जमा होने से रोग आता है।',

    'Tomato_Bacterial_spot':
        'फसल: टमाटर\n'
        'मौसम सावधानी: खरीफ (जून–अक्टूबर) में आम। बारिश और उमस भरी रातों के बाद तेजी से फैलता है।\n\n'
        'पत्तियों और फलों पर पीले किनारों वाले छोटे काले गीले धब्बे आ रहे हैं। '
        'कॉपर ऑक्सीक्लोराइड (Blitox 50) — 3 ग्राम प्रति लीटर — हर 7–10 दिन में स्प्रे करें। '
        'या स्थानीय कृषि दुकान से मिलने वाला बोर्डो मिश्रण (1%) उपयोग करें। '
        'संक्रमित पत्तियां सावधानी से हटाएं और खेत से दूर नष्ट करें। '
        'सिर्फ जड़ में पानी दें — पत्तियों पर कभी नहीं। '
        'एक पौधे से दूसरे पर जाने से पहले औजार ब्लीच घोल से साफ करें।',

    'Tomato_Early_blight':
        'फसल: टमाटर\n'
        'मौसम सावधानी: खरीफ (जुलाई–सितंबर) और रबी (नवंबर–जनवरी) में ठंडी रातों में दिखता है।\n\n'
        'नीचे की पुरानी पत्तियों पर गोल पीले-भूरे धब्बे पहले दिखते हैं। '
        'सभी प्रभावित पत्तियां तुरंत हटाएं और खेत से दूर नष्ट करें। '
        'मैन्कोजेब (Dithane M-45) — 2.5 ग्राम प्रति लीटर — हर 10 दिन में स्प्रे करें। '
        'या क्लोरोथैलोनिल (Kavach) का उपयोग करें। '
        'मिट्टी उड़ने से रोकने के लिए जड़ के पास सूखा भूसा डालें। '
        'हमेशा जड़ में पानी दें — ड्रिप सिंचाई सबसे अच्छी है।',

    'Tomato_Late_blight':
        'फसल: टमाटर\n'
        'मौसम सावधानी: ठंडे गीले मौसम में (अक्टूबर–जनवरी) सबसे ज्यादा खतरा। बारिश के बाद 1–2 दिन में फैलता है।\n\n'
        'तुरंत करें — पत्तियों पर चिकने काले धब्बे और नीचे सफेद फफूंद दिख रही है। यह बहुत तेजी से फैलता है। '
        'ज्यादा संक्रमित पौधों को तुरंत उखाड़कर जला दें — खाद में मत डालें। '
        'स्वस्थ पौधों पर तुरंत मेटालेक्सिल + मैन्कोजेब (Ridomil Gold) — 2.5 ग्राम प्रति लीटर — स्प्रे करें। '
        'हर 7 दिन में स्प्रे दोहराएं। '
        'ऊपर से पानी मत दें। '
        'कपड़ों पर बीजाणु चिपकते हैं — खेत में अनावश्यक जाने से बचें।',

    'Tomato_Leaf_Mold':
        'फसल: टमाटर\n'
        'मौसम सावधानी: संरक्षित/नेट हाउस टमाटर में सबसे ज्यादा। खुले में खरीफ (जुलाई–सितंबर) में ध्यान रखें।\n\n'
        'पत्तियों के ऊपर पीले धब्बे और नीचे जैतून-भूरी मखमली परत दिख रही है। '
        'यह 85% से ज्यादा नमी और कम हवा की वजह से होता है। '
        'नेट या शेड हो तो खोलें — हवा का आना-जाना जरूरी है। '
        'सभी प्रभावित पत्तियां हटाकर नष्ट करें। '
        'कॉपर ऑक्सीक्लोराइड (Blitox 50) — 3 ग्राम प्रति लीटर — या मैन्कोजेब स्प्रे करें। '
        'पौधों के बीच कम से कम 45–60 सेमी की दूरी रखें।',

    'Tomato_Septoria_leaf_spot':
        'फसल: टमाटर\n'
        'मौसम सावधानी: गर्म उमस भरे मौसम में (जुलाई–सितंबर) सबसे ज्यादा फैलता है।\n\n'
        'निचली पत्तियों से ऊपर की तरफ गहरे किनारों वाले छोटे गोल धब्बे फैल रहे हैं। '
        'प्रभावित पत्तियां तुरंत हटाएं और खेत से दूर नष्ट करें। '
        'मैन्कोजेब (Dithane M-45) — 2.5 ग्राम प्रति लीटर — हर 10–14 दिन में स्प्रे करें। '
        'या कॉपर ऑक्सीक्लोराइड (Blitox 50) का उपयोग करें। '
        'पानी देते समय पत्तियां न भीगें। '
        'लगातार 2 मौसम एक ही जगह टमाटर मत लगाएं — प्याज या पत्तागोभी के साथ फसल चक्र अपनाएं।',

    'Tomato_Spider_mites_Two_spotted_spider_mite':
        'फसल: टमाटर\n'
        'मौसम सावधानी: गर्म सूखे मौसम में (मार्च–जून और अक्टूबर–नोव्हेंबर) सबसे ज्यादा नुकसान।\n\n'
        'बहुत छोटे लालसर-भूरे माइट्स पत्तियों का रस चूस रहे हैं — पत्तियां फीकी, पीली और बारीक जाले वाली दिखती हैं। '
        'डाइकोफोल 18.5% EC या एबामेक्टिन 1.8% EC (Vertimec) — लेबल के अनुसार — स्प्रे करें। '
        'जैविक विकल्प: नीम तेल (5 मि.ली. प्रति लीटर) + कुछ बूंदें तरल साबुन पत्तियों के नीचे स्प्रे करें। '
        'पौधों को पर्याप्त पानी मिले — सूखे में माइट्स ज्यादा बढ़ते हैं। '
        'हर 5–7 दिन में कम से कम 3 बार स्प्रे करें। '
        'एक ही कीटनाशक बार-बार मत लगाएं — दो अलग-अलग दवाओं को बदल-बदलकर उपयोग करें।',

    'Tomato__Target_Spot':
        'फसल: टमाटर\n'
        'मौसम सावधानी: खरीफ (जुलाई–अक्टूबर) में गर्म उमस भरी परिस्थितियों में आम।\n\n'
        'पत्तियों पर अंदर वर्तुल वाले गोल भूरे धब्बे (निशाने जैसे) आ रहे हैं। '
        'प्रभावित पत्तियां तोड़कर जला दें। '
        'मैन्कोजेब (Dithane M-45) — 2.5 ग्राम प्रति लीटर — या टेबुकोनाज़ोल (Folicur) हर 10–14 दिन में स्प्रे करें। '
        'पौधों के बीच 45–60 सेमी दूरी रखें — अच्छी हवा जरूरी है। '
        'शाम को पानी देने से बचें — रात को पत्तियां गीली रहने से रोग बढ़ता है।',

    'Tomato__Tomato_YellowLeaf__Curl_Virus':
        'फसल: टमाटर\n'
        'मौसम सावधानी: सफेद मक्खियों से साल भर फैलता है — गर्म सूखे में (मार्च–जून, अक्टूबर–नवंबर) सबसे ज्यादा।\n\n'
        'पत्तियां ऊपर की तरफ मुड़ रही हैं, पीली पड़ रही हैं, पौधा बौना दिख रहा है। यह वायरस है — कोई दवा नहीं। '
        'संक्रमित पौधों को तुरंत उखाड़कर जला दें — स्वस्थ पौधों तक फैलने से रोकें। '
        'सफेद मक्खियां पकड़ने के लिए पीले चिपचिपे जाल पौधों के पास लगाएं। '
        'स्वस्थ पौधों पर इमिडाक्लोप्रिड (Confidor) — 0.3 मि.ली. प्रति लीटर — स्प्रे करें। '
        'रोपाई के बाद पहले 30 दिन पौधों को 40-मेश नायलॉन जाल से ढकें। '
        'अगले मौसम में TYLCV-प्रतिरोधी हाइब्रिड बीज खरीदें — कृषि दुकानदार से खासतौर पर पूछें।',

    'Tomato__Tomato_mosaic_virus':
        'फसल: टमाटर\n'
        'मौसम सावधानी: कभी भी आ सकता है। हाथों, औजारों और संक्रमित पौधों से फैलता है — कीड़ों से नहीं।\n\n'
        'पत्तियों पर पीले-हरे धब्बेदार निशान हैं और पौधा टेढ़ा या बौना दिखता है। यह लाइलाज वायरस है। '
        'संक्रमित पौधों को तुरंत उखाड़कर जला दें — खाद में मत डालें। '
        'संक्रमित पौधों को छूने के बाद साबुन से हाथ धोएं। '
        'सभी औजारों को 10% ब्लीच घोल से या उबलते पानी में डुबोकर साफ करें। '
        'टमाटर के पौधों के पास तंबाखू का सेवन न करें — Tobacco Mosaic Virus हाथों से टमाटर में जाता है। '
        'अगले मौसम में प्रमाणित रोगमुक्त पौधे और वायरस-प्रतिरोधी हाइब्रिड बीज उपयोग करें।',

    'Tomato_healthy':
        'फसल: टमाटर\n'
        'मौसम सावधानी: खरीफ मौसम में हर 15 दिन में मैन्कोजेब (Dithane M-45) का निवारक स्प्रे करें। सूखे महीनों में सफेद मक्खियों पर नजर रखें।\n\n'
        'आपका टमाटर का पौधा स्वस्थ दिखता है — शाबाश! '
        'सिर्फ जड़ में पानी दें। '
        'फल लगने के समय ज्यादा पोटेशियम वाला खाद (NPK 13:00:45) दें — उत्पादन बढ़ता है। '
        'हर 3–4 दिन में पत्तियों का निचला हिस्सा माइट्स, सफेद मक्खियों या शुरुआती धब्बों के लिए जांचें।',
  };
}