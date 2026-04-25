import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

class ApiService {
  late Dio _dio;
  
  // Toggle this to true if you want to use the live backend during development
  static const bool useProductionInDev = false;

  static String get baseUrl {
    if (kReleaseMode || useProductionInDev) {
      return 'https://farmer-management-v1.onrender.com';
    }
    
    if (kIsWeb) {
      // For Flutter Web, localhost is usually correct
      return 'http://localhost:8081';
    } else {
      // For Android Emulator, 10.0.2.2 points to the host machine
      return 'http://10.0.2.2:8081';
    }
  }

  ApiService() {
    _dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    // Add interceptors for logging or error handling if needed
    _dio.interceptors.add(LogInterceptor(
      requestBody: true,
      responseBody: true,
    ));
  }

  Dio get dio => _dio;
}
