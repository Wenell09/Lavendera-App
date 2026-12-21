import 'package:dio/dio.dart';
import 'package:lavendera/core/error/api_error_handler.dart';
import 'package:lavendera/core/network/api_client.dart';
import 'package:material_ui/material_ui.dart';

class AuthRemoteDataSource {
  final ApiClient apiClient;

  AuthRemoteDataSource({required this.apiClient});

  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await apiClient.post(
        '/auth/login',
        data: {'email': email, 'password': password},
      );
      final data = response.data['data'];
      final token = data['token'];
      final role = data['user']['role'];
      final id = data['user']['id'];
      return {'id': id, 'token': token, 'role': role};
    } on DioException catch (e) {
      debugPrint('Status code: ${e.response?.statusCode}');
      debugPrint('Response error: ${e.response?.data}');
      throw ApiErrorHandler.fromDioException(e);
    }
  }

  Future<void> register({required Map<String, dynamic> data}) async {
    try {
      final response = await apiClient.post('/auth/register', data: data);
      debugPrint('Registration successful: ${response.data}');
    } on DioException catch (e) {
      debugPrint('Status code: ${e.response?.statusCode}');
      debugPrint('Response error: ${e.response?.data}');
      throw ApiErrorHandler.fromDioException(e);
    }
  }
}
