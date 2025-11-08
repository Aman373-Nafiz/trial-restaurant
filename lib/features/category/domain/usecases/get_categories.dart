import '../../../../core/error/failures.dart';
import '../../../../models/category_item.dart';
import '../repositories/category_repository.dart';

class GetCategories {
  final CategoryRepository repository;

  GetCategories(this.repository);

  Future<(Failure?, List<Category>?)> call() async {
    return await repository.getCategories();
  }
}
