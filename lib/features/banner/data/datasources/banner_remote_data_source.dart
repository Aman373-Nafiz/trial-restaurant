import '../../../../core/network/api_client.dart';
import '../../../../models/banner_item.dart';

abstract class BannerRemoteDataSource {
  Future<List<Banner>> getBanners();
}

class BannerRemoteDataSourceImpl implements BannerRemoteDataSource {
  final ApiClient apiClient;

  BannerRemoteDataSourceImpl({required this.apiClient});

  @override
  Future<List<Banner>> getBanners() async {
    try {
      final response = await apiClient.get('/banners');

      if (response.statusCode == 200) {
        final data = response.data;
        final list = (data["banners"]) as List;

        return list
            .map((e) => Banner.fromJson(Map<String, dynamic>.from(e)))
            .toList();
      } else {
        throw Exception('Failed to load banners');
      }
    } catch (e) {
      throw Exception('Banner fetch error: $e');
    }
  }
}
