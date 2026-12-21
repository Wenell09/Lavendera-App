import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:lavendera/core/error/api_error_handler.dart';
import 'package:lavendera/core/models/pagination_model.dart';
import 'package:lavendera/core/network/api_client.dart';
import 'package:lavendera/features/customer/data/models/customer_model.dart';

class CustomerRemoteDataSource {
  final ApiClient apiClient;
  CustomerRemoteDataSource({required this.apiClient});

  Future<CustomerModel> createCustomer(Map<String, dynamic> body) async {
    try {
      final response = await apiClient.post('/customers', data: body);
      debugPrint('Create Customer Result: ${response.data}');
      return CustomerModel.fromJson(response.data['data']);
    } on DioException catch (e) {
      debugPrint('Status code: ${e.response?.statusCode}');
      debugPrint('Response error: ${e.response?.data}');
      throw ApiErrorHandler.fromDioException(e);
    }
  }

  Future<PaginatedResult<CustomerModel>> getCustomers({
    String? search,
    int page = 1,
    int limit = 10,
  }) async {
    try {
      final response = await apiClient.get(
        '/customers',
        queryParameters: {
          if (search != null && search.isNotEmpty) 'search': search,
          'page': page,
          'limit': limit,
        },
      );
      debugPrint('Get Customers Result: ${response.data}');
      final List list = response.data['data'] ?? [];
      final models = list.map((json) => CustomerModel.fromJson(json)).toList();
      Pagination? pagination;
      if (response.data['meta'] != null &&
          response.data['meta']['pagination'] != null) {
        pagination = Pagination.fromJson(response.data['meta']['pagination']);
      }
      return PaginatedResult<CustomerModel>(
        data: models,
        pagination: pagination,
      );
    } on DioException catch (e) {
      debugPrint('Status code: ${e.response?.statusCode}');
      debugPrint('Response error: ${e.response?.data}');
      throw ApiErrorHandler.fromDioException(e);
    }
  }

  Future<CustomerModel> getCustomerById(String id) async {
    try {
      final response = await apiClient.get('/customers/$id');
      debugPrint('Get Customer By Id Result: ${response.data}');
      return CustomerModel.fromJson(response.data['data']);
    } on DioException catch (e) {
      debugPrint('Status code: ${e.response?.statusCode}');
      debugPrint('Response error: ${e.response?.data}');
      throw ApiErrorHandler.fromDioException(e);
    }
  }

  Future<CustomerModel> updateCustomer(
    String id,
    Map<String, dynamic> body,
  ) async {
    try {
      final response = await apiClient.patch('/customers/$id', data: body);
      debugPrint('Update Customer Result: ${response.data}');
      return CustomerModel.fromJson(response.data['data']);
    } on DioException catch (e) {
      debugPrint('Status code: ${e.response?.statusCode}');
      debugPrint('Response error: ${e.response?.data}');
      throw ApiErrorHandler.fromDioException(e);
    }
  }

  Future<void> deleteCustomer(String id) async {
    try {
      final response = await apiClient.delete('/customers/$id');
      debugPrint('Delete Customer Result: ${response.data}');
    } on DioException catch (e) {
      debugPrint('Status code: ${e.response?.statusCode}');
      debugPrint('Response error: ${e.response?.data}');
      throw ApiErrorHandler.fromDioException(e);
    }
  }
}
