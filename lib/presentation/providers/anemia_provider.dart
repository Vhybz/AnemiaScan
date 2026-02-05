import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import '../../data/datasources/tflite_local_data_source.dart';
import '../../data/repositories/anemia_repository_impl.dart';
import '../../domain/usecases/analyze_image.dart';
import '../../domain/entities/anemia_result.dart';

class AnemiaProvider extends ChangeNotifier {
  Uint8List? _imageBytes;
  bool _loading = false;
  AnemiaResult? _result;
  final TfliteLocalDataSource _dataSource = TfliteLocalDataSource();
  late final AnalyzeImage _analyzeImage;

  AnemiaProvider() {
    final repo = AnemiaRepositoryImpl(localDataSource: _dataSource);
    _analyzeImage = AnalyzeImage(repo);
    _init();
  }

  Uint8List? get imageBytes => _imageBytes;
  bool get loading => _loading;
  AnemiaResult? get result => _result;

  Future<void> _init() async {
    await _dataSource.loadModel();
  }

  Future<bool> requestPermissions() async {
    final statusCamera = await Permission.camera.request();
    final statusStorage = await Permission.photos.request();
    return statusCamera.isGranted && (statusStorage.isGranted || statusStorage.isLimited);
  }

  Future<void> pickImage(ImageSource source) async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: source, imageQuality: 85);
    if (picked == null) return;
    final bytes = await picked.readAsBytes();
    _imageBytes = bytes;
    _result = null;
    notifyListeners();
  }

  void clearImage() {
    _imageBytes = null;
    _result = null;
    notifyListeners();
  }

  Future<void> analyze() async {
    if (_imageBytes == null) return;
    _loading = true;
    _result = null;
    notifyListeners();
    try {
      final res = await _analyzeImage.call(_imageBytes!);
      _result = res;
    } catch (e) {
      _result = AnemiaResult(hemoglobin: 0.0, risk: 'Error');
    }
    _loading = false;
    notifyListeners();
  }
}
