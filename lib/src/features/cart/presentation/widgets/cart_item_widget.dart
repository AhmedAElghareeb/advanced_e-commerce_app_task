import 'package:cached_network_image/cached_network_image.dart';
import 'package:advanced_ecommerce_app_task/src/core/components/text_widget/custom_text_widget.dart';
import 'package:advanced_ecommerce_app_task/src/core/utils/app_theme/app_colors.dart';
import 'package:advanced_ecommerce_app_task/src/features/cart/cubit/cart_cubit.dart';
import 'package:advanced_ecommerce_app_task/src/features/cart/data/models/cart_item_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CartItemWidget extends StatelessWidget {
  final CartItemModel item;

  const CartItemWidget({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final cartCubit = CartCubit.get(context);
    final product = item.product;

    return Card(
      color: AppColors.white,
      margin: EdgeInsets.only(bottom: 12.h),
      elevation: 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.r),
        side: BorderSide(
          color: AppColors.grey.withOpacity(0.1),
          width: 1,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(12.w),
        child: Row(
          children: [
            // Product Image
            ClipRRect(
              borderRadius: BorderRadius.circular(8.r),
              child: CachedNetworkImage(
                imageUrl: product.thumbnail,
                width: 70.w,
                height: 70.h,
                fit: BoxFit.cover,
                placeholder: (context, url) => Container(
                  color: AppColors.grey.withOpacity(0.1),
                  child: const Center(
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                ),
                errorWidget: (context, url, error) => Container(
                  color: AppColors.grey.withOpacity(0.1),
                  child: Icon(Icons.broken_image, color: AppColors.grey, size: 24.sp),
                ),
              ),
            ),
            SizedBox(width: 12.w),

            // Details
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText.titleMedium(
                    product.title,
                    textStyle: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: AppColors.black,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.bold,
                        ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.start,
                  ),
                  SizedBox(height: 4.h),
                  CustomText.bodyMedium(
                    '\$${product.price.toStringAsFixed(2)}',
                    textStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.grey,
                          fontSize: 12.sp,
                        ),
                    textAlign: TextAlign.start,
                  ),
                  SizedBox(height: 8.h),
                  
                  // Quantity Controls
                  Row(
                    children: [
                      _buildQuantityButton(
                        icon: Icons.remove,
                        onPressed: () => cartCubit.decrementQuantity(product.id),
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 12.w),
                        child: CustomText.titleMedium(
                          item.quantity.toString(),
                          textStyle: Theme.of(context).textTheme.titleMedium?.copyWith(
                                color: AppColors.black,
                                fontSize: 14.sp,
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                      ),
                      _buildQuantityButton(
                        icon: Icons.add,
                        onPressed: () => cartCubit.incrementQuantity(product.id),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            
            // Subtotal & Delete Action
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                IconButton(
                  icon: Icon(Icons.delete_outline, color: AppColors.red, size: 22.sp),
                  onPressed: () => cartCubit.removeFromCart(product.id),
                ),
                SizedBox(height: 8.h),
                CustomText.titleMedium(
                  '\$${item.subtotal.toStringAsFixed(2)}',
                  textStyle: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: AppColors.primary,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.bold,
                      ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuantityButton({required IconData icon, required VoidCallback onPressed}) {
    return SizedBox(
      height: 28.h,
      width: 28.w,
      child: IconButton(
        padding: EdgeInsets.zero,
        icon: Icon(icon, size: 16.sp),
        color: AppColors.black,
        style: IconButton.styleFrom(
          backgroundColor: AppColors.grey.withOpacity(0.1),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(6.r),
          ),
        ),
        onPressed: onPressed,
      ),
    );
  }
}
