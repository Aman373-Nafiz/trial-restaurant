import 'package:dio/dio.dart';
import '../../../../core/error/failures.dart';
import '../../../../models/config.dart';
import '../../domain/repositories/config_repository.dart';
import '../datasources/config_remote_data_source.dart';

class ConfigRepositoryImpl implements ConfigRepository {
  final ConfigRemoteDataSource remoteDataSource;

  ConfigRepositoryImpl({required this.remoteDataSource});

  @override
  Future<(Failure?, Config?)> getConfig() async {
    try {
      final config = await remoteDataSource.getConfig();
      return (null, config);
    } on DioException catch (e) {
      return (ServerFailure(e.message ?? 'Server error'), null);
    } catch (e) {
      return (ServerFailure(e.toString()), null);
    }
  }
}
