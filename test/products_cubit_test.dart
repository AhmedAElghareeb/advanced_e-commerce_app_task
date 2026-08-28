import 'package:advanced_ecommerce_app_task/src/core/helpers/db_helper.dart';
import 'package:advanced_ecommerce_app_task/src/core/network/models/error_model.dart';
import 'package:advanced_ecommerce_app_task/src/features/products/cubit/products_cubit.dart';
import 'package:advanced_ecommerce_app_task/src/features/products/data/models/product_category_model.dart';
import 'package:advanced_ecommerce_app_task/src/features/products/data/models/product_model.dart';
import 'package:advanced_ecommerce_app_task/src/features/products/data/models/products_response_model.dart';
import 'package:advanced_ecommerce_app_task/src/features/products/data/service/products_service.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';

class MockProductsService implements ProductsServiceImpl {
  bool shouldReturnError = false;
  int productsCallCount = 0;
  int categoriesCallCount = 0;

  final List<ProductModel> mockProductsList = List.generate(
    25,
    (index) => ProductModel(
      id: index + 1,
      title: 'Product ${index + 1}',
      description: 'Desc ${index + 1}',
      price: 10.0 + index,
      thumbnail: 'thumb.png',
      images: const ['img.png'],
      rating: 4.0,
      category: 'beauty',
    ),
  );

  @override
  Future<Either<ErrorModel, List<ProductCategoryModel>>> getCategories() async {
    categoriesCallCount++;
    if (shouldReturnError) {
      return const Left(ErrorModel(message: 'Error fetching categories'));
    }
    return const Right([
      ProductCategoryModel(slug: 'beauty', name: 'Beauty', url: ''),
      ProductCategoryModel(slug: 'fragrances', name: 'Fragrances', url: ''),
    ]);
  }

  @override
  Future<Either<ErrorModel, ProductsResponseModel>> getProducts({
    required int limit,
    required int skip,
  }) async {
    productsCallCount++;
    if (shouldReturnError) {
      return const Left(ErrorModel(message: 'Error fetching products'));
    }
    
    final end = (skip + limit) > mockProductsList.length ? mockProductsList.length : (skip + limit);
    final products = skip >= mockProductsList.length ? <ProductModel>[] : mockProductsList.sublist(skip, end);
    
    return Right(ProductsResponseModel(
      products: products,
      total: mockProductsList.length,
      skip: skip,
      limit: limit,
    ));
  }

  @override
  Future<Either<ErrorModel, ProductsResponseModel>> getProductsByCategory({
    required String category,
    required int limit,
    required int skip,
  }) async {
    productsCallCount++;
    if (shouldReturnError) {
      return const Left(ErrorModel(message: 'Error fetching products by category'));
    }
    
    final filtered = mockProductsList.where((p) => p.category == category).toList();
    final end = (skip + limit) > filtered.length ? filtered.length : (skip + limit);
    final products = skip >= filtered.length ? <ProductModel>[] : filtered.sublist(skip, end);

    return Right(ProductsResponseModel(
      products: products,
      total: filtered.length,
      skip: skip,
      limit: limit,
    ));
  }
  
  @override
  Future<Either<ErrorModel, X>> handleApiRequest<X>(Future<X> Function() apiCall) async {
    try {
      return Right(await apiCall());
    } catch (e) {
      return Left(ErrorModel(message: e.toString()));
    }
  }
  
  @override
  String handleQueryParams({required Map<String, String?> queryParams}) => '';
  
  @override
  handleResponseError(dynamic response, int resultStatusCode, dynamic value) => value;
}

class FakeProductsDatabaseHelper extends DatabaseHelper {
  FakeProductsDatabaseHelper() : super.internal();

  final List<ProductModel> storedProducts = [];
  final List<ProductCategoryModel> storedCategories = [];

  @override
  Future<void> cacheProducts(String categorySlug, List<ProductModel> products) async {
    storedProducts.clear();
    storedProducts.addAll(products);
  }

  @override
  Future<List<ProductModel>> getCachedProducts(String categorySlug) async {
    return List.from(storedProducts);
  }

  @override
  Future<void> cacheCategories(List<ProductCategoryModel> categories) async {
    storedCategories.clear();
    storedCategories.addAll(categories);
  }

  @override
  Future<List<ProductCategoryModel>> getCachedCategories() async {
    return List.from(storedCategories);
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('ProductsCubit Tests', () {
    late ProductsCubit productsCubit;
    late MockProductsService mockService;

    setUp(() {
      // Mock connectivity channel
      const MethodChannel channel = MethodChannel('dev.fluttercommunity.plus/connectivity');
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(
        channel,
        (MethodCall methodCall) async {
          if (methodCall.method == 'check') {
            return ['wifi']; // return list containing wifi (connected)
          }
          return null;
        },
      );

      mockService = MockProductsService();
      GetIt.instance.allowReassignment = true;
      GetIt.instance.registerLazySingleton<ProductsServiceImpl>(() => mockService);
      
      DatabaseHelper.mockInstance = FakeProductsDatabaseHelper();
      productsCubit = ProductsCubit();
    });

    tearDown(() {
      productsCubit.close();
    });

    test('Initial products state is default values', () {
      expect(productsCubit.state.productsStatus, ProductsStatus.initial);
      expect(productsCubit.state.categoriesStatus, CategoriesStatus.initial);
      expect(productsCubit.state.products, isEmpty);
      expect(productsCubit.state.categories, isEmpty);
      expect(productsCubit.state.selectedCategory, isNull);
    });

    test('initData() loads categories and initial 10 products successfully', () async {
      await productsCubit.initData();

      expect(productsCubit.state.categoriesStatus, CategoriesStatus.loaded);
      expect(productsCubit.state.productsStatus, ProductsStatus.loaded);
      expect(productsCubit.state.categories.length, 2);
      expect(productsCubit.state.products.length, 10);
      expect(productsCubit.state.hasMore, true);
      expect(productsCubit.state.total, 25);
    });

    test('loadMore() pagination loads next 10 products', () async {
      await productsCubit.initData();
      expect(productsCubit.state.products.length, 10);

      await productsCubit.loadMore();

      expect(productsCubit.state.products.length, 20);
      expect(productsCubit.state.hasMore, true);
      expect(productsCubit.state.isLoadingMore, false);
    });

    test('loadMore() stops pagination when total is reached', () async {
      await productsCubit.initData();
      await productsCubit.loadMore();
      await productsCubit.loadMore();

      expect(productsCubit.state.products.length, 25);
      expect(productsCubit.state.hasMore, false);

      await productsCubit.loadMore();
      expect(mockService.productsCallCount, 3);
    });

    test('prevent duplicate load-more calls', () async {
      await productsCubit.initData();
      
      final p1 = productsCubit.loadMore();
      final p2 = productsCubit.loadMore();
      await Future.wait([p1, p2]);

      expect(mockService.productsCallCount, 2);
    });

    test('category selection resets products and fetches new category', () async {
      await productsCubit.initData();
      expect(productsCubit.state.products.length, 10);

      const newCategory = ProductCategoryModel(slug: 'beauty', name: 'Beauty', url: '');
      await productsCubit.selectCategory(newCategory);

      expect(productsCubit.state.selectedCategory, newCategory);
      expect(productsCubit.state.products.length, 10);
    });
  });
}
