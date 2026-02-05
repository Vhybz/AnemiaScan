import 'dart:typed_data';
import '../entities/anemia_result.dart';

abstract class AnemiaRepository {
  Future<AnemiaResult> analyzeImage(Uint8List imageBytes);
}
