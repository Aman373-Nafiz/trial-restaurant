import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_restaurants.dart';
import 'restaurant_event.dart';
import 'restaurant_state.dart';

class RestaurantBloc extends Bloc<RestaurantEvent, RestaurantState> {
  final GetRestaurants getRestaurants;
  static const int _limit = 10;
  int _currentOffset = 1;

  RestaurantBloc({required this.getRestaurants})
      : super(RestaurantInitial()) {
    on<LoadRestaurantsEvent>(_onLoadRestaurants);
    on<LoadMoreRestaurantsEvent>(_onLoadMoreRestaurants);
    on<RefreshRestaurantsEvent>(_onRefreshRestaurants);
  }

  Future<void> _onLoadRestaurants(
    LoadRestaurantsEvent event,
    Emitter<RestaurantState> emit,
  ) async {
    emit(RestaurantLoading());
    _currentOffset = 1;

    final result = await getRestaurants(offset: _currentOffset, limit: _limit);
    final failure = result.$1;
    final restaurants = result.$2;
    final total = result.$3;

    if (failure != null) {
      emit(RestaurantError(failure.message));
    } else if (restaurants != null && total != null) {
      emit(RestaurantLoaded(
        restaurants: restaurants,
        totalCount: total,
        hasMore: restaurants.length < total,
      ));
    }
  }

  Future<void> _onLoadMoreRestaurants(
    LoadMoreRestaurantsEvent event,
    Emitter<RestaurantState> emit,
  ) async {
    final currentState = state;
    if (currentState is! RestaurantLoaded) return;
    if (!currentState.hasMore || currentState.isLoadingMore) return;

    emit(currentState.copyWith(isLoadingMore: true));
    _currentOffset += 1;

    final result = await getRestaurants(offset: _currentOffset, limit: _limit);
    final failure = result.$1;
    final restaurants = result.$2;
    final total = result.$3;

    if (failure != null) {
      emit(currentState.copyWith(isLoadingMore: false));
    } else if (restaurants != null && total != null) {
      final updatedList = [...currentState.restaurants, ...restaurants];
      emit(RestaurantLoaded(
        restaurants: updatedList,
        totalCount: total,
        hasMore: updatedList.length < total,
        isLoadingMore: false,
      ));
    }
  }

  Future<void> _onRefreshRestaurants(
    RefreshRestaurantsEvent event,
    Emitter<RestaurantState> emit,
  ) async {
    _currentOffset = 1;

    final result = await getRestaurants(offset: _currentOffset, limit: _limit);
    final failure = result.$1;
    final restaurants = result.$2;
    final total = result.$3;

    if (failure != null) {
      emit(RestaurantError(failure.message));
    } else if (restaurants != null && total != null) {
      emit(RestaurantLoaded(
        restaurants: restaurants,
        totalCount: total,
        hasMore: restaurants.length < total,
      ));
    }
  }
}
