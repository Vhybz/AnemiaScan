import 'dart:typed_data';
import '../entities/anemia_result.dart';
import '../repositories/anemia_repository.dart';

class AnalyzeImage {
  final AnemiaRepository repository;
  AnalyzeImage(this.repository);

  Future<AnemiaResult> call(Uint8List imageBytes) async {
    return repository.analyzeImage(imageBytes);
  }
}
