import '../../../../core/error/failures.dart';
import '../../../../models/restaurant.dart';
import '../repositories/restaurant_repository.dart';

class GetRestaurants {
  final RestaurantRepository repository;

  GetRestaurants(this.repository);

  Future<(Failure?, List<Restaurant>?, int?)> call({
    required int offset,
    required int limit,
  }) async {
    return await repository.getRestaurants(offset: offset, limit: limit);
  }
}
