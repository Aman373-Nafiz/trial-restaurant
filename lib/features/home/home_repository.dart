import 'package:dio/dio.dart';
import 'package:trial_res/models/campaign.dart';
import 'package:trial_res/models/popular_foods.dart';
import '../../core/api_client.dart';
import '../../models/banner_item.dart';
import '../../models/category_item.dart';
import '../../models/restaurant.dart';
import '../../models/config.dart';

class HomeRepository {
  final Dio _dio;
  HomeRepository(Dio watch, {Dio? dio}) : _dio = dio ?? _createDio();

  static Dio _createDio() {
    final dio = Dio();
    dio.options.baseUrl = 'https://stackfood-admin.6amtech.com/api/v1';
    dio.options.connectTimeout = const Duration(seconds: 30);
    dio.options.receiveTimeout = const Duration(seconds: 30);
    dio.options.headers.addAll({
      'Content-Type': 'application/json; charset=UTF-8',
      'zoneId': '[1]',
      'latitude': '23.735129',
      'longitude': '90.425614',
    });

    dio.interceptors.add(LogInterceptor(requestBody: true, responseBody: true));

    return dio;
  }

  Future<Config> config() async {
    final res = await _dio.get('/config');
    return Config.fromJson(res.data as Map<String, dynamic>);
  }

  Future<List<Banner>> banners() async {
  try {
    final res = await _dio.get('/banners');

    if (res.statusCode == 200) {
      final data = res.data;
      final list = (data["banners"]) as List;

      return list
          .map((e) => Banner.fromJson(Map<String, dynamic>.from(e)))
          .toList();
    } else {
      throw Exception('Failed to load banners. Status code: ${res.statusCode}');
    }
  } catch (e) {
    throw Exception('Banner Not Found: $e');
  }
}


  Future<List<Category>> categories() async {
    final res = await _dio.get('/categories');
    final list = (res.data) as List;
    return list
        .map((e) => Category.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }

  Future<List<PopularFood>> popular() async {
    final res = await _dio.get('/products/popular');
    final list = (res.data['products'] ?? res.data ?? []) as List;
    return list
        .map((e) => PopularFood.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }

  Future<List<FoodCampaign>> campaigns() async {
    final res = await _dio.get('/campaigns/item');
    final list = ( res.data ) as List;
    return list
        .map((e) => FoodCampaign.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }

  Future<(List<Restaurant>, int)> restaurants({
    required int offset,
    int limit = 10,
  }) async {
    final res = await _dio.get(
      '/restaurants/get-restaurants/all',
      queryParameters: {'offset': offset, 'limit': limit},
    );
    final data = res.data as Map<String, dynamic>;
    final total = data['total_size'] as int? ?? 0;
    final list = (data['restaurants'] ?? data['items'] ?? []) as List;
    final items = list
        .map((e) => Restaurant.fromJson(Map<String, dynamic>.from(e)))
        .toList();
    return (items, total);
  }
}
