// ============================================
// Medication Repository Interface
// ============================================

abstract class MedicationRepository {
  Future<List> getMedications();
  Future<void> addMedication(Map data);
  Future<void> deleteMedication(int id);
}
