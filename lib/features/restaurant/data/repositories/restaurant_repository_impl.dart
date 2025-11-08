import 'package:dio/dio.dart';
import '../../../../core/error/failures.dart';
import '../../../../models/restaurant.dart';
import '../../domain/repositories/restaurant_repository.dart';
import '../datasources/restaurant_remote_data_source.dart';

class RestaurantRepositoryImpl implements RestaurantRepository {
  final RestaurantRemoteDataSource remoteDataSource;

  RestaurantRepositoryImpl({required this.remoteDataSource});

  @override
  Future<(Failure?, List<Restaurant>?, int?)> getRestaurants({
    required int offset,
    required int limit,
  }) async {
    try {
      final result = await remoteDataSource.getRestaurants(
        offset: offset,
        limit: limit,
      );
      return (null, result.$1, result.$2);
    } on DioException catch (e) {
      return (ServerFailure(e.message ?? 'Server error'), null, null);
    } catch (e) {
      return (ServerFailure(e.toString()), null, null);
    }
  }
}
