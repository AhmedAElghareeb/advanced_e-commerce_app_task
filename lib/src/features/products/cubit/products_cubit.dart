import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:advanced_ecommerce_app_task/src/core/helpers/db_helper.dart';
import 'package:advanced_ecommerce_app_task/src/core/utils/di.dart';
import 'package:advanced_ecommerce_app_task/src/features/products/data/models/product_category_model.dart';
import 'package:advanced_ecommerce_app_task/src/features/products/data/models/product_model.dart';
import 'package:advanced_ecommerce_app_task/src/features/products/data/service/products_service.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

part 'products_state.dart';

class ProductsCubit extends Cubit<ProductsState> {
  StreamSubscription<List<ConnectivityResult>>? _connectivitySubscription;
  bool _isOffline = false;

  ProductsCubit() : super(const ProductsState()) {
    _setupConnectivityListener();
  }

  static ProductsCubit get(context) => BlocProvider.of(context);

  final ProductsService _productsService = di<ProductsServiceImpl>();
  final refreshController = RefreshController();
  final refreshKey = GlobalKey();

  static const int _limit = 10;

  void _setupConnectivityListener() {
    _connectivitySubscription = Connectivity().onConnectivityChanged.listen((results) {
      final hasConnection = results.isNotEmpty && results.any((result) => result != ConnectivityResult.none);
      
      if (hasConnection && _isOffline) {
        _isOffline = false;
        initData();
      } else if (!hasConnection) {
        _isOffline = true;
        emit(state.copyWith(isOffline: true));
      }
    });
  }

  Future<void> initData() async {
    // Check initial connectivity state
    final results = await Connectivity().checkConnectivity();
    final hasConnection = results.isNotEmpty && results.any((result) => result != ConnectivityResult.none);
    _isOffline = !hasConnection;

    await Future.wait([getCategories(), getProducts(reset: true)]);
  }

  Future<void> getCategories() async {
    if (isClosed) return;
    emit(state.copyWith(categoriesStatus: CategoriesStatus.loading));

    final result = await _productsService.getCategories();

    if (isClosed) return;
    await result.fold(
      (error) async {
        final cached = await DatabaseHelper.instance.getCachedCategories();
        if (isClosed) return;
        if (cached.isNotEmpty) {
          emit(state.copyWith(
            categoriesStatus: CategoriesStatus.loaded,
            categories: cached,
            isOffline: true,
          ));
        } else {
          emit(state.copyWith(
            categoriesStatus: CategoriesStatus.error,
            message: error.message ?? '',
            isOffline: true,
          ));
        }
      },
      (categories) async {
        await DatabaseHelper.instance.cacheCategories(categories);
        if (isClosed) return;
        emit(state.copyWith(
          categoriesStatus: CategoriesStatus.loaded,
          categories: categories,
          isOffline: _isOffline,
        ));
      },
    );
  }

  Future<void> getProducts({bool reset = false}) async {
    if (isClosed) return;
    if (reset) {
      emit(
        state.copyWith(
          productsStatus: ProductsStatus.loading,
          products: const [],
          hasMore: true,
          total: 0,
          paginationError: () => null,
        ),
      );
    }

    final int skip = reset ? 0 : state.products.length;

    final result = state.selectedCategory == null
        ? await _productsService.getProducts(limit: _limit, skip: skip)
        : await _productsService.getProductsByCategory(
            category: state.selectedCategory!.slug,
            limit: _limit,
            skip: skip,
          );

    if (isClosed) return;
    await result.fold(
      (error) async {
        if (reset) {
          final categorySlug = state.selectedCategory?.slug ?? 'all';
          final cached = await DatabaseHelper.instance.getCachedProducts(categorySlug);
          if (isClosed) return;
          if (cached.isNotEmpty) {
            emit(state.copyWith(
              productsStatus: ProductsStatus.loaded,
              products: cached,
              total: cached.length,
              hasMore: false,
              isOffline: true,
            ));
            refreshController.refreshCompleted();
            refreshController.loadNoData();
          } else {
            emit(
              state.copyWith(
                productsStatus: ProductsStatus.error,
                message: error.message ?? '',
                isOffline: true,
              ),
            );
            refreshController.refreshFailed();
          }
        } else {
          emit(
            state.copyWith(
              isLoadingMore: false,
              paginationError: () => error.message,
            ),
          );
          refreshController.loadFailed();
        }
      },
      (response) async {
        if (reset) {
          final categorySlug = state.selectedCategory?.slug ?? 'all';
          await DatabaseHelper.instance.cacheProducts(categorySlug, response.products);
        }

        if (isClosed) return;
        final List<ProductModel> updatedProducts = reset
            ? response.products
            : [...state.products, ...response.products];

        final bool hasMore = updatedProducts.length < response.total;

        emit(
          state.copyWith(
            productsStatus: ProductsStatus.loaded,
            products: updatedProducts,
            total: response.total,
            hasMore: hasMore,
            isLoadingMore: false,
            paginationError: () => null,
            isOffline: _isOffline,
          ),
        );

        if (reset) {
          refreshController.refreshCompleted();
          if (hasMore) {
            refreshController.resetNoData();
          } else {
            refreshController.loadNoData();
          }
        } else {
          if (hasMore) {
            refreshController.loadComplete();
          } else {
            refreshController.loadNoData();
          }
        }
      },
    );
  }

  Future<void> selectCategory(ProductCategoryModel? category) async {
    if (isClosed) return;
    if (state.selectedCategory == category &&
        state.productsStatus == ProductsStatus.loaded) {
      return;
    }

    emit(state.copyWith(selectedCategory: () => category));

    await getProducts(reset: true);
  }

  Future<void> loadMore() async {
    if (isClosed) return;
    if (state.isLoadingMore ||
        !state.hasMore ||
        state.productsStatus != ProductsStatus.loaded) {
      refreshController.loadComplete();
      return;
    }

    emit(state.copyWith(isLoadingMore: true, paginationError: () => null));
    await getProducts(reset: false);
  }

  Future<void> onRefresh() async {
    await getProducts(reset: true);
  }

  @override
  Future<void> close() {
    _connectivitySubscription?.cancel();
    refreshController.dispose();
    return super.close();
  }
}
