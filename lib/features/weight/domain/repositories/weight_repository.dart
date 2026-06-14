// ============================================
// Weight Repository Interface
// ============================================

abstract class WeightRepository {
  Future<List> getWeights();
  Future<void> addWeight(Map data);
  Future<void> deleteWeight(int id);
}
