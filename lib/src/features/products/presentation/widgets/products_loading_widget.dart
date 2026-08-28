import 'package:advanced_ecommerce_app_task/src/core/utils/app_theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProductsLoadingWidget extends StatefulWidget {
  const ProductsLoadingWidget({super.key});

  @override
  State<ProductsLoadingWidget> createState() => _ProductsLoadingWidgetState();
}

class _ProductsLoadingWidgetState extends State<ProductsLoadingWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    )..repeat(reverse: true);
    _animation = Tween<double>(begin: 0.3, end: 0.8).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.72,
        crossAxisSpacing: 12.w,
        mainAxisSpacing: 12.h,
      ),
      itemCount: 6,
      itemBuilder: (context, index) {
        return FadeTransition(
          opacity: _animation,
          child: Card(
            color: AppColors.white,
            elevation: 1,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColors.grey.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(12.r),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.all(8.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        height: 10.h,
                        width: 60.w,
                        color: AppColors.grey.withValues(alpha: 0.2),
                      ),
                      SizedBox(height: 6.h),
                      Container(
                        height: 14.h,
                        width: double.infinity,
                        color: AppColors.grey.withValues(alpha: 0.2),
                      ),
                      SizedBox(height: 6.h),
                      Container(
                        height: 10.h,
                        width: 40.w,
                        color: AppColors.grey.withValues(alpha: 0.2),
                      ),
                      SizedBox(height: 12.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            height: 16.h,
                            width: 50.w,
                            color: AppColors.grey.withValues(alpha: 0.2),
                          ),
                          Container(
                            height: 24.h,
                            width: 60.w,
                            decoration: BoxDecoration(
                              color: AppColors.grey.withValues(alpha: 0.2),
                              borderRadius: BorderRadius.circular(4.r),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
