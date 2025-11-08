import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomBottomNavBar extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onItemTapped;

  const CustomBottomNavBar({
    super.key,
    required this.selectedIndex,
    required this.onItemTapped,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70.h,
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10.r,
            offset: Offset(0, -2.h),
          ),
        ],
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(
                icon: Icons.home,
                index: 0,
                isSelected: selectedIndex == 0,
              ),
              _buildNavItem(
                icon: Icons.favorite_border,
                index: 1,
                isSelected: selectedIndex == 1,
              ),
              SizedBox(width: 60.w), // Space for center FAB
              _buildNavItem(
                icon: Icons.receipt_long_outlined,
                index: 2,
                isSelected: selectedIndex == 2,
              ),
              _buildNavItem(
                icon: Icons.menu,
                index: 3,
                isSelected: selectedIndex == 3,
              ),
            ],
          ),
          // Center Floating Action Button
          Positioned(
            left: MediaQuery.of(context).size.width / 2 - 35.w,
            top: -20.h,
            child: GestureDetector(
              onTap: () => onItemTapped(4),
              child: Container(
                width: 70.w,
                height: 70.h,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFF00A651), // Green color
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF00A651).withOpacity(0.3),
                      blurRadius: 15.r,
                      offset: Offset(0, 5.h),
                    ),
                  ],
                ),
                child: Icon(
                  Icons.shopping_cart,
                  color: Colors.white,
                  size: 32.sp,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem({
    required IconData icon,
    required int index,
    required bool isSelected,
  }) {
    return GestureDetector(
      onTap: () => onItemTapped(index),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        child: Icon(
          icon,
          color: isSelected
              ? const Color(0xFF00A651) // Green when selected
              : Colors.grey[400], // Grey when not selected
          size: 28.sp,
        ),
      ),
    );
  }
}
