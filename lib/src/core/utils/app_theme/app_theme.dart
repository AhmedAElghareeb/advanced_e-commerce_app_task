import 'package:advanced_ecommerce_app_task/src/core/utils/app_theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppTheme {
  static ThemeData get light {
    return ThemeData(
      useMaterial3: false,
      brightness: Brightness.light,
      primaryColor: AppColors.brand100,
      scaffoldBackgroundColor: AppColors.brand5,
      fontFamily: 'IBMPlexSansArabic',
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: AppColors.brand100,
      ),
      appBarTheme: AppBarTheme(
        elevation: 0,
        backgroundColor: AppColors.brand5,
        foregroundColor: AppColors.black80,
        surfaceTintColor: AppColors.brand100,
        iconTheme: IconThemeData(size: 20.0, color: AppColors.black80),
        centerTitle: true,
        titleTextStyle: TextStyle(
          fontSize: 20.sp,
          color: AppColors.black80,
          fontWeight: FontWeight.w600,
          fontFamily: 'IBMPlexSansArabic',
        ),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: AppColors.brand5,
        surfaceTintColor: Colors.transparent,
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: AppColors.brand5,
        selectedItemColor: AppColors.secondary5,
        unselectedItemColor: AppColors.brand5,
        selectedLabelStyle: TextStyle(
          fontSize: 12.sp,
          fontWeight: FontWeight.w600,
          color: AppColors.secondary60,
        ),
        unselectedLabelStyle: TextStyle(
          fontSize: 12.sp,
          fontWeight: FontWeight.w600,
          color: AppColors.gray10,
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: AppColors.brand5,
        surfaceTintColor: AppColors.brand5,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15.r),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.brand100,
          foregroundColor: AppColors.brand100,
          minimumSize: Size(323.w, 54.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.r),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          backgroundColor: AppColors.brand100,
          minimumSize: Size(323.w, 54.h),
          side: BorderSide(color: AppColors.brand10),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.r),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.gray5,
        isDense: true,
        hintStyle: TextStyle(
          color: AppColors.gray10,
          fontSize: 12.sp,
          fontWeight: FontWeight.w400,
        ),
        contentPadding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 16.w),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.r),
          borderSide: BorderSide(color: AppColors.gray10, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.r),
          borderSide: BorderSide(color: AppColors.brand100, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.r),
          borderSide: BorderSide(color: AppColors.error5, width: 1),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.r),
          borderSide: BorderSide(color: AppColors.error5, width: 1.5),
        ),
      ),
    );
  }

  static ThemeData get dark {
    return ThemeData(fontFamily: 'IBMPlexSansArabic');
    // const colors = darkColors; // Use the dark colors instance
    //
    // return ThemeData(
    //   useMaterial3: false,
    //   brightness: Brightness.dark,
    //   primaryColor: colors.primary,
    //   scaffoldBackgroundColor: colors.background,
    //   fontFamily: 'Cairo',
    //   extensions: const <ThemeExtension<dynamic>>[
    //     colors,
    //   ],
    //   appBarTheme: AppBarTheme(
    //     elevation: 0,
    //     backgroundColor: colors.card,
    //     foregroundColor: colors.text,
    //     surfaceTintColor: AppColors.primary,
    //     iconTheme: const IconThemeData(size: 20.0, color: colors.text),
    //     centerTitle: true,
    //     titleTextStyle: TextStyle(
    //       fontSize: 20.sp,
    //       color: colors.text,
    //       fontWeight: FontWeight.w600,
    //       fontFamily: 'Cairo',
    //     ),
    //   ),
    //   progressIndicatorTheme: const ProgressIndicatorThemeData(
    //     color: colors.primary,
    //   ),
    //   bottomNavigationBarTheme: BottomNavigationBarThemeData(
    //     backgroundColor: colors.card,
    //     selectedItemColor: AppColors.secondary,
    //     unselectedItemColor: colors.textSubtle,
    //     selectedLabelStyle: TextStyle(
    //       fontSize: 12.sp,
    //       fontWeight: FontWeight.w600,
    //       color: AppColors.secondary,
    //     ),
    //     unselectedLabelStyle: TextStyle(
    //       fontSize: 12.sp,
    //       fontWeight: FontWeight.w600,
    //       color: colors.textSubtle,
    //     ),
    //   ),
    //   bottomSheetTheme: const BottomSheetThemeData(
    //     backgroundColor: colors.card,
    //     surfaceTintColor: Colors.transparent, // Prevents Material 3 tint
    //   ),
    //   dialogTheme: DialogThemeData(
    //     backgroundColor: colors.card,
    //     surfaceTintColor: colors.card,
    //     shape: RoundedRectangleBorder(
    //         borderRadius: BorderRadius.circular(AppRadius.bR15)),
    //   ),
    //   elevatedButtonTheme: ElevatedButtonThemeData(
    //       style: ElevatedButton.styleFrom(
    //     backgroundColor: colors.primary,
    //     foregroundColor: colors.textInverse,
    //     minimumSize: Size(323.w, 54.h),
    //     shape: RoundedRectangleBorder(
    //         borderRadius: BorderRadius.circular(AppRadius.bR8)),
    //   )),
    //   outlinedButtonTheme: OutlinedButtonThemeData(
    //       style: OutlinedButton.styleFrom(
    //     backgroundColor: colors.background,
    //     minimumSize: Size(323.w, 54.h),
    //     side: const BorderSide(color: colors.primary),
    //     shape: RoundedRectangleBorder(
    //       borderRadius: BorderRadius.circular(AppRadius.bR8),
    //     ),
    //   )),
    //   inputDecorationTheme: InputDecorationTheme(
    //     filled: true,
    //     fillColor: colors.card,
    //     isDense: true,
    //     hintStyle: TextStyle(
    //       color: colors.textSubtle,
    //       fontSize: 12.sp,
    //       fontWeight: FontWeight.w400,
    //     ),
    //     contentPadding: EdgeInsets.symmetric(
    //       vertical: AppRadius.bR10,
    //       horizontal: AppSize.sW16,
    //     ),
    //     enabledBorder: OutlineInputBorder(
    //       borderRadius: BorderRadius.circular(AppRadius.bR8),
    //       borderSide: const BorderSide(color: colors.border, width: 1),
    //     ),
    //     focusedBorder: OutlineInputBorder(
    //       borderRadius: BorderRadius.circular(AppRadius.bR8),
    //       borderSide: const BorderSide(color: colors.primary, width: 1.5),
    //     ),
    //     errorBorder: OutlineInputBorder(
    //       borderRadius: BorderRadius.circular(AppRadius.bR8),
    //       borderSide: const BorderSide(color: colors.error, width: 1),
    //     ),
    //     focusedErrorBorder: OutlineInputBorder(
    //       borderRadius: BorderRadius.circular(AppRadius.bR8),
    //       borderSide: const BorderSide(color: colors.error, width: 1.5),
    //     ),
    //   ),
    //   textTheme: _getTextTheme(colors),
    // );
  }

  // static TextTheme _getTextTheme(AppColorsExtension colors) {
  //   return TextTheme(
  //     headlineLarge: TextStyle(
  //       color: colors.primary,
  //       fontSize: 24.sp,
  //       fontWeight: FontWeight.w700,
  //     ),
  //     headlineMedium: TextStyle(
  //       color: colors.primary,
  //       fontSize: 20.sp,
  //       fontWeight: FontWeight.w700,
  //     ),
  //     headlineSmall: TextStyle(
  //       color: colors.primary,
  //       fontSize: 18.sp,
  //       fontWeight: FontWeight.w700,
  //     ),
  //     titleLarge: TextStyle(
  //       color: colors.text,
  //       fontSize: 16.sp,
  //       fontWeight: FontWeight.w600,
  //     ),
  //     titleMedium: TextStyle(
  //       color: colors.text,
  //       fontSize: 14.sp,
  //       fontWeight: FontWeight.w600,
  //     ),
  //     titleSmall: TextStyle(
  //       color: colors.text,
  //       fontSize: 12.sp,
  //       fontWeight: FontWeight.w600,
  //     ),
  //     bodyLarge: TextStyle(
  //       color: colors.text,
  //       fontSize: 10.sp,
  //       fontWeight: FontWeight.w500,
  //     ),
  //     bodyMedium: TextStyle(
  //       color: colors.text,
  //       fontSize: 16.sp,
  //       fontWeight: FontWeight.w600,
  //     ),
  //     bodySmall: TextStyle(
  //       color: colors.text,
  //       fontSize: 6.sp,
  //       fontWeight: FontWeight.w600,
  //     ),
  //   );
  // }
}
