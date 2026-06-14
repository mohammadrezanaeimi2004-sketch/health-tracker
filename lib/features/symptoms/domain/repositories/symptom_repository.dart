// ============================================
// Symptom Repository Interface
// ============================================

abstract class SymptomRepository {
  Future<List> getSymptoms();
  Future<void> addSymptom(Map data);
  Future<void> deleteSymptom(int id);
}
