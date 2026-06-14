// ============================================
// Get Medications UseCase
// ============================================

import '../repositories/medication_repository.dart';

class GetMedicationsUseCase {
  final MedicationRepository repository;
  GetMedicationsUseCase(this.repository);

  Future<List> call() async {
    return await repository.getMedications();
  }
}
