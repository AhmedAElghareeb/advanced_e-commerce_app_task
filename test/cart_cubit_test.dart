import 'package:advanced_ecommerce_app_task/src/core/helpers/db_helper.dart';
import 'package:advanced_ecommerce_app_task/src/features/cart/cubit/cart_cubit.dart';
import 'package:advanced_ecommerce_app_task/src/features/cart/data/models/cart_item_model.dart';
import 'package:advanced_ecommerce_app_task/src/features/products/data/models/product_model.dart';
import 'package:flutter_test/flutter_test.dart';

class FakeDatabaseHelper extends DatabaseHelper {
  FakeDatabaseHelper() : super.internal();

  final List<CartItemModel> storedCartItems = [];

  @override
  Future<void> saveCartItem(CartItemModel item) async {
    final idx = storedCartItems.indexWhere((element) => element.product.id == item.product.id);
    if (idx != -1) {
      storedCartItems[idx] = item;
    } else {
      storedCartItems.add(item);
    }
  }

  @override
  Future<void> removeCartItem(int productId) async {
    storedCartItems.removeWhere((element) => element.product.id == productId);
  }

  @override
  Future<List<CartItemModel>> getCartItems() async {
    return List.from(storedCartItems);
  }

  @override
  Future<void> clearCart() async {
    storedCartItems.clear();
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('CartCubit Tests', () {
    late CartCubit cartCubit;
    late FakeDatabaseHelper fakeDb;

    const testProduct1 = ProductModel(
      id: 1,
      title: 'Product 1',
      description: 'Desc 1',
      price: 10.0,
      thumbnail: 'thumb1.png',
      images: ['img1.png'],
      rating: 4.5,
      category: 'beauty',
    );

    const testProduct2 = ProductModel(
      id: 2,
      title: 'Product 2',
      description: 'Desc 2',
      price: 20.0,
      thumbnail: 'thumb2.png',
      images: ['img2.png'],
      rating: 4.0,
      category: 'fragrances',
    );

    setUp(() {
      fakeDb = FakeDatabaseHelper();
      DatabaseHelper.mockInstance = fakeDb;
      cartCubit = CartCubit();
    });

    tearDown(() {
      cartCubit.close();
    });

    test('Initial cart state is empty', () {
      expect(cartCubit.state.items, isEmpty);
      expect(cartCubit.state.totalItems, 0);
      expect(cartCubit.state.totalPrice, 0.0);
    });

    test('Adding new product adds quantity 1', () async {
      cartCubit.addToCart(testProduct1);

      expect(cartCubit.state.items.length, 1);
      expect(cartCubit.state.items[0].product, testProduct1);
      expect(cartCubit.state.items[0].quantity, 1);
      expect(cartCubit.state.totalItems, 1);
      expect(cartCubit.state.totalPrice, 10.0);
    });

    test('Adding same product increments quantity', () async {
      cartCubit.addToCart(testProduct1);
      cartCubit.addToCart(testProduct1);

      expect(cartCubit.state.items.length, 1);
      expect(cartCubit.state.items[0].quantity, 2);
      expect(cartCubit.state.totalItems, 2);
      expect(cartCubit.state.totalPrice, 20.0);
    });

    test('Increment works', () async {
      cartCubit.addToCart(testProduct1);
      cartCubit.incrementQuantity(testProduct1.id);

      expect(cartCubit.state.items[0].quantity, 2);
      expect(cartCubit.state.totalItems, 2);
      expect(cartCubit.state.totalPrice, 20.0);
    });

    test('Decrement works', () async {
      cartCubit.addToCart(testProduct1);
      cartCubit.addToCart(testProduct1); // Qty = 2
      cartCubit.decrementQuantity(testProduct1.id);

      expect(cartCubit.state.items[0].quantity, 1);
      expect(cartCubit.state.totalItems, 1);
      expect(cartCubit.state.totalPrice, 10.0);
    });

    test('Decrement from 1 removes product', () async {
      cartCubit.addToCart(testProduct1);
      cartCubit.decrementQuantity(testProduct1.id);

      expect(cartCubit.state.items, isEmpty);
      expect(cartCubit.state.totalItems, 0);
      expect(cartCubit.state.totalPrice, 0.0);
    });

    test('Remove works', () async {
      cartCubit.addToCart(testProduct1);
      cartCubit.addToCart(testProduct2);
      cartCubit.removeFromCart(testProduct1.id);

      expect(cartCubit.state.items.length, 1);
      expect(cartCubit.state.items[0].product, testProduct2);
      expect(cartCubit.state.totalItems, 1);
      expect(cartCubit.state.totalPrice, 20.0);
    });

    test('Clear cart works', () async {
      cartCubit.addToCart(testProduct1);
      cartCubit.addToCart(testProduct2);
      cartCubit.clearCart();

      expect(cartCubit.state.items, isEmpty);
      expect(cartCubit.state.totalItems, 0);
      expect(cartCubit.state.totalPrice, 0.0);
    });

    test('Total price and quantity calculated correctly for multiple items', () async {
      cartCubit.addToCart(testProduct1); // 10.0
      cartCubit.addToCart(testProduct2); // 20.0
      cartCubit.addToCart(testProduct2); // 20.0 * 2 = 40.0

      expect(cartCubit.state.totalItems, 3);
      expect(cartCubit.state.totalPrice, 50.0);
    });
  });
}
