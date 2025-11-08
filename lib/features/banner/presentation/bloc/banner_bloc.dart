import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_banners.dart';
import 'banner_event.dart';
import 'banner_state.dart';

class BannerBloc extends Bloc<BannerEvent, BannerState> {
  final GetBanners getBanners;

  BannerBloc({required this.getBanners}) : super(BannerInitial()) {
    on<LoadBannersEvent>(_onLoadBanners);
  }

  Future<void> _onLoadBanners(
    LoadBannersEvent event,
    Emitter<BannerState> emit,
  ) async {
    emit(BannerLoading());

    final result = await getBanners();
    final failure = result.$1;
    final banners = result.$2;

    if (failure != null) {
      emit(BannerError(failure.message));
    } else if (banners != null) {
      emit(BannerLoaded(banners));
    }
  }
}
