import '../../../../core/error/failures.dart';
import '../../../../models/restaurant.dart';

abstract class RestaurantRepository {
  Future<(Failure?, List<Restaurant>?, int?)> getRestaurants({
    required int offset,
    required int limit,
  });
}
