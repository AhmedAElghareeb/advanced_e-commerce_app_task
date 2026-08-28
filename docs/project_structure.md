# Project File Structure & Codebase Handover

This document provides a complete breakdown of the files and directories in this codebase, explaining their roles in the Clean Architecture pattern followed by the project.

---

## 📂 Root Directories & Files

- **`pubspec.yaml`**: The Flutter project manifest, defining package dependencies (Dio, BLoC, Go Router, Easy Localization, ScreenUtil, GetIt, sqflite, connectivity_plus, etc.) and assets configuration (translations, fonts, images, SVG).
- **`analysis_options.yaml`**: The static analysis rules configuration.
- **`create_feature.ps1`**: A PowerShell scaffolding script used to quickly generate a new feature conforming to the project's folder structure (creates cubit, data services/models, presentation screens/widgets).
- **`assets/`**: Contains static resources:
  - `translations/`: `en.json` and `ar.json` for localization.
  - `fonts/`: `IBMPlexSansArabic` fonts.
  - `svg/` & `images/`: Asset graphics.
- **`docs/`**: Documentation files and assets:
  - `project_structure.md`: The file structure breakdown guide.
  - `screenshots/`: App screenshots gallery.

---

## 📁 The `lib/` Directory

### 📍 Main Entry Point
- **[lib/main.dart](file:///D:/Futter%20Projects/advanced_ecommerce_app_task/lib/main.dart)**: Initializer for the Flutter binding, preferred device orientation (portrait), caching storage, screen util size settings, Dependency Injection setup (`setupDi()`), and running the `MyApp` wrapped in `EasyLocalization`.

---

### 📁 `lib/src/core/`
This folder contains the common codebase foundations, global components, helpers, and utilities shared across the app.

#### 1. `components/`
Reusable UI components divided into specific groups:
- `app_appbars/`: Reusable app bars (e.g. `GlobalAppbar`).
- `buttons/`: Common button configurations like `LoadingButton`, `AppButton`, `FilterButton`, etc.
- `text_fields/`: Pre-styled text input fields (e.g., `AppTextField`, `SearchTextField`).
- `shared/` & `text_widget/`: Common layouts and specialized UI components.

#### 2. `constants/`
Holds key-value configurations:
- `app_const.dart`: High-level application values (e.g., App Name).
- `cache_constants.dart`: Cache preference keys.

#### 3. `extensions/`
Useful Dart extensions for cleaner code:
- `assets_extension.dart`: Quick helper for loading asset strings.
- `file_extensions.dart`: Helper properties/functions on File objects.
- `nullable_extensions.dart`: Null safety helpers.
- `validations_extensions.dart`: Input validators (regex for email, phone, etc.).

#### 4. `helpers/`
Utility classes for general application needs:
- `prefs_helper.dart` (`CacheStorage`): Wrapper for `SharedPreferences` to synchronous/asynchronous read/write/delete operations.
- `db_helper.dart` (`DatabaseHelper`): SQLite helper managing products, categories, and shopping cart database persistence.
- `image_picker_helper.dart` & `file_picker_helper.dart`: Wrapping file and photo selection.
- `file_compression_helper.dart`: Compressor for picked images.
- `launcher_helper.dart`: Actions like dialer, maps, external browser loading via `url_launcher`.
- `validation_helper.dart`: Custom form validation logic.

#### 5. `language/`
Handles translation helpers and localization structure:
- `language_helper/language_manager.dart`: Current selected language tracker.
- `language_helper/language_helper.dart`: Supported locales definition (`ar` & `en`).

#### 6. `navigation/`
Declarative navigation:
- `app_router.dart`: Sets up the `GoRouter` instance, the global `navigatorKey`, error pages, and defines paths/transition mappings. Also contains a `DoubleBackLogic` helper to handle exiting the app with double taps.
- `app_routes.dart`: Constant paths for application routes (splash, products, cart).

#### 7. `network/`
The API calling system:
- `dio_manager.dart`: Configures Dio request rules, timeouts, and maps HTTP error status codes to user-friendly messages.
- `api_helper.dart`: A mixin (`ApiHelper`) that wraps network futures to return Dartz `Either<ErrorModel, X>` responses.
- `bloc_observer.dart`: Logger to track Bloc lifecycle events (transitions, events, errors) in the debug console.
- `models/`:
  - `api_response_model.dart`: Standardized structure for successful endpoint responses.
  - `error_model.dart`: Structure for API-returned errors.
  - `pagination_model.dart`: Structure for lists with paginated metadata.
  - `user_model.dart` / `user_response_model.dart`: Models for parsing user profile data.

#### 8. `utils/`
Common infrastructure wiring:
- `di.dart`: Resolves and registers GetIt dependency injection singletons (Dio network client, SharedPreferences, Picker utilities, etc.).
- `settings.dart`: Handles loading saved configurations (such as user bearer tokens).
- `app_spaces.dart`: Padding, margin, and gap size constants.
- `app_theme/`: Defines styling tokens (`AppColors`, `AppTheme` light/dark specifications, and `ThemeCubit` for changing/persisting themes).

---

### 📁 `lib/src/features/`
This folder houses features in individual self-contained directories.

- **`app.dart`**: The main application widget (`MyApp`) that wraps everything inside `ScreenUtilInit`, `ThemeCubit`'s `BlocBuilder`, `RefreshConfiguration` (pull-to-refresh configs), and `MaterialApp.router` (wiring the GoRouter, delegates, and localizations). Scopes the persistent `CartCubit` globally.
- **`start/`**: Initial application launch experience:
  - `splash/splash_screen.dart`: E-commerce splash launcher that automatically transitions to the products screen after 2 seconds.
- **`products/`**: E-commerce products catalog listing module:
  - `cubit/`: `ProductsCubit` and `ProductsState` managing pagination, lists, category filters, database caching, and real-time connectivity sync.
  - `data/models/`: Models for `ProductModel`, `ProductsResponseModel`, and `ProductCategoryModel`.
  - `data/service/`: `ProductsService` / `ProductsServiceImpl` connecting to the products API.
  - `presentation/screens/`: `ProductsScreen` view entry.
  - `presentation/widgets/`: Grid list layout, single item cards, categories chips list, skeleton indicators, and offline mode notification banner.
- **`cart/`**: E-commerce shopping cart module:
  - `cubit/`: `CartCubit` and `CartState` managing add, remove, increment, decrement, and clear actions, with background SQLite persistence.
  - `data/models/`: `CartItemModel` mapping product to quantity.
  - `presentation/screens/`: `CartScreen` view showing summary totals and checking out.
  - `presentation/widgets/`: `CartItemWidget` listing item quantities and delete options.
