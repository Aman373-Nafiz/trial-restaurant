import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_config.dart';
import 'config_event.dart';
import 'config_state.dart';

class ConfigBloc extends Bloc<ConfigEvent, ConfigState> {
  final GetConfig getConfig;

  ConfigBloc({required this.getConfig}) : super(ConfigInitial()) {
    on<LoadConfigEvent>(_onLoadConfig);
  }

  Future<void> _onLoadConfig(
    LoadConfigEvent event,
    Emitter<ConfigState> emit,
  ) async {
    emit(ConfigLoading());

    final result = await getConfig();
    final failure = result.$1;
    final config = result.$2;

    if (failure != null) {
      emit(ConfigError(failure.message));
    } else if (config != null) {
      emit(ConfigLoaded(config));
    }
  }
}
