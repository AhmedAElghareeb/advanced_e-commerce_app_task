import 'package:advanced_ecommerce_app_task/src/features/products/data/models/product_model.dart';
import 'package:equatable/equatable.dart';

class CartItemModel extends Equatable {
  final ProductModel product;
  final int quantity;

  const CartItemModel({
    required this.product,
    required this.quantity,
  });

  CartItemModel copyWith({
    ProductModel? product,
    int? quantity,
  }) {
    return CartItemModel(
      product: product ?? this.product,
      quantity: quantity ?? this.quantity,
    );
  }

  double get subtotal => product.price * quantity;

  @override
  List<Object?> get props => [product, quantity];
}
