import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import '../../../banner/presentation/bloc/banner_bloc.dart';
import '../../../banner/presentation/bloc/banner_state.dart';
import '../../../config/presentation/bloc/config_bloc.dart';
import '../../../config/presentation/bloc/config_state.dart';

class BannerCarouselWidget extends StatefulWidget {
  const BannerCarouselWidget({super.key});

  @override
  State<BannerCarouselWidget> createState() => _BannerCarouselWidgetState();
}

class _BannerCarouselWidgetState extends State<BannerCarouselWidget> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BannerBloc, BannerState>(
      builder: (context, state) {
        if (state is BannerLoading) {
          return SizedBox(
            height: 160.h,
            child: const Center(child: CircularProgressIndicator()),
          );
        }

        if (state is BannerError) {
          return SizedBox(
            height: 160.h,
            child: Center(child: Text('Error: ${state.message}')),
          );
        }

        if (state is BannerLoaded) {
          if (state.banners.isEmpty) {
            return const SizedBox.shrink();
          }

          return Column(
            children: [
              CarouselSlider.builder(
                itemCount: state.banners.length,
                options: CarouselOptions(
                  height: 140.h,
                  viewportFraction: 0.9,
                  autoPlay: true,
                  autoPlayInterval: const Duration(seconds: 3),
                  enlargeCenterPage: false,
                  onPageChanged: (index, reason) {
                    setState(() {
                      _currentIndex = index;
                    });
                  },
                ),
                itemBuilder: (context, i, realIndex) {
                  final banner = state.banners[i];
                  final url = banner.imageFullUrl.isNotEmpty
                      ? banner.imageFullUrl
                      : (banner.food?.image_full_url ??
                          'https://img.pikbest.com/origin/08/97/67/00hpIkbEsTC27.jpg!w700wp');

                  return Padding(
                    padding: EdgeInsets.only(right: 8.w),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16.r),
                      child: CachedNetworkImage(
                        imageUrl: url,
                        fit: BoxFit.cover,
                        width: double.infinity,
                        placeholder: (context, url) => Container(
                          color: Colors.grey[200],
                          child: Center(
                            child: CircularProgressIndicator(strokeWidth: 2.w),
                          ),
                        ),
                        errorWidget: (context, url, error) => Container(
                          color: Colors.grey[300],
                          child: Icon(
                            Icons.image,
                            color: Colors.grey,
                            size: 40.sp,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
              SizedBox(height: 12.h),
              // Carousel Indicators (Dots)
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  state.banners.length,
                  (index) => Container(
                    width: 8.w,
                    height: 8.h,
                    margin: EdgeInsets.symmetric(horizontal: 4.w),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: _currentIndex == index
                          ? const Color(0xFF00A651) // Green for active dot
                          : const Color(0xFFE0E0E0), // Light grey for inactive
                    ),
                  ),
                ),
              ),
            ],
          );
        }

        return const SizedBox.shrink();
      },
    );
  }
}
