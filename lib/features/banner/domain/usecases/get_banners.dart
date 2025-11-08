import '../../../../core/error/failures.dart';
import '../../../../models/banner_item.dart';
import '../repositories/banner_repository.dart';

class GetBanners {
  final BannerRepository repository;

  GetBanners(this.repository);

  Future<(Failure?, List<Banner>?)> call() async {
    return await repository.getBanners();
  }
}
