import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/di/injection_container.dart';
import '../../../banner/presentation/bloc/banner_bloc.dart';
import '../../../banner/presentation/bloc/banner_event.dart';
import '../../../category/presentation/bloc/category_bloc.dart';
import '../../../category/presentation/bloc/category_event.dart';
import '../../../popular_food/presentation/bloc/popular_food_bloc.dart';
import '../../../popular_food/presentation/bloc/popular_food_event.dart';
import '../../../campaign/presentation/bloc/campaign_bloc.dart';
import '../../../campaign/presentation/bloc/campaign_event.dart';
import '../../../restaurant/presentation/bloc/restaurant_bloc.dart';
import '../../../restaurant/presentation/bloc/restaurant_event.dart';
import '../../../config/presentation/bloc/config_bloc.dart';
import '../../../config/presentation/bloc/config_event.dart';
import '../widgets/address_widget.dart';
import '../widgets/search_bar_widget.dart';
import '../widgets/banner_carousel_widget.dart';
import '../widgets/section_header_widget.dart';
import '../widgets/categories_widget.dart';
import '../widgets/popular_foods_widget.dart';
import '../widgets/campaign_section_widget.dart';
import '../widgets/restaurant_list_widget.dart';
import '../widgets/custom_bottom_nav_bar.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => sl<ConfigBloc>()..add(LoadConfigEvent()),
        ),
        BlocProvider(
          create: (_) => sl<BannerBloc>()..add(LoadBannersEvent()),
        ),
        BlocProvider(
          create: (_) => sl<CategoryBloc>()..add(LoadCategoriesEvent()),
        ),
        BlocProvider(
          create: (_) => sl<PopularFoodBloc>()..add(LoadPopularFoodsEvent()),
        ),
        BlocProvider(
          create: (_) => sl<CampaignBloc>()..add(LoadCampaignsEvent()),
        ),
        BlocProvider(
          create: (_) => sl<RestaurantBloc>()..add(LoadRestaurantsEvent()),
        ),
      ],
      child: const HomePageView(),
    );
  }
}

class HomePageView extends StatefulWidget {
  const HomePageView({super.key});

  @override
  State<HomePageView> createState() => _HomePageViewState();
}

class _HomePageViewState extends State<HomePageView> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
    // Handle navigation based on index
    // 0: Home, 1: Favorites, 2: Orders, 3: Menu, 4: Cart
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        extendBody: true,
        bottomNavigationBar: CustomBottomNavBar(
          selectedIndex: _selectedIndex,
          onItemTapped: _onItemTapped,
        ),
        body: RefreshIndicator(
          onRefresh: () async {
            context.read<BannerBloc>().add(LoadBannersEvent());
            context.read<CategoryBloc>().add(LoadCategoriesEvent());
            context.read<PopularFoodBloc>().add(LoadPopularFoodsEvent());
            context.read<CampaignBloc>().add(LoadCampaignsEvent());
            context.read<RestaurantBloc>().add(RefreshRestaurantsEvent());
          },
          child: ListView(
            padding: EdgeInsets.all(16.w),
            children: [
              const AddressWidget(),
              SizedBox(height: 8.h),
              const SearchBarWidget(),
              SizedBox(height: 16.h),
              const BannerCarouselWidget(),
              SizedBox(height: 16.h),
              SectionHeaderWidget(title: 'Categories', onViewAll: () {}),
              SizedBox(height: 8.h),
              const CategoriesWidget(),
              SizedBox(height: 16.h),
              SectionHeaderWidget(
                title: 'Popular Food Nearby',
                onViewAll: () {},
              ),
              SizedBox(height: 8.h),
              const PopularFoodsWidget(),
              SizedBox(height: 16.h),
              SectionHeaderWidget(title: 'Food Campaign', onViewAll: () {}),
              SizedBox(height: 8.h),
              const CampaignSectionWidget(),
              SizedBox(height: 16.h),
              const RestaurantListWidget(),
              SizedBox(height: 80.h), 
            ],
          ),
        ),
      ),
    );
  }
}
