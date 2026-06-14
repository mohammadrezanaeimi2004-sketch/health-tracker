// ============================================
// Injection Repository Interface
// ============================================

abstract class InjectionRepository {
  Future<List> getInjections();
  Future<List> getMedications();
  Future<void> addInjection(Map data);
  Future<void> deleteInjection(int id);
}
