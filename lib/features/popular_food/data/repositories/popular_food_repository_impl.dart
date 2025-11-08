import 'package:dio/dio.dart';
import '../../../../core/error/failures.dart';
import '../../../../models/popular_foods.dart';
import '../../domain/repositories/popular_food_repository.dart';
import '../datasources/popular_food_remote_data_source.dart';

class PopularFoodRepositoryImpl implements PopularFoodRepository {
  final PopularFoodRemoteDataSource remoteDataSource;

  PopularFoodRepositoryImpl({required this.remoteDataSource});

  @override
  Future<(Failure?, List<PopularFood>?)> getPopularFoods() async {
    try {
      final foods = await remoteDataSource.getPopularFoods();
      return (null, foods);
    } on DioException catch (e) {
      return (ServerFailure(e.message ?? 'Server error'), null);
    } catch (e) {
      return (ServerFailure(e.toString()), null);
    }
  }
}
