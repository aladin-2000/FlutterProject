import 'package:flutter/material.dart';
import '../models/cart_item.dart';
import '../models/order.dart';
import '../services/order_service.dart';

class OrderProvider extends ChangeNotifier {
  final OrderService _orderService = OrderService();

  List<OrderModel> _orders = [];
  OrderModel? _selectedOrder;
  bool _loading = false;
  bool _placing = false;
  String? _error;

  List<OrderModel> get orders => _orders;
  OrderModel? get selectedOrder => _selectedOrder;
  bool get loading => _loading;
  bool get placing => _placing;
  String? get error => _error;

  Future<void> loadOrders() async {
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      _orders = await _orderService.getOrders();
    } catch (e) {
      _error = e.toString();
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<void> loadOrderDetail(String id) async {
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      _selectedOrder = await _orderService.getOrderById(id);
    } catch (e) {
      _error = e.toString();
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<OrderModel?> placeOrder({
    required String deliveryAddress,
    required String paymentMethod,
    required List<CartItemModel> cartItems,
    required double totalAmount,
    String? phone,
  }) async {
    _placing = true;
    _error = null;
    notifyListeners();
    try {
      final order = await _orderService.placeOrder(
        deliveryAddress: deliveryAddress,
        paymentMethod: paymentMethod,
        cartItems: cartItems,
        totalAmount: totalAmount,
        phone: phone,
      );
      // Prepend to order list so it immediately shows in history
      _orders.insert(0, order);
      _placing = false;
      notifyListeners();
      return order;
    } catch (e) {
      _error = e.toString();
      _placing = false;
      notifyListeners();
      return null;
    }
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}
