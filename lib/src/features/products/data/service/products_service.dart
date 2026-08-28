import 'package:advanced_ecommerce_app_task/src/core/network/api_endpoints.dart';
import 'package:advanced_ecommerce_app_task/src/core/network/api_helper.dart';
import 'package:advanced_ecommerce_app_task/src/core/network/dio_manager.dart';
import 'package:advanced_ecommerce_app_task/src/core/network/models/error_model.dart';
import 'package:advanced_ecommerce_app_task/src/features/products/data/models/product_category_model.dart';
import 'package:advanced_ecommerce_app_task/src/features/products/data/models/products_response_model.dart';
import 'package:dartz/dartz.dart';

abstract class ProductsService {
  Future<Either<ErrorModel, ProductsResponseModel>> getProducts({
    required int limit,
    required int skip,
  });

  Future<Either<ErrorModel, List<ProductCategoryModel>>> getCategories();

  Future<Either<ErrorModel, ProductsResponseModel>> getProductsByCategory({
    required String category,
    required int limit,
    required int skip,
  });
}

class ProductsServiceImpl with ApiHelper implements ProductsService {
  @override
  Future<Either<ErrorModel, ProductsResponseModel>> getProducts({
    required int limit,
    required int skip,
  }) {
    return handleApiRequest(() async {
      final response = await DioManager.get(
        url: '${ApiEndpoints.products}?limit=$limit&skip=$skip',
      );
      return ProductsResponseModel.fromJson(response.data as Map<String, dynamic>);
    });
  }

  @override
  Future<Either<ErrorModel, List<ProductCategoryModel>>> getCategories() {
    return handleApiRequest(() async {
      final response = await DioManager.get(url: ApiEndpoints.categories);
      final rawList = response.data as List;
      return rawList
          .map((e) => ProductCategoryModel.fromJson(e as Map<String, dynamic>))
          .toList();
    });
  }

  @override
  Future<Either<ErrorModel, ProductsResponseModel>> getProductsByCategory({
    required String category,
    required int limit,
    required int skip,
  }) {
    return handleApiRequest(() async {
      final response = await DioManager.get(
        url: '${ApiEndpoints.categoryProducts}/$category?limit=$limit&skip=$skip',
      );
      return ProductsResponseModel.fromJson(response.data as Map<String, dynamic>);
    });
  }
}
