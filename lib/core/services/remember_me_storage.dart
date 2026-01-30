import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../const/shared_preferences_labels.dart';

/// Persists and restores email/password for "Remember me" on the login screen.
/// Uses secure storage so credentials survive app restarts and logout.
class RememberMeStorage {
  RememberMeStorage() : _storage = const FlutterSecureStorage();

  final FlutterSecureStorage _storage;

  /// Saves email and password for pre-fill after logout.
  Future<void> saveCredentials({
    required String email,
    required String password,
  }) async {
    await _storage.write(key: rememberMeEmailKey, value: email);
    await _storage.write(key: rememberMePasswordKey, value: password);
  }

  /// Loads previously saved credentials, or null if none.
  Future<({String? email, String? password})> loadCredentials() async {
    final email = await _storage.read(key: rememberMeEmailKey);
    final password = await _storage.read(key: rememberMePasswordKey);
    return (email: email, password: password);
  }

  /// Removes saved credentials (e.g. when user unchecks "Remember me" and logs in).
  Future<void> clearCredentials() async {
    await _storage.delete(key: rememberMeEmailKey);
    await _storage.delete(key: rememberMePasswordKey);
  }
}
