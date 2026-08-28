import 'package:advanced_ecommerce_app_task/src/core/helpers/db_helper.dart';
import 'package:advanced_ecommerce_app_task/src/features/cart/data/models/cart_item_model.dart';
import 'package:advanced_ecommerce_app_task/src/features/products/data/models/product_model.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  CartCubit() : super(const CartState()) {
    _loadFromDb();
  }

  static CartCubit get(context) => BlocProvider.of(context);

  Future<void> _loadFromDb() async {
    final savedItems = await DatabaseHelper.instance.getCartItems();
    emit(state.copyWith(items: savedItems));
  }

  void addToCart(ProductModel product) async {
    final List<CartItemModel> currentItems = List.from(state.items);
    final int index = currentItems.indexWhere((item) => item.product.id == product.id);

    CartItemModel updatedItem;
    if (index != -1) {
      updatedItem = currentItems[index].copyWith(
        quantity: currentItems[index].quantity + 1,
      );
      currentItems[index] = updatedItem;
    } else {
      updatedItem = CartItemModel(product: product, quantity: 1);
      currentItems.add(updatedItem);
    }

    emit(state.copyWith(items: currentItems));
    await DatabaseHelper.instance.saveCartItem(updatedItem);
  }

  void removeFromCart(int productId) async {
    final List<CartItemModel> currentItems = List.from(state.items);
    currentItems.removeWhere((item) => item.product.id == productId);
    emit(state.copyWith(items: currentItems));
    await DatabaseHelper.instance.removeCartItem(productId);
  }

  void incrementQuantity(int productId) async {
    final List<CartItemModel> currentItems = List.from(state.items);
    final int index = currentItems.indexWhere((item) => item.product.id == productId);

    if (index != -1) {
      final updatedItem = currentItems[index].copyWith(
        quantity: currentItems[index].quantity + 1,
      );
      currentItems[index] = updatedItem;
      emit(state.copyWith(items: currentItems));
      await DatabaseHelper.instance.saveCartItem(updatedItem);
    }
  }

  void decrementQuantity(int productId) async {
    final List<CartItemModel> currentItems = List.from(state.items);
    final int index = currentItems.indexWhere((item) => item.product.id == productId);

    if (index != -1) {
      final int currentQty = currentItems[index].quantity;
      if (currentQty <= 1) {
        currentItems.removeAt(index);
        emit(state.copyWith(items: currentItems));
        await DatabaseHelper.instance.removeCartItem(productId);
      } else {
        final updatedItem = currentItems[index].copyWith(
          quantity: currentQty - 1,
        );
        currentItems[index] = updatedItem;
        emit(state.copyWith(items: currentItems));
        await DatabaseHelper.instance.saveCartItem(updatedItem);
      }
    }
  }

  void clearCart() async {
    emit(const CartState(items: []));
    await DatabaseHelper.instance.clearCart();
  }
}
