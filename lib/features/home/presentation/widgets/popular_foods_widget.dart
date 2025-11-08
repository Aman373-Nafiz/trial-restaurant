import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../popular_food/presentation/bloc/popular_food_bloc.dart';
import '../../../popular_food/presentation/bloc/popular_food_state.dart';

class PopularFoodsWidget extends StatelessWidget {
  const PopularFoodsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PopularFoodBloc, PopularFoodState>(
      builder: (context, state) {
        if (state is PopularFoodLoading) {
          return SizedBox(
            height: 210.h,
            child: const Center(child: CircularProgressIndicator()),
          );
        }

        if (state is PopularFoodError) {
          return SizedBox(
            height: 210.h,
            child: Center(child: Text('Error: ${state.message}')),
          );
        }

        if (state is PopularFoodLoaded) {
          return SizedBox(
            height: 210.h,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: state.foods.length,
              separatorBuilder: (_, __) => SizedBox(width: 12.w),
              itemBuilder: (context, i) {
                final food = state.foods[i];
                return Container(
                  width: 160.w,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12.r),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.08),
                        blurRadius: 8.r,
                        offset: Offset(0, 2.h),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(12.r),
                          topRight: Radius.circular(12.r),
                        ),
                        child: CachedNetworkImage(
                          imageUrl: food.imageFullUrl,
                          fit: BoxFit.cover,
                          width: double.infinity,
                          height: 120.h,
                          placeholder: (context, url) => Container(
                            color: Colors.grey[200],
                            child: Center(
                              child: CircularProgressIndicator(strokeWidth: 2.w),
                            ),
                          ),
                          errorWidget: (context, url, error) => Container(
                            color: Colors.grey[200],
                            child: Icon(Icons.fastfood, color: Colors.grey, size: 30.sp),
                          ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.all(10.w),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              food.name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 14.sp,
                                color: const Color(0xFF2D3142),
                              ),
                            ),
                            SizedBox(height: 3.h),
                            Text(
                              food.restaurantName,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 11.sp,
                                color: Colors.grey[500],
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            SizedBox(height: 8.h),
                            Row(
                              children: [
                                Icon(
                                  Icons.star,
                                  size: 14.sp,
                                  color: const Color(0xFF00A651),
                                ),
                                SizedBox(width: 3.w),
                                Text(
                                  food.avgRating.toStringAsFixed(1),
                                  style: TextStyle(
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w600,
                                    color: const Color(0xFF00A651),
                                  ),
                                ),
                                const Spacer(),
                                Text(
                                  '\$${food.price.toStringAsFixed(2)}',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16.sp,
                                    color: const Color(0xFF2D3142),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          );
        }

        return const SizedBox.shrink();
      },
    );
  }
}
