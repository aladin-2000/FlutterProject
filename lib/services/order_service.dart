import '../config/api_config.dart';
import '../models/order.dart';
import 'api_service.dart';

class OrderService {
  Future<OrderModel> placeOrder({
    required String deliveryAddress,
    required String paymentMethod,
    String? phone,
  }) async {
    final data = await ApiService.post(ApiConfig.orders, {
      'deliveryAddress': deliveryAddress,
      'paymentMethod': paymentMethod,
      if (phone != null && phone.isNotEmpty) 'phone': phone,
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
