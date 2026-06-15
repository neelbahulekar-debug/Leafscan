// lib/services/leaf_validator.dart
//
// LeafValidator — multi-layer heuristic leaf detection
// Validates that a captured image is actually a plant leaf before
// running TFLite inference, avoiding false positives from green
// non-leaf objects (plastic bags, grass, walls, fabric, cucumbers, etc.)
//
// Usage:
//   final result = LeafValidator.validate(image);
//   if (!result.isLeaf) {
//     showError(result.reason);
//     return;
//   }

import 'package:image/image.dart' as img;

/// Result returned by [LeafValidator.validate].
class LeafValidationResult {
  final bool isLeaf;

  /// Human-readable rejection reason (null when [isLeaf] is true).
  final String? reason;

  /// Diagnostic stats — useful for debugging / tuning thresholds.
  final LeafStats stats;

  const LeafValidationResult({
    required this.isLeaf,
    this.reason,
    required this.stats,
  });
}

/// Intermediate pixel statistics computed from the image.
class LeafStats {
  final double greenRatio;
  final double meanHue;
  final double hueVariance;
  final double satVariance;
  final double brightVariance;
  final double edgeDensity;

  const LeafStats({
    required this.greenRatio,
    required this.meanHue,
    required this.hueVariance,
    required this.satVariance,
    required this.brightVariance,
    required this.edgeDensity,
  });

  @override
  String toString() =>
      'LeafStats(greenRatio: ${greenRatio.toStringAsFixed(3)}, '
      'meanHue: ${meanHue.toStringAsFixed(1)}, '
      'hueVar: ${hueVariance.toStringAsFixed(3)}, '
      'satVar: ${satVariance.toStringAsFixed(3)}, '
      'brightVar: ${brightVariance.toStringAsFixed(4)}, '
      'edgeDensity: ${edgeDensity.toStringAsFixed(3)})';
}

class LeafValidator {
  // ─── Thresholds ──────────────────────────────────────────────────────────
  //
  // Tune these if you observe false-negatives (real leaves rejected) or
  // false-positives (non-leaves accepted) during field testing.

  /// Minimum fraction of pixels that must fall in the plant-green HSV range.
  static const double _minGreenRatio = 0.12;

  /// Hue range (degrees) accepted as "plant green".
  /// 45° = yellow-green, 165° = deep forest green.
  static const double _minLeafHue = 45.0;
  static const double _maxLeafHue = 165.0;

  /// Minimum saturation for a pixel to count as green.
  static const double _minSat = 0.15;

  /// Minimum brightness (value) for a pixel to count as green.
  static const double _minVal = 0.10;

  /// If BOTH brightness AND saturation variance are below this, the surface
  /// is too uniform to be a real leaf → kills plastic bags, painted walls,
  /// solid-colour cloth.
  static const double _uniformityThreshold = 0.003;

  /// Edge density ceiling — above this the image is too chaotic (grass,
  /// shredded leaves, cluttered background).
  static const double _maxEdgeDensity = 0.55;

  /// Edge density floor combined with a brightness check — below this the
  /// surface is too smooth (cucumbers, glass bottles, glossy fabric).
  static const double _minEdgeDensityForSmoothCheck = 0.04;
  static const double _maxBrightVarianceForSmoothCheck = 0.008;

  // ─── Public API ──────────────────────────────────────────────────────────

  /// Validates whether [image] contains a plant leaf.
  ///
  /// The image is downsampled to 64 × 64 internally for speed; the caller
  /// should pass the full captured image — no pre-processing needed.
  static LeafValidationResult validate(img.Image image) {
    final stats = _computeStats(image);
    final reason = _firstFailingRule(stats);
    return LeafValidationResult(
      isLeaf: reason == null,
      reason: reason,
      stats: stats,
    );
  }

  // ─── Stats computation ───────────────────────────────────────────────────

  static LeafStats _computeStats(img.Image image) {
    // Downsample once — 64×64 is enough for heuristics and is very fast.
    final small = img.copyResize(image, width: 64, height: 64);

    int greenPixels = 0;
    const int total = 64 * 64;

    final List<double> hues = [];
    final List<double> sats = [];
    final List<double> brights = [];

    for (int y = 0; y < 64; y++) {
      for (int x = 0; x < 64; x++) {
        final pixel = small.getPixel(x, y);
        final r = pixel.r.toInt() / 255.0;
        final g = pixel.g.toInt() / 255.0;
        final b = pixel.b.toInt() / 255.0;

        final hsv = _rgbToHsv(r, g, b);
        final h = hsv[0];
        final s = hsv[1];
        final v = hsv[2];

        if (h >= _minLeafHue && h <= _maxLeafHue && s > _minSat && v > _minVal) {
          greenPixels++;
          hues.add(h);
          sats.add(s);
          brights.add(v);
        }
      }
    }

    return LeafStats(
      greenRatio: greenPixels / total,
      meanHue: _mean(hues),
      hueVariance: _variance(hues),
      satVariance: _variance(sats),
      brightVariance: _variance(brights),
      edgeDensity: _edgeDensity(small),
    );
  }

