// ============================================
// Symptom Repository Implementation
// ============================================

import '../../../../core/network/api_client.dart';
import '../../domain/repositories/symptom_repository.dart';

class SymptomRepositoryImpl implements SymptomRepository {
  final _dio = ApiClient().dio;

  @override
  Future<List> getSymptoms() async {
    final res = await _dio.get('/symptoms');
    return List.from(res.data['data']);
  }

  @override
  Future<void> addSymptom(Map data) async {
    await _dio.post('/symptoms', data: data);
  }

  @override
  Future<void> deleteSymptom(int id) async {
    await _dio.delete('/symptoms/$id');
  }
}
