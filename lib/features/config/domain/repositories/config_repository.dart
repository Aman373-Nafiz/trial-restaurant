import '../../../../core/error/failures.dart';
import '../../../../models/config.dart';

abstract class ConfigRepository {
  Future<(Failure?, Config?)> getConfig();
}
