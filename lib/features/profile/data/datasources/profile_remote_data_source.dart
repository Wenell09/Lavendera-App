import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:lavendera/core/error/api_error_handler.dart';
import 'package:lavendera/core/network/api_client.dart';
import 'package:lavendera/features/profile/data/models/profile_model.dart';

class ProfileRemoteDataSource {
  final ApiClient apiClient;
  ProfileRemoteDataSource({required this.apiClient});

  Future<ProfileModel> getProfile() async {
    try {
      final response = await apiClient.get('/profile');
      debugPrint('Get Profile Result: ${response.data}');
      return ProfileModel.fromJson(response.data['data']);
    } on DioException catch (e) {
      debugPrint('Status code: ${e.response?.statusCode}');
      debugPrint('Response error: ${e.response?.data}');
      throw ApiErrorHandler.fromDioException(e);
    }
  }
}
