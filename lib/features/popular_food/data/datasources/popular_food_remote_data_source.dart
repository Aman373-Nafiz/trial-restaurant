import '../../../../core/network/api_client.dart';
import '../../../../models/popular_foods.dart';

abstract class PopularFoodRemoteDataSource {
  Future<List<PopularFood>> getPopularFoods();
}

class PopularFoodRemoteDataSourceImpl implements PopularFoodRemoteDataSource {
  final ApiClient apiClient;

  PopularFoodRemoteDataSourceImpl({required this.apiClient});

  @override
  Future<List<PopularFood>> getPopularFoods() async {
    final response = await apiClient.get('/products/popular');
    final list = (response.data['products'] ?? response.data ?? []) as List;
    return list
        .map((e) => PopularFood.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }
}
