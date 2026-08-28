import 'package:advanced_ecommerce_app_task/src/core/components/app_appbars/global_appbar.dart';
import 'package:advanced_ecommerce_app_task/src/core/components/text_widget/custom_text_widget.dart';
import 'package:advanced_ecommerce_app_task/src/core/navigation/app_routes.dart';
import 'package:advanced_ecommerce_app_task/src/core/utils/app_theme/app_colors.dart';
import 'package:advanced_ecommerce_app_task/src/features/cart/cubit/cart_cubit.dart';
import 'package:advanced_ecommerce_app_task/src/features/products/cubit/products_cubit.dart';
import 'package:advanced_ecommerce_app_task/src/features/products/presentation/widgets/categories_list.dart';
import 'package:advanced_ecommerce_app_task/src/features/products/presentation/widgets/products_grid.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class ProductsScreen extends StatelessWidget {
  const ProductsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ProductsCubit()..initData(),
      child: Scaffold(
        appBar: GlobalAppbar(
          title: 'products'.tr(),
          showBackButton: false,
          actions: [
            BlocBuilder<CartCubit, CartState>(
              builder: (context, state) {
                return Stack(
                  alignment: Alignment.center,
                  children: [
                    IconButton(
                      icon: Icon(
                        Icons.shopping_cart_outlined,
                        color: AppColors.black,
                        size: 26.sp,
                      ),
                      onPressed: () => context.push(AppRoutes.cart),
                    ),
                    if (state.totalItems > 0)
                      Positioned(
                        right: 6.w,
                        top: 6.h,
                        child: Container(
                          padding: EdgeInsets.all(2.w),
                          decoration: BoxDecoration(
                            color: AppColors.red,
                            shape: BoxShape.circle,
                          ),
                          constraints: BoxConstraints(
                            minWidth: 16.w,
                            minHeight: 16.h,
                          ),
                          child: Center(
                            child: CustomText.bodySmall(
                              state.totalItems.toString(),
                              textStyle: Theme.of(context).textTheme.bodySmall
                                  ?.copyWith(
                                    color: AppColors.white,
                                    fontSize: 10.sp,
                                    fontWeight: FontWeight.bold,
                                  ),
                            ),
                          ),
                        ),
                      ),
                  ],
                );
              },
            ),
            SizedBox(width: 8.w),
          ],
        ),
        body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              BlocBuilder<ProductsCubit, ProductsState>(
                buildWhen: (prev, curr) => prev.isOffline != curr.isOffline,
                builder: (context, state) {
                  if (!state.isOffline) return const SizedBox.shrink();
                  return Container(
                    width: double.infinity,
                    color: AppColors.warning80,
                    padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 16.w),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.wifi_off, color: AppColors.white, size: 16.sp),
                        SizedBox(width: 8.w),
                        Expanded(
                          child: CustomText.bodySmall(
                            'offlineModeWarning'.tr(),
                            textStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                                  color: AppColors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12.sp,
                                ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
              SizedBox(height: 12.h),
              const CategoriesList(),
              SizedBox(height: 8.h),
              ProductsGrid(),
            ],
          ),
        ),
      ),
    );
  }
}
