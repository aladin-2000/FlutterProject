class OrderModel {
  final String? id;
  final String? userId;
  final List<OrderItemModel> items;
  final double totalAmount;
  final String status;
  final String paymentMethod;
  final String? stripePaymentId;
  final String deliveryAddress;
  final String? phone;
  final String? createdAt;

  OrderModel({
    this.id,
    this.userId,
    required this.items,
    required this.totalAmount,
    this.status = 'pending',
    required this.paymentMethod,
    this.stripePaymentId,
    required this.deliveryAddress,
    this.phone,
    this.createdAt,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      id: json['_id'],
      userId: json['user'] is String ? json['user'] : json['user']?['_id'],
      items:
          (json['items'] as List<dynamic>?)
              ?.map((item) => OrderItemModel.fromJson(item))
              .toList() ??
          [],
      totalAmount: (json['totalAmount'] ?? 0).toDouble(),
      status: json['status'] ?? 'pending',
      paymentMethod: json['paymentMethod'] ?? 'cash_on_delivery',
      stripePaymentId: json['stripePaymentId'],
      deliveryAddress: json['deliveryAddress'] ?? '',
      phone: json['phone'],
      createdAt: json['createdAt'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'items': items.map((item) => item.toJson()).toList(),
      'totalAmount': totalAmount,
      'deliveryAddress': deliveryAddress,
      if (phone != null) 'phone': phone,
      'paymentMethod': paymentMethod,
    };
  }

  String get statusDisplay {
    switch (status) {
      case 'pending':
        return 'Pending';
      case 'confirmed':
        return 'Confirmed';
      case 'preparing':
        return 'Preparing';
      case 'delivered':
        return 'Delivered';
      case 'cancelled':
        return 'Cancelled';
      default:
        return status;
    }
  }
}

class OrderItemModel {
  final dynamic product;
  final int quantity;
  final double price;

  OrderItemModel({this.product, required this.quantity, required this.price});

  factory OrderItemModel.fromJson(Map<String, dynamic> json) {
    return OrderItemModel(
      product: json['product'],
      quantity: json['quantity'] ?? 1,
      price: (json['price'] ?? 0).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'product': product is Map ? product['_id'] : product,
      'quantity': quantity,
      'price': price,
    };
  }

  String get productName {
    if (product is Map) {
      return product['name'] ?? '';
    }
    return '';
  }
}
