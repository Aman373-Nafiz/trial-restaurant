import '../../../../core/error/failures.dart';
import '../../../../models/popular_foods.dart';
import '../repositories/popular_food_repository.dart';

class GetPopularFoods {
  final PopularFoodRepository repository;

  GetPopularFoods(this.repository);

  Future<(Failure?, List<PopularFood>?)> call() async {
    return await repository.getPopularFoods();
  }
}
