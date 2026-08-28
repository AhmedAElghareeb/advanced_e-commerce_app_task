import 'package:advanced_ecommerce_app_task/src/core/helpers/prefs_helper.dart';
import 'package:advanced_ecommerce_app_task/src/core/language/language_helper/language_helper.dart';
import 'package:advanced_ecommerce_app_task/src/core/language/language_helper/language_manager.dart';
import 'package:advanced_ecommerce_app_task/src/core/network/bloc_observer.dart';
import 'package:advanced_ecommerce_app_task/src/core/utils/di.dart';
import 'package:advanced_ecommerce_app_task/src/features/app.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void main() async {
  /// flutter binding
  WidgetsFlutterBinding.ensureInitialized();

  /// orientation
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  /// init services
  await Future.wait([
    // Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform),
    EasyLocalization.ensureInitialized(),
    CacheStorage.init(),
    ScreenUtil.ensureScreenSize(),
  ]);

  /// di setup
  await setupDi();

  /// bloc observer
  Bloc.observer = AppBlocObserver();

  /// run app
  runApp(
    EasyLocalization(
      supportedLocales: Languages.supportLocales,
      path: 'assets/translations',
      saveLocale: true,
      startLocale: Locale(LanguageManager.currentLang),
      fallbackLocale: const Locale('ar'),
      child: const MyApp(),
    ),
  );
}
