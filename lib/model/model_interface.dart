import 'dart:typed_data';

// Use conditional import: web (dart.library.html) will use the web implementation,
// otherwise use the mobile (native) implementation that depends on tflite.
import 'model_impl_mobile.dart'
    if (dart.library.html) 'model_impl_web.dart';

abstract class ModelImpl {
  Future<void> loadModel();
  /// Runs inference on raw image bytes and returns a probability [0.0 - 1.0].
  Future<double> run(Uint8List imageBytes);
}

final ModelImpl model = ModelImplImpl();
