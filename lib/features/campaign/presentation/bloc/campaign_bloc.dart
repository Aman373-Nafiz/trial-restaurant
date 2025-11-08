import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_campaigns.dart';
import 'campaign_event.dart';
import 'campaign_state.dart';

class CampaignBloc extends Bloc<CampaignEvent, CampaignState> {
  final GetCampaigns getCampaigns;

  CampaignBloc({required this.getCampaigns}) : super(CampaignInitial()) {
    on<LoadCampaignsEvent>(_onLoadCampaigns);
  }

  Future<void> _onLoadCampaigns(
    LoadCampaignsEvent event,
    Emitter<CampaignState> emit,
  ) async {
    emit(CampaignLoading());

    final result = await getCampaigns();
    final failure = result.$1;
    final campaigns = result.$2;

    if (failure != null) {
      emit(CampaignError(failure.message));
    } else if (campaigns != null) {
      emit(CampaignLoaded(campaigns));
    }
  }
}