  // ─── Validation rules ────────────────────────────────────────────────────

  /// Returns the first failing rule's human-readable message, or null if all
  /// rules pass (i.e. the image is a valid leaf).
  static String? _firstFailingRule(LeafStats s) {
    // Rule 1 — Enough plant-green pixels present
    if (s.greenRatio < _minGreenRatio) {
      return 'No leaf detected. Please point the camera directly at a leaf.';
    }

    // Rule 2 — Surface must not be too uniform
    // Kills: plastic bags, painted walls, solid fabric, uniform green objects.
    if (s.brightVariance < _uniformityThreshold &&
        s.satVariance < _uniformityThreshold) {
      return 'The surface looks too uniform. Make sure it\'s a real leaf, '
          'not a bag, wall, or fabric.';
    }

    // Rule 3 — Reject grass and cluttered scenes
    // Grass / hay / dense foliage produces extremely high edge density.
    if (s.edgeDensity > _maxEdgeDensity) {
      return 'Too much clutter in the frame. Photograph a single leaf '
          'up close and clearly.';
    }

    // Rule 4 — Reject smooth non-leaf green objects
    // Cucumbers, bottles, glossy cloth: low edge density + low brightness variance.
    if (s.edgeDensity < _minEdgeDensityForSmoothCheck &&
        s.brightVariance < _maxBrightVarianceForSmoothCheck) {
      return 'The surface is too smooth to be a leaf. '
          'Move the camera closer to the leaf texture.';
    }

    // Rule 5 — Mean hue must sit in the plant-green band
    // Rejects neon / lime green objects that technically pass the hue-per-pixel
    // filter but whose average hue drifts outside the expected plant range.
    if (s.meanHue < _minLeafHue || s.meanHue > _maxLeafHue) {
      return 'The green colour doesn\'t match a plant leaf. '
          'Please photograph an actual leaf.';
    }

    return null; // All rules passed ✅
  }

  // ─── Math helpers ────────────────────────────────────────────────────────

  /// Converts sRGB (0–1 each) to HSV.
  /// Returns [hue (0–360), saturation (0–1), value (0–1)].
  static List<double> _rgbToHsv(double r, double g, double b) {
    final double max = [r, g, b].reduce((a, b) => a > b ? a : b);
    final double min = [r, g, b].reduce((a, b) => a < b ? a : b);
    final double delta = max - min;

    double h = 0, s = 0;
    final double v = max;

    if (delta > 0.0001) {
      s = delta / max;
      if (max == r) {
        h = 60.0 * (((g - b) / delta) % 6);
      } else if (max == g) {
        h = 60.0 * (((b - r) / delta) + 2);
      } else {
        h = 60.0 * (((r - g) / delta) + 4);
      }
      if (h < 0) h += 360.0;
    }
    return [h, s, v];
  }

  static double _mean(List<double> vals) {
    if (vals.isEmpty) return 0;
    return vals.reduce((a, b) => a + b) / vals.length;
  }

  static double _variance(List<double> vals) {
    if (vals.isEmpty) return 0;
    final m = _mean(vals);
    return vals.fold(0.0, (acc, v) => acc + (v - m) * (v - m)) / vals.length;
  }

  /// Simple Sobel-lite gradient on the green channel, computed on a 64×64
  /// downsampled image. Returns the fraction of pixels that are "edges".
  static double _edgeDensity(img.Image small) {
    int edges = 0;
    int total = 0;

    for (int y = 1; y < 63; y++) {
      for (int x = 1; x < 63; x++) {
        final gc = small.getPixel(x, y).g.toInt();
        final gr = small.getPixel(x + 1, y).g.toInt();
        final gd = small.getPixel(x, y + 1).g.toInt();

        if ((gc - gr).abs() + (gc - gd).abs() > 25) edges++;
        total++;
      }
    }

    return total > 0 ? edges / total : 0.0;
  }
}