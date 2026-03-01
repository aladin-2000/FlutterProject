class UserModel {
  final String? id;
  final String name;
  final String email;
  final String? phone;
  final String? address;
  final String role;
  final String? createdAt;

  UserModel({
    this.id,
    required this.name,
    required this.email,
    this.phone,
    this.address,
    this.role = 'customer',
    this.createdAt,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['_id'],
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'],
      address: json['address'],
      role: json['role'] ?? 'customer',
      createdAt: json['createdAt'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      if (phone != null) 'phone': phone,
      if (address != null) 'address': address,
      'role': role,
    };
  }

  bool get isAdmin => role == 'admin';
}
