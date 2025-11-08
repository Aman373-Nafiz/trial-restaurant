import '../../../../core/network/api_client.dart';
import '../../../../models/campaign.dart';

abstract class CampaignRemoteDataSource {
  Future<List<FoodCampaign>> getCampaigns();
}

class CampaignRemoteDataSourceImpl implements CampaignRemoteDataSource {
  final ApiClient apiClient;

  CampaignRemoteDataSourceImpl({required this.apiClient});

  @override
  Future<List<FoodCampaign>> getCampaigns() async {
    final response = await apiClient.get('/campaigns/item');
    final list = (response.data) as List;
    return list
        .map((e) => FoodCampaign.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }
}
