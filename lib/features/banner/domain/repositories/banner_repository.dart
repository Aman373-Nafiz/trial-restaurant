import '../../../../core/error/failures.dart';
import '../../../../models/banner_item.dart';

abstract class BannerRepository {
  Future<(Failure?, List<Banner>?)> getBanners();
}
