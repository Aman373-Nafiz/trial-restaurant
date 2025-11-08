import '../../../../core/network/api_client.dart';
import '../../../../models/config.dart';

abstract class ConfigRemoteDataSource {
  Future<Config> getConfig();
}

class ConfigRemoteDataSourceImpl implements ConfigRemoteDataSource {
  final ApiClient apiClient;

  ConfigRemoteDataSourceImpl({required this.apiClient});

  @override
  Future<Config> getConfig() async {
    final response = await apiClient.get('/config');
    return Config.fromJson(response.data as Map<String, dynamic>);
  }
}
