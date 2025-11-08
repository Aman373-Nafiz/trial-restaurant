import 'package:dio/dio.dart';
import '../../../../core/error/failures.dart';
import '../../../../models/campaign.dart';
import '../../domain/repositories/campaign_repository.dart';
import '../datasources/campaign_remote_data_source.dart';

class CampaignRepositoryImpl implements CampaignRepository {
  final CampaignRemoteDataSource remoteDataSource;

  CampaignRepositoryImpl({required this.remoteDataSource});

  @override
  Future<(Failure?, List<FoodCampaign>?)> getCampaigns() async {
    try {
      final campaigns = await remoteDataSource.getCampaigns();
      return (null, campaigns);
    } on DioException catch (e) {
      return (ServerFailure(e.message ?? 'Server error'), null);
    } catch (e) {
      return (ServerFailure(e.toString()), null);
    }
  }
}
