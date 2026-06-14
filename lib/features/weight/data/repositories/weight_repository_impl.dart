// ============================================
// Weight Repository Implementation
// ============================================

import '../../../../core/network/api_client.dart';
import '../../domain/repositories/weight_repository.dart';

class WeightRepositoryImpl implements WeightRepository {
  final _dio = ApiClient().dio;

  @override
  Future<List> getWeights() async {
    final res = await _dio.get('/weights');
    return List.from(res.data['data']);
  }

  @override
  Future<void> addWeight(Map data) async {
    await _dio.post('/weights', data: data);
  }

  @override
  Future<void> deleteWeight(int id) async {
    await _dio.delete('/weights/$id');
  }
}
