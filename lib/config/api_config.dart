import 'package:flutter/foundation.dart' show kIsWeb;

class ApiConfig {
  // Automatically picks the right host:
  //   Web (Chrome)         → localhost
  //   Android emulator     → 10.0.2.2
  //   Physical device      → change to your PC's LAN IP, e.g. 192.168.1.x
  static String get _host {
    if (kIsWeb) return 'localhost';
    return '10.0.2.2'; // Android emulator default
  }

  static String get baseUrl => 'http://$_host:3000/api';

  // Auth endpoints
  static String get login => '$baseUrl/auth/login';
  static String get register => '$baseUrl/auth/register';

  // Categories
  static String get categories => '$baseUrl/categories';

  // Products
  static String get products => '$baseUrl/products';
  static String productSearch(String query) =>
      '$baseUrl/products/search?q=$query';
  static String productsByCategory(String categoryId) =>
      '$baseUrl/products?category=$categoryId';
  static String productDetail(String id) => '$baseUrl/products/$id';

  // Cart
  static String get cart => '$baseUrl/cart';
  static String cartItem(String productId) => '$baseUrl/cart/$productId';

  // Orders
  static String get orders => '$baseUrl/orders';
  static String orderDetail(String id) => '$baseUrl/orders/$id';
  static String get stripePaymentIntent =>
      '$baseUrl/orders/stripe/payment-intent';

  // Admin – Users
  static String get adminUsers => '$baseUrl/users';
  static String adminUserById(String id) => '$baseUrl/users/$id';
  static String adminUserRole(String id) => '$baseUrl/users/$id/role';

  // Admin – Products (reuse product endpoints with auth)
  static String get adminProducts => '$baseUrl/products';
  static String adminProductById(String id) => '$baseUrl/products/$id';

  // Admin – Categories
  static String get adminCategories => '$baseUrl/categories';
  static String adminCategoryById(String id) => '$baseUrl/categories/$id';
}
