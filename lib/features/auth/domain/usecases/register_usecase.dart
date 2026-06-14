// ============================================
// Register UseCase
// ============================================

import '../repositories/auth_repository.dart';

class RegisterUseCase {
  final AuthRepository repository;

  RegisterUseCase(this.repository);

  Future<bool> call(String fullName, String email, String password) async {
    return await repository.register(fullName, email, password);
  }
}
