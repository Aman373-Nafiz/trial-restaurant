import '../../../../core/error/failures.dart';
import '../../../../models/category_item.dart';

abstract class CategoryRepository {
  Future<(Failure?, List<Category>?)> getCategories();
}
