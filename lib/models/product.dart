import 'category.dart';

class ProductModel {
  final String? id;
  final String name;
  final String? description;
  final double price;
  final String? image;
  final dynamic category; // Can be String (ID) or CategoryModel (populated)
  final bool isAvailable;
  final String? createdAt;

  ProductModel({
    this.id,
    required this.name,
    this.description,
    required this.price,
    this.image,
    this.category,
    this.isAvailable = true,
    this.createdAt,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    dynamic cat = json['category'];
    if (cat is Map<String, dynamic>) {
      cat = CategoryModel.fromJson(cat);
    }

    return ProductModel(
      id: json['_id'],
      name: json['name'] ?? '',
      description: json['description'],
      price: (json['price'] ?? 0).toDouble(),
      image: json['image'],
      category: cat,
      isAvailable: json['isAvailable'] ?? true,
      createdAt: json['createdAt'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      if (description != null) 'description': description,
      'price': price,
      if (image != null) 'image': image,
      'category': category is CategoryModel
          ? (category as CategoryModel).id
          : category,
      'isAvailable': isAvailable,
    };
  }

  String get categoryName {
    if (category is CategoryModel) {
      return (category as CategoryModel).name;
    }
    return '';
  }
}
