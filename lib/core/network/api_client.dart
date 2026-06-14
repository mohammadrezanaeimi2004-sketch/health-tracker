// ============================================
// API Client — Dio singleton with automatic JWT injection
// ============================================

import 'package:dio/dio.dart';
import 'package:hive_flutter/hive_flutter.dart';

class ApiClient {
  // Singleton
  static final ApiClient _instance = ApiClient._internal();
  factory ApiClient() => _instance;

  late final Dio dio;
  final Box _box = Hive.box('auth');

  ApiClient._internal() {
    dio = Dio(BaseOptions(
      baseUrl: 'http://localhost:5000/api',
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      headers: {'Content-Type': 'application/json'},
    ));

    // Attach JWT token to every request
    dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) {
        final token = _box.get('token');
        if (token != null) {
          options.headers['Authorization'] = 'Bearer $token';
        }
        handler.next(options);
      },
    ));

    // Debug logging
    dio.interceptors.add(
      LogInterceptor(requestBody: true, responseBody: true),
    );
  }
}
