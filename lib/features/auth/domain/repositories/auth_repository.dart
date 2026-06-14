// ============================================
// Auth Repository Interface
// ============================================

abstract class AuthRepository {
  Future<bool> login(String email, String password);
  Future<bool> register(String fullName, String email, String password);
  Future<void> logout();
  Future<bool> isLoggedIn();
  Future<String?> getToken();
}
