import 'package:advanced_ecommerce_app_task/src/core/components/text_widget/custom_text_widget.dart';
import 'package:advanced_ecommerce_app_task/src/core/utils/app_theme/app_colors.dart';
import 'package:advanced_ecommerce_app_task/src/features/products/cubit/products_cubit.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CategoriesList extends StatelessWidget {
  const CategoriesList({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductsCubit, ProductsState>(
      buildWhen: (previous, current) =>
          previous.categories != current.categories ||
          previous.selectedCategory != current.selectedCategory ||
          previous.categoriesStatus != current.categoriesStatus,
      builder: (context, state) {
        if (state.categoriesStatus == CategoriesStatus.loading &&
            state.categories.isEmpty) {
          return SizedBox(
            height: 48.h,
            child: const Center(child: CircularProgressIndicator()),
          );
        }

        if (state.categoriesStatus == CategoriesStatus.error &&
            state.categories.isEmpty) {
          return SizedBox(
            height: 48.h,
            child: Center(
              child: CustomText.bodySmall(
                state.message.isNotEmpty
                    ? state.message
                    : 'noCategoriesFound'.tr(),
                textStyle: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(color: AppColors.red),
              ),
            ),
          );
        }

        final categories = state.categories;

        return SizedBox(
          height: 48.h,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            itemCount: categories.length + 1,
            itemBuilder: (context, index) {
              final isAll = index == 0;
              final category = isAll ? null : categories[index - 1];
              final isSelected = isAll
                  ? state.selectedCategory == null
                  : state.selectedCategory == category;

              final String displayName = isAll
                  ? 'all'.tr()
                  : (category?.name ?? '');

              return Padding(
                padding: EdgeInsetsDirectional.only(end: 8.w),
                child: ChoiceChip(
                  label: CustomText.titleSmall(
                    displayName,
                    textStyle: Theme.of(context).textTheme.titleSmall?.copyWith(
                      color: isSelected ? AppColors.white : AppColors.black,
                      fontWeight: isSelected
                          ? FontWeight.w700
                          : FontWeight.w500,
                      fontSize: 14.sp,
                    ),
                  ),
                  selected: isSelected,
                  selectedColor: AppColors.primary,
                  backgroundColor: AppColors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20.r),
                    side: BorderSide(
                      color: isSelected
                          ? AppColors.primary
                          : AppColors.grey.withValues(alpha: 0.3),
                      width: 1,
                    ),
                  ),
                  showCheckmark: false,
                  onSelected: (selected) {
                    if (selected) {
                      ProductsCubit.get(context).selectCategory(category);
                    }
                  },
                ),
              );
            },
          ),
        );
      },
    );
  }
}
