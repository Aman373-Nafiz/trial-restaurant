import '../../../../core/network/api_client.dart';
import '../../../../models/restaurant.dart';

abstract class RestaurantRemoteDataSource {
  Future<(List<Restaurant>, int)> getRestaurants({
    required int offset,
    required int limit,
  });
}

class RestaurantRemoteDataSourceImpl implements RestaurantRemoteDataSource {
  final ApiClient apiClient;

  RestaurantRemoteDataSourceImpl({required this.apiClient});

  @override
  Future<(List<Restaurant>, int)> getRestaurants({
    required int offset,
    required int limit,
  }) async {
    final response = await apiClient.get(
      '/restaurants/get-restaurants/all',
      queryParameters: {'offset': offset, 'limit': limit},
    );

    final data = response.data as Map<String, dynamic>;
    final total = data['total_size'] as int? ?? 0;
    final list = (data['restaurants'] ?? data['items'] ?? []) as List;
    final items = list
        .map((e) => Restaurant.fromJson(Map<String, dynamic>.from(e)))
        .toList();

    return (items, total);
  }
}
