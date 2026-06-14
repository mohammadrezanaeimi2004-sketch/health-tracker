// ============================================
// Biometric Auth Service
// ============================================

import 'package:local_auth/local_auth.dart';

class BiometricService {
  static final _auth = LocalAuthentication();

  // Check if biometric is available on device
  static Future<bool> isAvailable() async {
    return await _auth.canCheckBiometrics;
  }

  // Authenticate with fingerprint or face
  static Future<bool> authenticate() async {
    try {
      return await _auth.authenticate(
        localizedReason: 'Scan your fingerprint or face to login',
      );
    } catch (e) {
      return false;
    }
  }
}
