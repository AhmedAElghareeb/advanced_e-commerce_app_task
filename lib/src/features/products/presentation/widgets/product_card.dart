import 'package:cached_network_image/cached_network_image.dart';
import 'package:advanced_ecommerce_app_task/src/core/components/buttons/app_button.dart';
import 'package:advanced_ecommerce_app_task/src/core/components/text_widget/custom_text_widget.dart';
import 'package:advanced_ecommerce_app_task/src/core/utils/app_theme/app_colors.dart';
import 'package:advanced_ecommerce_app_task/src/features/cart/cubit/cart_cubit.dart';
import 'package:advanced_ecommerce_app_task/src/features/products/data/models/product_model.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProductCard extends StatelessWidget {
  final ProductModel product;

  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.white,
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Product Image
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.vertical(top: Radius.circular(12.r)),
              child: CachedNetworkImage(
                imageUrl: product.thumbnail,
                fit: BoxFit.cover,
                width: double.infinity,
                placeholder: (context, url) => Container(
                  color: AppColors.grey.withValues(alpha:0.1),
                  child: const Center(
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                ),
                errorWidget: (context, url, error) => Container(
                  color: AppColors.grey.withValues(alpha:0.1),
                  child: Icon(Icons.broken_image, color: AppColors.grey, size: 40.sp),
                ),
              ),
            ),
          ),
          
          Padding(
            padding: EdgeInsets.all(8.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Category Tag
                CustomText.bodySmall(
                  product.category.toUpperCase(),
                  textStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.grey,
                        fontSize: 10.sp,
                        fontWeight: FontWeight.w600,
                      ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 2.h),

                // Title
                CustomText.titleMedium(
                  product.title,
                  textStyle: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: AppColors.black,
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w700,
                      ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.start,
                ),
                SizedBox(height: 4.h),

                // Rating
                Row(
                  children: [
                    Icon(Icons.star, color: Colors.amber, size: 14.sp),
                    SizedBox(width: 2.w),
                    CustomText.bodySmall(
                      product.rating.toString(),
                      textStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                            fontWeight: FontWeight.bold,
                            fontSize: 11.sp,
                          ),
                    ),
                  ],
                ),
                SizedBox(height: 8.h),

                // Price and Add to Cart Button
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CustomText.titleLarge(
                      '\$${product.price.toStringAsFixed(2)}',
                      textStyle: Theme.of(context).textTheme.titleLarge?.copyWith(
                            color: AppColors.primary,
                            fontSize: 15.sp,
                            fontWeight: FontWeight.w800,
                          ),
                    ),
                    SizedBox(
                      height: 32.h,
                      width: 80.w,
                      child: AppButton<void>(
                        borderRadius: 6.r,
                        padding: EdgeInsets.zero,
                        backgroundColor: AppColors.primary,
                        title: 'addToCart'.tr(),
                        fontSize: 10.sp,
                        fontWeight: FontWeight.bold,
                        fontColor: AppColors.white,
                        onPressed: () {
                          CartCubit.get(context).addToCart(product);
                        },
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
  }
}
