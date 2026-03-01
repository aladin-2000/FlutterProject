import 'package:flutter/material.dart';
import '../models/category.dart';
import '../models/product.dart';
import '../models/user.dart';
import '../services/admin_service.dart';

class AdminProvider extends ChangeNotifier {
  final AdminService _service = AdminService();

  // ─── State ────────────────────────────────────────────────────────────────
  List<UserModel> _users = [];
  List<ProductModel> _products = [];
  List<CategoryModel> _categories = [];

  bool _loadingUsers = false;
  bool _loadingProducts = false;
  bool _loadingCategories = false;

  String? _usersError;
  String? _productsError;
  String? _categoriesError;

  // ─── Getters ──────────────────────────────────────────────────────────────
  List<UserModel> get users => _users;
  List<ProductModel> get products => _products;
  List<CategoryModel> get categories => _categories;

  bool get loadingUsers => _loadingUsers;
  bool get loadingProducts => _loadingProducts;
  bool get loadingCategories => _loadingCategories;

  String? get usersError => _usersError;
  String? get productsError => _productsError;
  String? get categoriesError => _categoriesError;

  // ─── Users ────────────────────────────────────────────────────────────────
  Future<void> loadUsers() async {
    _loadingUsers = true;
    _usersError = null;
    notifyListeners();
    try {
      _users = await _service.getUsers();
    } catch (e) {
      _usersError = e.toString();
    }
    _loadingUsers = false;
    notifyListeners();
  }

  Future<bool> deleteUser(String id) async {
    try {
      await _service.deleteUser(id);
      _users.removeWhere((u) => u.id == id);
      notifyListeners();
      return true;
    } catch (e) {
      _usersError = e.toString();
      notifyListeners();
      return false;
    }
  }

  Future<bool> updateUserRole(String id, String role) async {
    try {
      final updated = await _service.updateUserRole(id, role);
      final idx = _users.indexWhere((u) => u.id == id);
      if (idx != -1) _users[idx] = updated;
      notifyListeners();
      return true;
    } catch (e) {
      _usersError = e.toString();
      notifyListeners();
      return false;
    }
  }

  // ─── Products ─────────────────────────────────────────────────────────────
  Future<void> loadProducts() async {
    _loadingProducts = true;
    _productsError = null;
    notifyListeners();
    try {
      _products = await _service.getProducts();
    } catch (e) {
      _productsError = e.toString();
    }
    _loadingProducts = false;
    notifyListeners();
  }

  Future<bool> createProduct(Map<String, dynamic> body) async {
    try {
      final p = await _service.createProduct(body);
      _products.insert(0, p);
      notifyListeners();
      return true;
    } catch (e) {
      _productsError = e.toString();
      notifyListeners();
      return false;
    }
  }

  Future<bool> updateProduct(String id, Map<String, dynamic> body) async {
    try {
      final p = await _service.updateProduct(id, body);
      final idx = _products.indexWhere((x) => x.id == id);
      if (idx != -1) _products[idx] = p;
      notifyListeners();
      return true;
    } catch (e) {
      _productsError = e.toString();
      notifyListeners();
      return false;
    }
  }

  Future<bool> deleteProduct(String id) async {
    try {
      await _service.deleteProduct(id);
      _products.removeWhere((p) => p.id == id);
      notifyListeners();
      return true;
    } catch (e) {
      _productsError = e.toString();
      notifyListeners();
      return false;
    }
  }

  // ─── Categories ───────────────────────────────────────────────────────────
  Future<void> loadCategories() async {
    _loadingCategories = true;
    _categoriesError = null;
    notifyListeners();
    try {
      _categories = await _service.getCategories();
    } catch (e) {
      _categoriesError = e.toString();
    }
    _loadingCategories = false;
    notifyListeners();
  }

  Future<bool> createCategory(Map<String, dynamic> body) async {
    try {
      final c = await _service.createCategory(body);
      _categories.insert(0, c);
      notifyListeners();
      return true;
    } catch (e) {
      _categoriesError = e.toString();
      notifyListeners();
      return false;
    }
  }

  Future<bool> updateCategory(String id, Map<String, dynamic> body) async {
    try {
      final c = await _service.updateCategory(id, body);
      final idx = _categories.indexWhere((x) => x.id == id);
      if (idx != -1) _categories[idx] = c;
      notifyListeners();
      return true;
    } catch (e) {
      _categoriesError = e.toString();
      notifyListeners();
      return false;
    }
  }

  Future<bool> deleteCategory(String id) async {
    try {
      await _service.deleteCategory(id);
      _categories.removeWhere((c) => c.id == id);
      notifyListeners();
      return true;
    } catch (e) {
      _categoriesError = e.toString();
      notifyListeners();
      return false;
    }
  }
}
