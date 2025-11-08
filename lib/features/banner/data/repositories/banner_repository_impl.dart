import 'package:dio/dio.dart';
import '../../../../core/error/failures.dart';
import '../../../../models/banner_item.dart';
import '../../domain/repositories/banner_repository.dart';
import '../datasources/banner_remote_data_source.dart';

class BannerRepositoryImpl implements BannerRepository {
  final BannerRemoteDataSource remoteDataSource;

  BannerRepositoryImpl({required this.remoteDataSource});

  @override
  Future<(Failure?, List<Banner>?)> getBanners() async {
    try {
      final banners = await remoteDataSource.getBanners();
      return (null, banners);
    } on DioException catch (e) {
      return (ServerFailure(e.message ?? 'Server error'), null);
    } catch (e) {
      return (ServerFailure(e.toString()), null);
    }
  }
}
