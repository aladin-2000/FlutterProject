import '../config/api_config.dart';
import '../models/category.dart';
import '../models/product.dart';
import '../models/user.dart';
import 'api_service.dart';

class AdminService {
  // ─── Users ───────────────────────────────────────────────────────────────

  Future<List<UserModel>> getUsers() async {
    final data = await ApiService.get(ApiConfig.adminUsers);
    return (data as List).map((e) => UserModel.fromJson(e)).toList();
  }

  Future<void> deleteUser(String id) async {
    await ApiService.delete(ApiConfig.adminUserById(id));
  }

  Future<UserModel> updateUserRole(String id, String role) async {
    final data = await ApiService.patch(ApiConfig.adminUserRole(id), {
      'role': role,
    });
    return UserModel.fromJson(data);
  }

  // ─── Products ─────────────────────────────────────────────────────────────

  Future<List<ProductModel>> getProducts() async {
    final data = await ApiService.get(ApiConfig.adminProducts);
    return (data as List).map((e) => ProductModel.fromJson(e)).toList();
  }

  Future<ProductModel> createProduct(Map<String, dynamic> body) async {
    final data = await ApiService.post(ApiConfig.adminProducts, body);
    return ProductModel.fromJson(data);
  }

  Future<ProductModel> updateProduct(
    String id,
    Map<String, dynamic> body,
  ) async {
    final data = await ApiService.put(ApiConfig.adminProductById(id), body);
    return ProductModel.fromJson(data);
  }

  Future<void> deleteProduct(String id) async {
    await ApiService.delete(ApiConfig.adminProductById(id));
  }

  // ─── Categories ───────────────────────────────────────────────────────────

  Future<List<CategoryModel>> getCategories() async {
    final data = await ApiService.get(ApiConfig.adminCategories);
    return (data as List).map((e) => CategoryModel.fromJson(e)).toList();
  }

  Future<CategoryModel> createCategory(Map<String, dynamic> body) async {
    final data = await ApiService.post(ApiConfig.adminCategories, body);
    return CategoryModel.fromJson(data);
  }

  Future<CategoryModel> updateCategory(
    String id,
    Map<String, dynamic> body,
  ) async {
    final data = await ApiService.put(ApiConfig.adminCategoryById(id), body);
    return CategoryModel.fromJson(data);
  }

  Future<void> deleteCategory(String id) async {
    await ApiService.delete(ApiConfig.adminCategoryById(id));
  }
}
