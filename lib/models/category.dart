class CategoryModel {
  final String? id;
  final String name;
  final String? description;
  final String? image;

  CategoryModel({this.id, required this.name, this.description, this.image});

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['_id'],
      name: json['name'] ?? '',
      description: json['description'],
      image: json['image'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      if (description != null) 'description': description,
      if (image != null) 'image': image,
    };
  }
}
