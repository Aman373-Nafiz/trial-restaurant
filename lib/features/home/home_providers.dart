import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:hooks_riverpod/legacy.dart';
import 'package:trial_res/models/campaign.dart';
import 'package:trial_res/models/popular_foods.dart';
import '../../core/api_client.dart';
import 'home_repository.dart';
import '../../models/config.dart';
import '../../models/banner_item.dart';
import '../../models/category_item.dart';
import '../../models/restaurant.dart';

final dioProvider = Provider((ref) => buildDio());
final homeRepoProvider = Provider((ref) => HomeRepository(ref.watch(dioProvider)));

// singleton config
final configProvider = FutureProvider<Config>((ref) => ref.read(homeRepoProvider).config());

final bannersProvider = FutureProvider<List<Banner>>((ref) => ref.read(homeRepoProvider).banners());
final categoriesProvider = FutureProvider<List<Category>>((ref) => ref.read(homeRepoProvider).categories());
final popularProvider = FutureProvider<List<PopularFood>>((ref) => ref.read(homeRepoProvider).popular());
final campaignsProvider = FutureProvider<List<FoodCampaign>>((ref) => ref.read(homeRepoProvider).campaigns());

// paginated restaurants
class RestaurantPager extends StateNotifier<AsyncValue<List<Restaurant>>> {
  final HomeRepository repo;
  int _offset = 1;
  int _total = 0;
  final int _limit = 10;
  bool _loadingMore = false;

  RestaurantPager(this.repo): super(const AsyncLoading()) {
    refresh();
  }

  Future<void> refresh() async {
    state = const AsyncLoading();
    _offset = 1;
    final res = await AsyncValue.guard(() async {
      final (items, total) = await repo.restaurants(offset: _offset, limit: _limit);
      _total = total;
      return items;
    });
    state = res;
  }

  Future<void> loadMore() async {
    if (_loadingMore) return;
    final current = state.value ?? [];
    if (current.length >= _total && _total != 0) return;
    _loadingMore = true;
    _offset += 1;
    final res = await repo.restaurants(offset: _offset, limit: _limit);
    _loadingMore = false;
    state = AsyncData([...current, ...res.$1]);
  }
}

final restaurantsProvider = StateNotifierProvider<RestaurantPager, AsyncValue<List<Restaurant>>>((ref){
  final repo = ref.watch(homeRepoProvider);
  return RestaurantPager(repo);
});
