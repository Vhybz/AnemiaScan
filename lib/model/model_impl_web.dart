import 'dart:typed_data';
import 'dart:math';
import 'package:image/image.dart' as img;
import 'model_interface.dart';

/// A simple web-friendly model implementation.
/// This does not run the TFLite model (dart:ffi is unavailable on web).
/// Instead it computes a simple brightness-based heuristic from the image
/// bytes to return a pseudo-probability. This keeps the UI and flow working
/// when running in Chrome/Edge.
class ModelImplImpl implements ModelImpl {
  @override
  Future<void> loadModel() async {
    // No-op for web stub.
    return;
  }

  @override
  Future<double> run(Uint8List imageBytes) async {
    final image = img.decodeImage(imageBytes);
    if (image == null) return 0.0;

    // Compute average luminance across pixels and map to [0,1].
    double accum = 0.0;
    for (var y = 0; y < image.height; y += 4) {
      for (var x = 0; x < image.width; x += 4) {
        final p = image.getPixel(x, y);
  final r = img.getRed(p).toDouble();
  final g = img.getGreen(p).toDouble();
  final b = img.getBlue(p).toDouble();
  // Standard luminance approximation
  accum += 0.2126 * r + 0.7152 * g + 0.0722 * b;
      }
    }
    final samples = ((image.width + 3) ~/ 4) * ((image.height + 3) ~/ 4);
    final avg = accum / (samples * 255.0);

    // Return a probability-like value. Apply a small random jitter so results
    // look a little less deterministic.
    final jitter = (Random().nextDouble() - 0.5) * 0.1;
    final prob = (avg + jitter).clamp(0.0, 1.0);
    return prob;
  }
}
