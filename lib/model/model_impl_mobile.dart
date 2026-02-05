import 'dart:typed_data';
import 'package:tflite_flutter/tflite_flutter.dart';
import 'package:image/image.dart' as img;
import 'model_interface.dart';

class ModelImplImpl implements ModelImpl {
  Interpreter? _interpreter;

  @override
  Future<void> loadModel() async {
    _interpreter ??= await Interpreter.fromAsset('anemia_model.tflite');
  }

  @override
  Future<double> run(Uint8List imageBytes) async {
    // Decode image and resize to 160x160 as the tflite model expects.
    final imageInput = img.decodeImage(imageBytes);
    if (imageInput == null) return 0.0;
    final resized = img.copyResize(imageInput, width: 160, height: 160);

    var input = List.generate(
      1,
      (_) => List.generate(
        160,
        (y) => List.generate(160, (x) {
          final pixel = resized.getPixel(x, y);
          final r = img.getRed(pixel) / 255.0;
          final g = img.getGreen(pixel) / 255.0;
          final b = img.getBlue(pixel) / 255.0;
          return [r, g, b];
        }),
      ),
    );

    var output = List.generate(1, (_) => List.filled(1, 0.0));

    _interpreter!.run(input, output);

    return (output[0][0] as num).toDouble();
  }
}
