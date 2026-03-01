import '../config/api_config.dart';
import '../models/cart_item.dart';
import 'api_service.dart';

class CartService {
  Future<CartModel> getCart() async {
    final data = await ApiService.get(ApiConfig.cart);
    return CartModel.fromJson(data);
  }

  Future<CartModel> addToCart(String productId, int quantity) async {
    final data = await ApiService.post(ApiConfig.cart, {
      'productId': productId,
      'quantity': quantity,
    });
    return CartModel.fromJson(data);
  }

  Future<CartModel> updateCartItem(String productId, int quantity) async {
    final data = await ApiService.patch(ApiConfig.cartItem(productId), {
      'quantity': quantity,
    });
    return CartModel.fromJson(data);
  }

  Future<CartModel> removeFromCart(String productId) async {
    final data = await ApiService.delete(ApiConfig.cartItem(productId));
    return CartModel.fromJson(data);
  }

  Future<void> clearCart() async {
    await ApiService.delete(ApiConfig.cart);
  }
}
