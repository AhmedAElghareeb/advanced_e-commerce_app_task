import 'package:advanced_ecommerce_app_task/src/core/components/app_appbars/global_appbar.dart';
import 'package:advanced_ecommerce_app_task/src/core/components/buttons/app_button.dart';
import 'package:advanced_ecommerce_app_task/src/core/components/text_widget/custom_text_widget.dart';
import 'package:advanced_ecommerce_app_task/src/core/utils/app_theme/app_colors.dart';
import 'package:advanced_ecommerce_app_task/src/core/utils/app_toast.dart';
import 'package:advanced_ecommerce_app_task/src/features/cart/cubit/cart_cubit.dart';
import 'package:advanced_ecommerce_app_task/src/features/cart/presentation/widgets/cart_item_widget.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: GlobalAppbar(
        title: 'yourCart'.tr(),
        showBackButton: true,
        onBackPressed: () => context.pop(),
        actions: [
          BlocBuilder<CartCubit, CartState>(
            builder: (context, state) {
              if (state.isEmpty) return const SizedBox.shrink();
              return IconButton(
                icon: Icon(
                  Icons.delete_sweep_outlined,
                  color: AppColors.red,
                  size: 24.sp,
                ),
                onPressed: () {
                  CartCubit.get(context).clearCart();
                  AppToast.showSuccess('cartCleared'.tr());
                },
              );
            },
          ),
          SizedBox(width: 8.w),
        ],
      ),
      body: SafeArea(
        child: BlocBuilder<CartCubit, CartState>(
          builder: (context, state) {
            if (state.isEmpty) {
              return Center(
                child: Padding(
                  padding: EdgeInsets.all(24.w),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.shopping_cart_outlined,
                        size: 100.sp,
                        color: AppColors.grey.withValues(alpha: 0.5),
                      ),
                      SizedBox(height: 16.h),
                      CustomText.titleLarge(
                        'cartIsEmpty'.tr(),
                        textStyle: Theme.of(context).textTheme.titleLarge
                            ?.copyWith(
                              color: AppColors.black,
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                      SizedBox(height: 24.h),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 32.w),
                        child: AppButton<void>(
                          title: 'continueShopping'.tr(),
                          onPressed: () => context.pop(),
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }

            return Column(
              children: [
                // Cart Items List
                Expanded(
                  child: ListView.builder(
                    padding: EdgeInsets.all(16.w),
                    itemCount: state.items.length,
                    itemBuilder: (context, index) {
                      return CartItemWidget(item: state.items[index]);
                    },
                  ),
                ),

                // Cart Summary Section
                Container(
                  padding: EdgeInsets.all(20.w),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.05),
                        offset: const Offset(0, -4),
                        blurRadius: 10,
                      ),
                    ],
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(20.r),
                    ),
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          CustomText.titleMedium(
                            'totalItems'.tr(),
                            textStyle: Theme.of(context).textTheme.titleMedium
                                ?.copyWith(
                                  color: AppColors.grey,
                                  fontSize: 14.sp,
                                ),
                          ),
                          CustomText.titleMedium(
                            state.totalItems.toString(),
                            textStyle: Theme.of(context).textTheme.titleMedium
                                ?.copyWith(
                                  color: AppColors.black,
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                        ],
                      ),
                      SizedBox(height: 8.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          CustomText.titleLarge(
                            'total'.tr(),
                            textStyle: Theme.of(context).textTheme.titleLarge
                                ?.copyWith(
                                  color: AppColors.black,
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                          CustomText.titleLarge(
                            '\$${state.totalPrice.toStringAsFixed(2)}',
                            textStyle: Theme.of(context).textTheme.titleLarge
                                ?.copyWith(
                                  color: AppColors.primary,
                                  fontSize: 18.sp,
                                  fontWeight: FontWeight.w800,
                                ),
                          ),
                        ],
                      ),
                      SizedBox(height: 20.h),
                      AppButton<void>(
                        title: 'payment'.tr(),
                        onPressed: () {
                          AppToast.showSuccess('paymentSuccess'.tr());
                          CartCubit.get(context).clearCart();
                          context.pop();
                        },
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
