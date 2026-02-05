import 'dart:typed_data';
import '../../domain/entities/anemia_result.dart';
import '../../domain/repositories/anemia_repository.dart';
import '../datasources/tflite_local_data_source.dart';

class AnemiaRepositoryImpl implements AnemiaRepository {
  final TfliteLocalDataSource localDataSource;
  AnemiaRepositoryImpl({required this.localDataSource});

  @override
  Future<AnemiaResult> analyzeImage(Uint8List imageBytes) async {
    return localDataSource.runInference(imageBytes);
  }
}
