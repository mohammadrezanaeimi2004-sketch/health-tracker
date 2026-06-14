// ============================================
// Get Injections UseCase
// ============================================

import '../repositories/injection_repository.dart';

class GetInjectionsUseCase {
  final InjectionRepository repository;
  GetInjectionsUseCase(this.repository);

  // Fetch injections and medications together
  Future<Map<String, List>> call() async {
    final injections = await repository.getInjections();
    final medications = await repository.getMedications();
    return {
      'injections': injections,
      'medications': medications,
    };
  }
}
