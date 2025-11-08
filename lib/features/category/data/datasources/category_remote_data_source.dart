import '../../../../core/network/api_client.dart';
import '../../../../models/category_item.dart';

abstract class CategoryRemoteDataSource {
  Future<List<Category>> getCategories();
}

class CategoryRemoteDataSourceImpl implements CategoryRemoteDataSource {
  final ApiClient apiClient;

  CategoryRemoteDataSourceImpl({required this.apiClient});

  @override
  Future<List<Category>> getCategories() async {
    final response = await apiClient.get('/categories');
    final list = (response.data) as List;
    return list
        .map((e) => Category.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }
}
