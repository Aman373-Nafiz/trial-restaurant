import '../../../../core/error/failures.dart';
import '../../../../models/campaign.dart';

abstract class CampaignRepository {
  Future<(Failure?, List<FoodCampaign>?)> getCampaigns();
}
