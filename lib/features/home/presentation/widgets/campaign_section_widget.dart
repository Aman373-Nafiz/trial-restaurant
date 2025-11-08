import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../campaign/presentation/bloc/campaign_bloc.dart';
import '../../../campaign/presentation/bloc/campaign_state.dart';
import '../../../../models/campaign.dart';

class CampaignSectionWidget extends StatelessWidget {
  const CampaignSectionWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CampaignBloc, CampaignState>(
      builder: (context, state) {
        if (state is CampaignLoading) {
          return SizedBox(
            height: 150.h,
            child: const Center(child: CircularProgressIndicator()),
          );
        }

        if (state is CampaignError) {
          return SizedBox(
            height: 150.h,
            child: Center(child: Text('Error: ${state.message}')),
          );
        }

        if (state is CampaignLoaded) {
          if (state.campaigns.isEmpty) {
            return SizedBox(
              height: 150.h,
              child: const Center(child: Text('No campaigns available')),
            );
          }

          return SizedBox(
            height: 150.h,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: state.campaigns.length,
              separatorBuilder: (_, __) => SizedBox(width: 12.w),
              itemBuilder: (context, i) {
                return CampaignCard(campaign: state.campaigns[i]);
              },
            ),
          );
        }

        return const SizedBox.shrink();
      },
    );
  }
}

class CampaignCard extends StatelessWidget {
  final FoodCampaign campaign;

  const CampaignCard({super.key, required this.campaign});

  @override
  Widget build(BuildContext context) {
    final discountPercent =
        campaign.discount > 0 ? '${campaign.discount.toInt()}% off' : '';

    return Container(
      width: 320.w,
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 12.r,
            offset: Offset(0, 4.h),
          ),
        ],
      ),
      child: Row(
        children: [
          // Image Section with Badge
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12.r),
                child: CachedNetworkImage(
                  imageUrl: campaign.imageFullUrl,
                  width: 100.w,
                  height: 100.h,
                  fit: BoxFit.cover,
                  placeholder: (context, url) => Container(
                    color: Colors.grey[200],
                    child: const Center(child: CircularProgressIndicator()),
                  ),
                  errorWidget: (context, url, error) => Container(
                    color: Colors.grey[200],
                    child: Icon(Icons.fastfood, color: Colors.grey, size: 30.sp),
                  ),
                ),
              ),
              if (discountPercent.isNotEmpty)
                Positioned(
                  left: 8.w,
                  top: 8.h,
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 10.w,
                      vertical: 5.h,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF00A651),
                      borderRadius: BorderRadius.circular(6.r),
                    ),
                    child: Text(
                      discountPercent,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          SizedBox(width: 12.w),
          // Content Section
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Food Name
                Text(
                  campaign.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16.sp,
                    color: const Color(0xFF2D3142),
                  ),
                ),
                SizedBox(height: 4.h),
                // Restaurant Name
                Text(
                  campaign.restaurantName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: Colors.grey[500],
                  ),
                ),
                SizedBox(height: 8.h),
                // Star Rating
                Row(
                  children: List.generate(
                    5,
                    (index) => Icon(
                      Icons.star,
                      size: 16.sp,
                      color: const Color(0xFF00A651),
                    ),
                  ),
                ),
                SizedBox(height: 8.h),
                // Price Row
                Row(
                  children: [
                    Text(
                      '\$${campaign.price.toStringAsFixed(0)}',
                      style: TextStyle(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF2D3142),
                      ),
                    ),
                    SizedBox(width: 8.w),
                    if (campaign.discount > 0)
                      Text(
                        '\$${(campaign.price + (campaign.price * campaign.discount / 100)).toStringAsFixed(0)}',
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: Colors.grey[400],
                          decoration: TextDecoration.lineThrough,
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
          // Add Button
          Container(
            width: 40.w,
            height: 40.h,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: IconButton(
              padding: EdgeInsets.zero,
              onPressed: () {},
              icon: Icon(
                Icons.add,
                color: Colors.grey,
                size: 24.sp,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
