import '../../../../core/error/failures.dart';
import '../../../../models/config.dart';
import '../repositories/config_repository.dart';

class GetConfig {
  final ConfigRepository repository;

  GetConfig(this.repository);

  Future<(Failure?, Config?)> call() async {
    return await repository.getConfig();
  }
}
