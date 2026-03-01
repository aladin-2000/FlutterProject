import 'package:flutter/material.dart';
import '../models/cart_item.dart';
import '../services/cart_service.dart';

class CartProvider extends ChangeNotifier {
  final CartService _cartService = CartService();

  CartModel? _cart;
  bool _loading = false;
  String? _error;

  CartModel? get cart => _cart;
  List<CartItemModel> get items => _cart?.items ?? [];
  int get totalItems => _cart?.totalItems ?? 0;
  double get totalAmount => _cart?.totalAmount ?? 0.0;
  bool get loading => _loading;
  String? get error => _error;
  bool get isEmpty => items.isEmpty;

  Future<void> loadCart() async {
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      _cart = await _cartService.getCart();
    } catch (e) {
      _error = e.toString();
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<void> addItem(String productId, int quantity) async {
    _error = null;
    try {
      _cart = await _cartService.addToCart(productId, quantity);
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  Future<void> updateItem(String productId, int quantity) async {
    _error = null;
    try {
      _cart = await _cartService.updateCartItem(productId, quantity);
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  Future<void> removeItem(String productId) async {
    _error = null;
    try {
      _cart = await _cartService.removeFromCart(productId);
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  Future<void> clearCart() async {
    _error = null;
    try {
      await _cartService.clearCart();
      _cart = null;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}
