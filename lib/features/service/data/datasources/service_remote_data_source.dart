import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:lavendera/core/error/api_error_handler.dart';
import 'package:lavendera/core/models/pagination_model.dart';
import 'package:lavendera/core/network/api_client.dart';
import 'package:lavendera/features/service/data/models/service_model.dart';

class ServiceRemoteDataSource {
  final ApiClient apiClient;
  ServiceRemoteDataSource({required this.apiClient});

  Future<PaginatedResult<ServiceModel>> getServices({
    String? search,
    String? categoryId,
    int page = 1,
    int limit = 10,
  }) async {
    try {
      final response = await apiClient.get(
        '/services',
        queryParameters: {
          if (search != null && search.isNotEmpty) 'search': search,
          if (categoryId != null && categoryId.isNotEmpty)
            'category_id': categoryId,
          'page': page,
          'limit': limit,
        },
      );
      debugPrint('Get Services Result: ${response.data}');
      final List list = response.data['data'] ?? [];
      final models = list.map((json) => ServiceModel.fromJson(json)).toList();
      Pagination? pagination;
      if (response.data['meta'] != null &&
          response.data['meta']['pagination'] != null) {
        pagination = Pagination.fromJson(response.data['meta']['pagination']);
      }
      return PaginatedResult<ServiceModel>(
        data: models,
        pagination: pagination,
      );
    } on DioException catch (e) {
      debugPrint('Status code: ${e.response?.statusCode}');
      debugPrint('Response error: ${e.response?.data}');
      throw ApiErrorHandler.fromDioException(e);
    }
  }

  Future<ServiceModel> getServiceById(String id) async {
    try {
      final response = await apiClient.get('/services/$id');
      debugPrint('Get Service By Id Result: ${response.data}');
      return ServiceModel.fromJson(response.data['data']);
    } on DioException catch (e) {
      debugPrint('Status code: ${e.response?.statusCode}');
      debugPrint('Response error: ${e.response?.data}');
      throw ApiErrorHandler.fromDioException(e);
    }
  }

  Future<ServiceModel> createService(Map<String, dynamic> body) async {
    try {
      final response = await apiClient.post('/services', data: body);
      debugPrint('Create Service Result: ${response.data}');
      return ServiceModel.fromJson(response.data['data']);
    } on DioException catch (e) {
      debugPrint('Status code: ${e.response?.statusCode}');
      debugPrint('Response error: ${e.response?.data}');
      throw ApiErrorHandler.fromDioException(e);
    }
  }

  Future<ServiceModel> updateService(
    String id,
    Map<String, dynamic> body,
  ) async {
    try {
      final response = await apiClient.patch('/services/$id', data: body);
      debugPrint('Update Service Result: ${response.data}');
      return ServiceModel.fromJson(response.data['data']);
    } on DioException catch (e) {
      debugPrint('Status code: ${e.response?.statusCode}');
      debugPrint('Response error: ${e.response?.data}');
      throw ApiErrorHandler.fromDioException(e);
    }
  }

  Future<void> deleteService(String id) async {
    try {
      final response = await apiClient.delete('/services/$id');
      debugPrint('Delete Service Result: ${response.data}');
    } on DioException catch (e) {
      debugPrint('Status code: ${e.response?.statusCode}');
      debugPrint('Response error: ${e.response?.data}');
      throw ApiErrorHandler.fromDioException(e);
    }
  }
}
