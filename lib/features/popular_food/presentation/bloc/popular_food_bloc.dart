import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_popular_foods.dart';
import 'popular_food_event.dart';
import 'popular_food_state.dart';

class PopularFoodBloc extends Bloc<PopularFoodEvent, PopularFoodState> {
  final GetPopularFoods getPopularFoods;

  PopularFoodBloc({required this.getPopularFoods})
      : super(PopularFoodInitial()) {
    on<LoadPopularFoodsEvent>(_onLoadPopularFoods);
  }

  Future<void> _onLoadPopularFoods(
    LoadPopularFoodsEvent event,
    Emitter<PopularFoodState> emit,
  ) async {
    emit(PopularFoodLoading());

    final result = await getPopularFoods();
    final failure = result.$1;
    final foods = result.$2;

    if (failure != null) {
      emit(PopularFoodError(failure.message));
    } else if (foods != null) {
      emit(PopularFoodLoaded(foods));
    }
  }
}
