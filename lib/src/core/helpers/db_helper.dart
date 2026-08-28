import 'dart:convert';
import 'package:advanced_ecommerce_app_task/src/features/cart/data/models/cart_item_model.dart';
import 'package:advanced_ecommerce_app_task/src/features/products/data/models/product_category_model.dart';
import 'package:advanced_ecommerce_app_task/src/features/products/data/models/product_model.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseHelper {
  DatabaseHelper.internal();
  static DatabaseHelper _instance = DatabaseHelper.internal();
  static DatabaseHelper get instance => _instance;
  static set mockInstance(DatabaseHelper mock) => _instance = mock;

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final String path = join(await getDatabasesPath(), 'ecommerce.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    // 1. Products cache table
    await db.execute('''
      CREATE TABLE products_cache (
        id INTEGER,
        category_slug TEXT,
        product_json TEXT,
        PRIMARY KEY (id, category_slug)
      )
    ''');

    // 2. Categories cache table
    await db.execute('''
      CREATE TABLE categories_cache (
        slug TEXT PRIMARY KEY,
        name TEXT,
        url TEXT
      )
    ''');

    // 3. Cart items table
    await db.execute('''
      CREATE TABLE cart_items (
        product_id INTEGER PRIMARY KEY,
        quantity INTEGER,
        product_json TEXT
      )
    ''');
  }

  // --- PRODUCTS CACHE ACTIONS ---
  Future<void> cacheProducts(String categorySlug, List<ProductModel> products) async {
    final db = await database;
    await db.transaction((txn) async {
      // Clear old cache for this category
      await txn.delete(
        'products_cache',
        where: 'category_slug = ?',
        whereArgs: [categorySlug],
      );

      // Insert new products
      for (final product in products) {
        await txn.insert(
          'products_cache',
          {
            'id': product.id,
            'category_slug': categorySlug,
            'product_json': jsonEncode(product.toJson()),
          },
          conflictAlgorithm: ConflictAlgorithm.replace,
        );
      }
    });
  }

  Future<List<ProductModel>> getCachedProducts(String categorySlug) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'products_cache',
      where: 'category_slug = ?',
      whereArgs: [categorySlug],
    );

    return maps.map((map) {
      final jsonMap = jsonDecode(map['product_json'] as String) as Map<String, dynamic>;
      return ProductModel.fromJson(jsonMap);
    }).toList();
  }

  // --- CATEGORIES CACHE ACTIONS ---
  Future<void> cacheCategories(List<ProductCategoryModel> categories) async {
    final db = await database;
    await db.transaction((txn) async {
      await txn.delete('categories_cache');
      for (final category in categories) {
        await txn.insert(
          'categories_cache',
          category.toJson(),
          conflictAlgorithm: ConflictAlgorithm.replace,
        );
      }
    });
  }

  Future<List<ProductCategoryModel>> getCachedCategories() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query('categories_cache');
    return maps.map((map) => ProductCategoryModel.fromJson(map)).toList();
  }

  // --- CART ITEMS ACTIONS ---
  Future<void> saveCartItem(CartItemModel item) async {
    final db = await database;
    await db.insert(
      'cart_items',
      {
        'product_id': item.product.id,
        'quantity': item.quantity,
        'product_json': jsonEncode(item.product.toJson()),
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> removeCartItem(int productId) async {
    final db = await database;
    await db.delete(
      'cart_items',
      where: 'product_id = ?',
      whereArgs: [productId],
    );
  }

  Future<List<CartItemModel>> getCartItems() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query('cart_items');
    return maps.map((map) {
      final jsonMap = jsonDecode(map['product_json'] as String) as Map<String, dynamic>;
      final product = ProductModel.fromJson(jsonMap);
      final quantity = map['quantity'] as int;
      return CartItemModel(product: product, quantity: quantity);
    }).toList();
  }

  Future<void> clearCart() async {
    final db = await database;
    await db.delete('cart_items');
  }
}
