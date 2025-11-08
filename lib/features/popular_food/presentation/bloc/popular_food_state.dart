import 'package:equatable/equatable.dart';
import '../../../../models/popular_foods.dart';

abstract class PopularFoodState extends Equatable {
  const PopularFoodState();

  @override
  List<Object> get props => [];
}

class PopularFoodInitial extends PopularFoodState {}

class PopularFoodLoading extends PopularFoodState {}

class PopularFoodLoaded extends PopularFoodState {
  final List<PopularFood> foods;

  const PopularFoodLoaded(this.foods);

  @override
  List<Object> get props => [foods];
}

class PopularFoodError extends PopularFoodState {
  final String message;

  const PopularFoodError(this.message);

  @override
  List<Object> get props => [message];
}
