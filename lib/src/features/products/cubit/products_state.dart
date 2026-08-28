part of 'products_cubit.dart';

enum ProductsStatus { initial, loading, loaded, error }
enum CategoriesStatus { initial, loading, loaded, error }

class ProductsState extends Equatable {
  final ProductsStatus productsStatus;
  final CategoriesStatus categoriesStatus;
  final List<ProductModel> products;
  final List<ProductCategoryModel> categories;
  final ProductCategoryModel? selectedCategory;
  final bool isLoadingMore;
  final bool hasMore;
  final int total;
  final String message;
  final String? paginationError;
  final bool isOffline;

  const ProductsState({
    this.productsStatus = ProductsStatus.initial,
    this.categoriesStatus = CategoriesStatus.initial,
    this.products = const [],
    this.categories = const [],
    this.selectedCategory,
    this.isLoadingMore = false,
    this.hasMore = true,
    this.total = 0,
    this.message = '',
    this.paginationError,
    this.isOffline = false,
  });

  ProductsState copyWith({
    ProductsStatus? productsStatus,
    CategoriesStatus? categoriesStatus,
    List<ProductModel>? products,
    List<ProductCategoryModel>? categories,
    ProductCategoryModel? Function()? selectedCategory,
    bool? isLoadingMore,
    bool? hasMore,
    int? total,
    String? message,
    String? Function()? paginationError,
    bool? isOffline,
  }) {
    return ProductsState(
      productsStatus: productsStatus ?? this.productsStatus,
      categoriesStatus: categoriesStatus ?? this.categoriesStatus,
      products: products ?? this.products,
      categories: categories ?? this.categories,
      selectedCategory: selectedCategory != null ? selectedCategory() : this.selectedCategory,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      hasMore: hasMore ?? this.hasMore,
      total: total ?? this.total,
      message: message ?? this.message,
      paginationError: paginationError != null ? paginationError() : this.paginationError,
      isOffline: isOffline ?? this.isOffline,
    );
  }

  @override
  List<Object?> get props => [
        productsStatus,
        categoriesStatus,
        products,
        categories,
        selectedCategory,
        isLoadingMore,
        hasMore,
        total,
        message,
        paginationError,
        isOffline,
      ];
}
