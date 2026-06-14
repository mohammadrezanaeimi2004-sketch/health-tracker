// ============================================
// Medication Repository Implementation
// ============================================

import '../../../../core/network/api_client.dart';
import '../../domain/repositories/medication_repository.dart';

class MedicationRepositoryImpl implements MedicationRepository {
  final _dio = ApiClient().dio;

  @override
  Future<List> getMedications() async {
    final res = await _dio.get('/medications');
    return List.from(res.data['data']);
  }

  @override
  Future<void> addMedication(Map data) async {
    await _dio.post('/medications', data: data);
  }

  @override
  Future<void> deleteMedication(int id) async {
    await _dio.delete('/medications/$id');
  }
}
