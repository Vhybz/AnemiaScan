import '../../domain/entities/anemia_result.dart';

class AnemiaResultModel extends AnemiaResult {
  AnemiaResultModel({required super.hemoglobin, required super.risk});

  factory AnemiaResultModel.fromMap(Map<String, dynamic> m) {
    return AnemiaResultModel(
      hemoglobin: (m['hemoglobin'] as num).toDouble(),
      risk: m['risk'] as String,
    );
  }

  Map<String, dynamic> toMap() => {
        'hemoglobin': hemoglobin,
        'risk': risk,
      };
}
