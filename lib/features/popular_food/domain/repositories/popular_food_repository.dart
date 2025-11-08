import '../../../../core/error/failures.dart';
import '../../../../models/popular_foods.dart';

abstract class PopularFoodRepository {
  Future<(Failure?, List<PopularFood>?)> getPopularFoods();
}
