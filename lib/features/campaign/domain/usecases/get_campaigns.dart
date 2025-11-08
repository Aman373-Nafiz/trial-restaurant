import '../../../../core/error/failures.dart';
import '../../../../models/campaign.dart';
import '../repositories/campaign_repository.dart';

class GetCampaigns {
  final CampaignRepository repository;

  GetCampaigns(this.repository);

  Future<(Failure?, List<FoodCampaign>?)> call() async {
    return await repository.getCampaigns();
  }
}
