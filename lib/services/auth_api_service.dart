import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/api_models.dart';
import 'api_logger.dart';

class AuthApiService {
  static const String _baseUrl = 'https://fake.jsonmockapi.com';

  /// Login API call
  Future<ApiModel> login({
    required String email,
    required String password,
  }) async {
    try {
      final requestBody = {
        'email': email,
        'password': password,
      };

      ApiLogger.logRequest('$_baseUrl/auth/login', requestBody);

      final response = await http.post(
        Uri.parse('$_baseUrl/auth/login'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode(requestBody),
      ).timeout(const Duration(seconds: 30));

      if (response.statusCode == 200) {
        ApiLogger.logSuccess('POST /auth/login', response.body);
        final apiModel = apiModelFromJson(response.body);
        return apiModel;
      } else if (response.statusCode == 401) {
        ApiLogger.logError('POST /auth/login', 'Unauthorized - Invalid credentials');
        throw Exception('❌ Invalid email or password');
      } else if (response.statusCode == 404) {
        ApiLogger.logError('POST /auth/login', 'User not found');
        throw Exception('❌ User not found');
      } else {
        ApiLogger.logError('POST /auth/login', 'Status code: ${response.statusCode}');
        throw Exception('❌ Login failed: ${response.statusCode}\n${response.body}');
      }
    } on http.ClientException catch (e) {
      ApiLogger.logNetworkError(e.message);
      throw Exception('🌐 Network error: ${e.message}');
    } catch (e) {
      ApiLogger.logError('POST /auth/login', e.toString());
      throw Exception('⚠️ Error: $e');
    }
  }
}
