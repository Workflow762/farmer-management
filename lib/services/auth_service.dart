import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/login_response.dart';
import 'api_service.dart';

class AuthService {
  final ApiService _apiService = ApiService();

  // Login Method
  Future<LoginResponse> login(String identifier, String password) async {
    try {
      final response = await _apiService.dio.post(
        '/api/auth/login',
        data: {
          'identifier': identifier,
          'password': password,
        },
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final loginResponse = LoginResponse.fromJson(response.data);
        
        if (loginResponse.success && loginResponse.token != null) {
          await _saveToken(loginResponse.token!);
        }
        
        return loginResponse;
      } else {
        return LoginResponse(
          success: false,
          message: 'Login failed: ${response.statusCode}',
        );
      }
    } on DioException catch (e) {
      String errorMessage = 'An error occurred';
      if (e.response != null && e.response?.data != null) {
        errorMessage = e.response?.data['message'] ?? 'Login failed';
      } else {
        errorMessage = 'Network error: ${e.message}';
      }
      return LoginResponse(success: false, message: errorMessage);
    } catch (e) {
      return LoginResponse(success: false, message: 'Unexpected error: $e');
    }
  }

  // Signup Method
  Future<Map<String, dynamic>> signup({
    required String firstName,
    required String lastName,
    required String email,
    required String mobile,
    required String password,
  }) async {
    try {
      final response = await _apiService.dio.post(
        '/api/auth/signup',
        data: {
          'firstName': firstName,
          'lastName': lastName,
          'userEmail': email,
          'mobileNo': mobile,
          'password': password,
        },
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return {'success': true, 'message': response.data['message'] ?? 'Signup successful'};
      } else {
        return {'success': false, 'message': 'Signup failed: ${response.statusCode}'};
      }
    } on DioException catch (e) {
      String errorMessage = 'An error occurred';
      if (e.response != null && e.response?.data != null) {
        errorMessage = e.response?.data['message'] ?? 'Signup failed';
      } else {
        errorMessage = 'Network error: ${e.message}';
      }
      return {'success': false, 'message': errorMessage};
    } catch (e) {
      return {'success': false, 'message': 'Unexpected error: $e'};
    }
  }

  // Save Token
  Future<void> _saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('jwt_token', token);
  }

  // Get Token
  Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('jwt_token');
  }

  // Logout
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('jwt_token');
  }
}
