part of 'cart_cubit.dart';

class CartState extends Equatable {
  final List<CartItemModel> items;

  const CartState({this.items = const []});

  int get totalItems => items.fold<int>(0, (sum, item) => sum + item.quantity);

  double get totalPrice => items.fold<double>(0, (sum, item) => sum + item.product.price * item.quantity);

  bool get isEmpty => items.isEmpty;

  CartState copyWith({
    List<CartItemModel>? items,
  }) {
    return CartState(
      items: items ?? this.items,
    );
  }

  @override
  List<Object?> get props => [items];
}
