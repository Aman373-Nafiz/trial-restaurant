import 'package:get_it/get_it.dart';
import '../../features/banner/data/datasources/banner_remote_data_source.dart';
import '../../features/banner/data/repositories/banner_repository_impl.dart';
import '../../features/banner/domain/repositories/banner_repository.dart';
import '../../features/banner/domain/usecases/get_banners.dart';
import '../../features/banner/presentation/bloc/banner_bloc.dart';
import '../../features/category/data/datasources/category_remote_data_source.dart';
import '../../features/category/data/repositories/category_repository_impl.dart';
import '../../features/category/domain/repositories/category_repository.dart';
import '../../features/category/domain/usecases/get_categories.dart';
import '../../features/category/presentation/bloc/category_bloc.dart';
import '../../features/popular_food/data/datasources/popular_food_remote_data_source.dart';
import '../../features/popular_food/data/repositories/popular_food_repository_impl.dart';
import '../../features/popular_food/domain/repositories/popular_food_repository.dart';
import '../../features/popular_food/domain/usecases/get_popular_foods.dart';
import '../../features/popular_food/presentation/bloc/popular_food_bloc.dart';
import '../../features/campaign/data/datasources/campaign_remote_data_source.dart';
import '../../features/campaign/data/repositories/campaign_repository_impl.dart';
import '../../features/campaign/domain/repositories/campaign_repository.dart';
import '../../features/campaign/domain/usecases/get_campaigns.dart';
import '../../features/campaign/presentation/bloc/campaign_bloc.dart';
import '../../features/restaurant/data/datasources/restaurant_remote_data_source.dart';
import '../../features/restaurant/data/repositories/restaurant_repository_impl.dart';
import '../../features/restaurant/domain/repositories/restaurant_repository.dart';
import '../../features/restaurant/domain/usecases/get_restaurants.dart';
import '../../features/restaurant/presentation/bloc/restaurant_bloc.dart';
import '../../features/config/data/datasources/config_remote_data_source.dart';
import '../../features/config/data/repositories/config_repository_impl.dart';
import '../../features/config/domain/repositories/config_repository.dart';
import '../../features/config/domain/usecases/get_config.dart';
import '../../features/config/presentation/bloc/config_bloc.dart';
import '../network/api_client.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // BLoCs
  sl.registerFactory(() => BannerBloc(getBanners: sl()));
  sl.registerFactory(() => CategoryBloc(getCategories: sl()));
  sl.registerFactory(() => PopularFoodBloc(getPopularFoods: sl()));
  sl.registerFactory(() => CampaignBloc(getCampaigns: sl()));
  sl.registerFactory(() => RestaurantBloc(getRestaurants: sl()));
  sl.registerFactory(() => ConfigBloc(getConfig: sl()));

  // Use cases
  sl.registerLazySingleton(() => GetBanners(sl()));
  sl.registerLazySingleton(() => GetCategories(sl()));
  sl.registerLazySingleton(() => GetPopularFoods(sl()));
  sl.registerLazySingleton(() => GetCampaigns(sl()));
  sl.registerLazySingleton(() => GetRestaurants(sl()));
  sl.registerLazySingleton(() => GetConfig(sl()));

  // Repositories
  sl.registerLazySingleton<BannerRepository>(
    () => BannerRepositoryImpl(remoteDataSource: sl()),
  );
  sl.registerLazySingleton<CategoryRepository>(
    () => CategoryRepositoryImpl(remoteDataSource: sl()),
  );
  sl.registerLazySingleton<PopularFoodRepository>(
    () => PopularFoodRepositoryImpl(remoteDataSource: sl()),
  );
  sl.registerLazySingleton<CampaignRepository>(
    () => CampaignRepositoryImpl(remoteDataSource: sl()),
  );
  sl.registerLazySingleton<RestaurantRepository>(
    () => RestaurantRepositoryImpl(remoteDataSource: sl()),
  );
  sl.registerLazySingleton<ConfigRepository>(
    () => ConfigRepositoryImpl(remoteDataSource: sl()),
  );

  // Data sources
  sl.registerLazySingleton<BannerRemoteDataSource>(
    () => BannerRemoteDataSourceImpl(apiClient: sl()),
  );
  sl.registerLazySingleton<CategoryRemoteDataSource>(
    () => CategoryRemoteDataSourceImpl(apiClient: sl()),
  );
  sl.registerLazySingleton<PopularFoodRemoteDataSource>(
    () => PopularFoodRemoteDataSourceImpl(apiClient: sl()),
  );
  sl.registerLazySingleton<CampaignRemoteDataSource>(
    () => CampaignRemoteDataSourceImpl(apiClient: sl()),
  );
  sl.registerLazySingleton<RestaurantRemoteDataSource>(
    () => RestaurantRemoteDataSourceImpl(apiClient: sl()),
  );
  sl.registerLazySingleton<ConfigRemoteDataSource>(
    () => ConfigRemoteDataSourceImpl(apiClient: sl()),
  );

  // Core
  sl.registerLazySingleton(() => ApiClient());
}
