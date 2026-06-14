// ============================================
// Auth Repository Implementation - Dio & Hive
// ============================================

import 'package:dio/dio.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../../../../core/network/api_client.dart';
import '../../domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final Dio _dio = ApiClient().dio;
  final Box _box = Hive.box('auth');

  // Login user
  @override
  Future<bool> login(String email, String password) async {
    try {
      final response = await _dio.post('/login', data: {
        'email': email,
        'password': password,
      });

      if (response.data.containsKey('token')) {
        _box.put('token', response.data['token']);
        _box.put('isLoggedIn', true);
        _box.put('user_id', response.data['id']);
        return true;
      }
      return false;
    } catch (e) {
      return false;
    }
  }

  // Register user
  @override
  Future<bool> register(String fullName, String email, String password) async {
    try {
      final response = await _dio.post('/register', data: {
        'full_name': fullName,
        'email': email,
        'password': password,
      });

      if (response.data.containsKey('token')) {
        _box.put('token', response.data['token']);
        _box.put('isLoggedIn', true);
        _box.put('user_id', response.data['id']);
        return true;
      }
      return false;
    } catch (e) {
      return false;
    }
  }

  // Logout - clear all stored data
  @override
  Future<void> logout() async {
    _box.clear();
  }

  // Check login status
  @override
  Future<bool> isLoggedIn() async {
    return _box.get('isLoggedIn', defaultValue: false);
  }

  // Get JWT token
  @override
  Future<String?> getToken() async {
    return _box.get('token');
  }
}
