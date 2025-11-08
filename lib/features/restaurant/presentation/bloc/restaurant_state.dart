import 'package:equatable/equatable.dart';
import '../../../../models/restaurant.dart';

abstract class RestaurantState extends Equatable {
  const RestaurantState();

  @override
  List<Object> get props => [];
}

class RestaurantInitial extends RestaurantState {}

class RestaurantLoading extends RestaurantState {}

class RestaurantLoaded extends RestaurantState {
  final List<Restaurant> restaurants;
  final int totalCount;
  final bool hasMore;
  final bool isLoadingMore;

  const RestaurantLoaded({
    required this.restaurants,
    required this.totalCount,
    required this.hasMore,
    this.isLoadingMore = false,
  });

  @override
  List<Object> get props => [restaurants, totalCount, hasMore, isLoadingMore];

  RestaurantLoaded copyWith({
    List<Restaurant>? restaurants,
    int? totalCount,
    bool? hasMore,
    bool? isLoadingMore,
  }) {
    return RestaurantLoaded(
      restaurants: restaurants ?? this.restaurants,
      totalCount: totalCount ?? this.totalCount,
      hasMore: hasMore ?? this.hasMore,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );
  }
}

class RestaurantError extends RestaurantState {
  final String message;

  const RestaurantError(this.message);

  @override
  List<Object> get props => [message];
}
