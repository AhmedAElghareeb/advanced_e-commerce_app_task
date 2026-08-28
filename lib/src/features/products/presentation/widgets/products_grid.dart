import 'package:advanced_ecommerce_app_task/src/core/components/shared/exception_widget.dart';
import 'package:advanced_ecommerce_app_task/src/core/components/shared/pagination_widget.dart';
import 'package:advanced_ecommerce_app_task/src/core/components/text_widget/custom_text_widget.dart';
import 'package:advanced_ecommerce_app_task/src/core/utils/app_theme/app_colors.dart';
import 'package:advanced_ecommerce_app_task/src/features/products/cubit/products_cubit.dart';
import 'package:advanced_ecommerce_app_task/src/features/products/presentation/widgets/product_card.dart';
import 'package:advanced_ecommerce_app_task/src/features/products/presentation/widgets/products_loading_widget.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProductsGrid extends StatelessWidget {
  const ProductsGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductsCubit, ProductsState>(
      builder: (context, state) {
        final cubit = ProductsCubit.get(context);

        if (state.productsStatus == ProductsStatus.initial ||
            (state.productsStatus == ProductsStatus.loading &&
                state.products.isEmpty)) {
          return const Expanded(child: ProductsLoadingWidget());
        }

        if (state.productsStatus == ProductsStatus.error &&
            state.products.isEmpty) {
          return Expanded(
            child: Center(
              child: ExceptionWidget(
                error: state.message.isNotEmpty
                    ? state.message
                    : 'somethingWentWrong'.tr(),
                onClick: () async => cubit.getProducts(reset: true),
              ),
            ),
          );
        }

        if (state.products.isEmpty) {
          return Expanded(
            child: Center(
              child: CustomText.titleMedium(
                'noProductsFound'.tr(),
                textStyle: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(color: AppColors.grey),
              ),
            ),
          );
        }

        return Expanded(
          child: Column(
            children: [
              Expanded(
                child: PaginationWidget(
                  refreshKey: cubit.refreshKey,
                  refreshController: cubit.refreshController,
                  enableOnLoad: state.hasMore,
                  enableOnRefresh: true,
                  onRefresh: () => cubit.onRefresh(),
                  onLoading: () => cubit.loadMore(),
                  child: GridView.builder(
                    padding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 8.h,
                    ),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.72,
                      crossAxisSpacing: 12.w,
                      mainAxisSpacing: 12.h,
                    ),
                    itemCount: state.products.length,
                    itemBuilder: (context, index) {
                      return ProductCard(product: state.products[index]);
                    },
                  ),
                ),
              ),
              if (state.paginationError != null)
                Container(
                  padding: EdgeInsets.symmetric(
                    vertical: 2.h,
                    horizontal: 16.w,
                  ),
                  color: AppColors.red.withValues(alpha: 0.1),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: CustomText.bodySmall(
                          'network.${state.paginationError!}'.tr(),
                          textStyle: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(
                                color: AppColors.red,
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w600,
                              ),
                          textAlign: TextAlign.start,
                        ),
                      ),
                      TextButton(
                        onPressed: () => cubit.loadMore(),
                        child: CustomText.bodySmall(
                          'retry'.tr(),
                          textStyle: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(
                                color: AppColors.primary,
                                fontWeight: FontWeight.w400,
                                fontSize: 12.sp,
                              ),
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
