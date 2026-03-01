import '../config/api_config.dart';
import '../models/cart_item.dart';
import '../models/order.dart';
import 'api_service.dart';

class OrderService {
  /// Place a new order. Requires the full cart items list and total to satisfy
  /// the backend CreateOrderDto: { items, totalAmount, deliveryAddress, phone, paymentMethod }
  Future<OrderModel> placeOrder({
    required String deliveryAddress,
    required String paymentMethod,
    required List<CartItemModel> cartItems,
    required double totalAmount,
    String? phone,
  }) async {
    final data = await ApiService.post(ApiConfig.orders, {
      'deliveryAddress': deliveryAddress,
      'paymentMethod': paymentMethod,
      'totalAmount': totalAmount,
      if (phone != null && phone.isNotEmpty) 'phone': phone,
      'items': cartItems.map((item) {
        final productId = item.productId ?? item.product?.id ?? '';
        final price = item.product?.price ?? 0.0;
        return {
          'product': productId,
          'quantity': item.quantity,
          'price': price,
        };
      }).toList(),
    });
    return OrderModel.fromJson(data);
  }

  Future<List<OrderModel>> getOrders() async {
    final data = await ApiService.get(ApiConfig.orders);
    return (data as List).map((e) => OrderModel.fromJson(e)).toList();
  }

  Future<OrderModel> getOrderById(String id) async {
    final data = await ApiService.get(ApiConfig.orderDetail(id));
    return OrderModel.fromJson(data);
  }
}
