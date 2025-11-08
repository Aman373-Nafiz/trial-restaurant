import 'package:dio/dio.dart';
import '../../../../core/error/failures.dart';
import '../../../../models/category_item.dart';
import '../../domain/repositories/category_repository.dart';
import '../datasources/category_remote_data_source.dart';

class CategoryRepositoryImpl implements CategoryRepository {
  final CategoryRemoteDataSource remoteDataSource;

  CategoryRepositoryImpl({required this.remoteDataSource});

  @override
  Future<(Failure?, List<Category>?)> getCategories() async {
    try {
      final categories = await remoteDataSource.getCategories();
      return (null, categories);
    } on DioException catch (e) {
      return (ServerFailure(e.message ?? 'Server error'), null);
    } catch (e) {
      return (ServerFailure(e.toString()), null);
    }
  }
}
