import 'product.dart';

class CartItemModel {
  final ProductModel? product;
  final String? productId;
  int quantity;

  CartItemModel({this.product, this.productId, required this.quantity});

  factory CartItemModel.fromJson(Map<String, dynamic> json) {
    final prodData = json['product'];
    ProductModel? product;
    String? productId;

    if (prodData is Map<String, dynamic>) {
      product = ProductModel.fromJson(prodData);
      productId = product.id;
    } else if (prodData is String) {
      productId = prodData;
    }

    return CartItemModel(
      product: product,
      productId: productId,
      quantity: json['quantity'] ?? 1,
    );
  }

  double get totalPrice {
    if (product != null) {
      return product!.price * quantity;
    }
    return 0;
  }
}

class CartModel {
  final String? id;
  final String? userId;
  final List<CartItemModel> items;

  CartModel({this.id, this.userId, required this.items});

  factory CartModel.fromJson(Map<String, dynamic> json) {
    return CartModel(
      id: json['_id'],
      userId: json['user'],
      items:
          (json['items'] as List<dynamic>?)
              ?.map((item) => CartItemModel.fromJson(item))
              .toList() ??
          [],
    );
  }

  double get totalAmount {
    return items.fold(0.0, (sum, item) => sum + item.totalPrice);
  }

  int get totalItems {
    return items.fold(0, (sum, item) => sum + item.quantity);
  }
}
