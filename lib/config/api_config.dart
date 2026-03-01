class ApiConfig {
  // Change this to your computer's local IP if testing on a physical device
  // For Android emulator, use 10.0.2.2
  // For iOS simulator, use localhost
  static const String baseUrl = 'http://10.0.2.2:3000/api';

  // Auth endpoints
  static const String login = '$baseUrl/auth/login';
  static const String register = '$baseUrl/auth/register';

  // Categories
  static const String categories = '$baseUrl/categories';

  // Products
  static const String products = '$baseUrl/products';
  static String productSearch(String query) =>
      '$baseUrl/products/search?q=$query';
  static String productsByCategory(String categoryId) =>
      '$baseUrl/products?category=$categoryId';
  static String productDetail(String id) => '$baseUrl/products/$id';

  // Cart
  static const String cart = '$baseUrl/cart';
  static String cartItem(String productId) => '$baseUrl/cart/$productId';

  // Orders
  static const String orders = '$baseUrl/orders';
  static String orderDetail(String id) => '$baseUrl/orders/$id';
  static const String stripePaymentIntent =
      '$baseUrl/orders/stripe/payment-intent';
}
