# Advanced E-Commerce App (WooCommerce Simulation)

A production-ready e-commerce mobile application simulation built with Flutter following clean architecture, robust state management practices, local SQLite caching, and connection auto-synchronization.

## 📸 Screenshots

<p align="center">
  <img src="docs/screenshots/catalog_screen.jpg" width="180" alt="Catalog Screen" />
  <img src="docs/screenshots/category_view.jpg" width="180" alt="Category View" />
  <img src="docs/screenshots/skeleton_loader.jpg" width="180" alt="Skeleton Loading" />
  <img src="docs/screenshots/cart_screen.jpg" width="180" alt="Shopping Cart" />
  <img src="docs/screenshots/payment_success.jpg" width="180" alt="Checkout Success" />
</p>

## 📱 Features

- **Products Listing**: Displays a responsive grid of products fetched from DummyJSON.
- **Infinite Pagination**: True infinite scrolling, loading 10 items at a time automatically as the user scrolls to the bottom of the grid.
- **Category Filtering**: A horizontal list of product category chips (including a local "All" option) to filter product lists. Changing selection resets the page and loads the respective category's products.
- **Local Shopping Cart**: Handles adding items, incrementing/decrementing quantities, deleting items, and calculating total count and price on the client side using a distinct `CartCubit`.
- **Error & Loading States**: Displays custom animated skeleton screens while loading, user-friendly messages for initial network/server failures with a Retry option, and a persistent bottom retry banner for pagination failures without hiding previously loaded items.
- **Internationalization**: Full language support (English & Arabic) through EasyLocalization.
- **Offline Mode & SQLite Caching**: Implements structured database-level offline persistence using **SQLite (`sqflite`)** to cache product lists (caching the first page of products per category) and the categories index.
- **Persistent Shopping Cart**: Persists cart items locally in SQLite (`sqflite`), keeping cart contents and calculated totals intact even if the app is closed or the device is offline.
- **Instant Connection Sync**: Uses `connectivity_plus` to monitor device connection status in real time. If connection is restored after an offline event, the app automatically synchronizes data instantly without manual refresh.
- **Slow Network Fail-Fast Timeouts**: Network calls fail-fast after **8 seconds** on slow connections, reverting gracefully to cached local database structures.
- **Offline Warning Banner**: Informs users via a warning banner at the top of the catalog screen when displaying cached local results.

---

## 🏗️ Architecture & State Management

The application is structured according to Clean Architecture guidelines adapted to Flutter feature modularity:

- **Features Modularisation**:
  - `lib/src/features/products/`: Houses the products listing, category chips, database caching, pagination logic, and search.
  - `lib/src/features/cart/`: Handles local shopping cart states, SQL persistence, totals, and quantity controls.
- **State Management (BLoC/Cubit)**:
  - `ProductsCubit` (screen-level scope): Manages categories, selected category filters, product lists, and pagination states (uses a `RefreshController` interface to interact with pull-to-refresh widgets). Listens to connectivity streams to trigger auto-syncs.
  - `CartCubit` (application-level scope in `app.dart`): Initializes items from SQLite and persists quantity modifications instantly to SQL tables.
- **Database Layer**: Built on plain SQLite (`sqflite`) encapsulated in a singleton `DatabaseHelper` class, providing zero-overhead, type-safe mapper caching.
- **Network Layer**: Uses a unified `Dio` client singleton wrapper `DioManager` combined with the Dartz `Either<ErrorModel, T>` functional programming pattern via the `ApiHelper` mixin.
- **Dependency Injection**: Services are registered in GetIt container setup in [di.dart](lib/src/core/utils/di.dart).
- **Declarative Navigation**: Built on `GoRouter` using paths defined in [app_routes.dart](lib/src/core/navigation/app_routes.dart) and configured in [app_router.dart](lib/src/core/navigation/app_router.dart).

---

## 🚀 Getting Started

### Prerequisites
- Flutter SDK `>=3.4.0 <4.0.0`
- Dart SDK compatible with Flutter version

### Running the Project

1. **Get Dependencies**:
   ```bash
   flutter pub get
   ```

2. **Run Tests**:
   ```bash
   flutter test
   ```

3. **Run Application**:
   ```bash
   flutter run
   ```

4. **Run Code Analysis**:
   ```bash
   flutter analyze
   ```