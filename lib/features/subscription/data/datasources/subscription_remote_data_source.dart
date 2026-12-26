import 'package:dio/dio.dart';
import 'package:lavendera/core/error/api_error_handler.dart';
import 'package:lavendera/core/network/api_client.dart';
import 'package:lavendera/features/subscription/data/models/plans_model.dart';
import 'package:lavendera/features/subscription/data/models/subscription_model.dart';
import 'package:material_ui/material_ui.dart';

class SubscriptionRemoteDataSource {
  final ApiClient apiClient;
  SubscriptionRemoteDataSource({required this.apiClient});

  Future<List<PlansModel>> getPlans() async {
    try {
      final response = await apiClient.get("/plans");
      debugPrint("result get plans: ${response.data}");
      final List list = response.data['data'] ?? [];
      final models = list.map((json) => PlansModel.fromJson(json)).toList();
      return models;
    } on DioException catch (e) {
      debugPrint('Status code: ${e.response?.statusCode}');
      debugPrint('Response error: ${e.response?.data}');
      throw ApiErrorHandler.fromDioException(e);
    }
  }

  Future<SubscriptionModel> getSubscription() async {
    try {
      final response = await apiClient.get("/subscription");
      debugPrint("result get subscription: ${response.data}");
      final result = response.data["data"];
      return SubscriptionModel.fromJson(result);
    } on DioException catch (e) {
      debugPrint('Status code: ${e.response?.statusCode}');
      debugPrint('Response error: ${e.response?.data}');
      throw ApiErrorHandler.fromDioException(e);
    }
  }
}
