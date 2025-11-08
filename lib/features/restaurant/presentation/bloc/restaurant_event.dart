import 'package:equatable/equatable.dart';

abstract class RestaurantEvent extends Equatable {
  const RestaurantEvent();

  @override
  List<Object> get props => [];
}

class LoadRestaurantsEvent extends RestaurantEvent {}

class LoadMoreRestaurantsEvent extends RestaurantEvent {}

class RefreshRestaurantsEvent extends RestaurantEvent {}
