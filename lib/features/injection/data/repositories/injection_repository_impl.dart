// ============================================
// Injection Repository Implementation
// ============================================

import '../../../../core/network/api_client.dart';
import '../../domain/repositories/injection_repository.dart';

class InjectionRepositoryImpl implements InjectionRepository {
  final _dio = ApiClient().dio;

  @override
  Future<List> getInjections() async {
    final res = await _dio.get('/injections');
    return List.from(res.data['data']);
  }

  @override
  Future<List> getMedications() async {
    final res = await _dio.get('/medications');
    return List.from(res.data['data']);
  }

  @override
  Future<void> addInjection(Map data) async {
    await _dio.post('/injections', data: data);
  }

  @override
  Future<void> deleteInjection(int id) async {
    await _dio.delete('/injections/$id');
  }
}
