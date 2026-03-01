import 'package:flutter/material.dart';
import '../models/category.dart';
import '../models/product.dart';
import '../services/product_service.dart';

class ProductProvider extends ChangeNotifier {
  final ProductService _productService = ProductService();

  List<CategoryModel> _categories = [];
  List<ProductModel> _products = [];
  List<ProductModel> _searchResults = [];
  ProductModel? _selectedProduct;
  String? _selectedCategoryId;

  bool _loadingCategories = false;
  bool _loadingProducts = false;
  bool _loadingDetail = false;
  String? _error;

  List<CategoryModel> get categories => _categories;
  List<ProductModel> get products => _products;
  List<ProductModel> get searchResults => _searchResults;
  ProductModel? get selectedProduct => _selectedProduct;
  String? get selectedCategoryId => _selectedCategoryId;
  bool get loadingCategories => _loadingCategories;
  bool get loadingProducts => _loadingProducts;
  bool get loadingDetail => _loadingDetail;
  String? get error => _error;

  Future<void> loadCategories() async {
    _loadingCategories = true;
    _error = null;
    notifyListeners();
    try {
      _categories = await _productService.getCategories();
    } catch (e) {
      _error = e.toString();
    } finally {
      _loadingCategories = false;
      notifyListeners();
    }
  }

  Future<void> loadProducts({String? categoryId}) async {
    _loadingProducts = true;
    _selectedCategoryId = categoryId;
    _error = null;
    notifyListeners();
    try {
      _products = await _productService.getProducts(categoryId: categoryId);
    } catch (e) {
      _error = e.toString();
    } finally {
      _loadingProducts = false;
      notifyListeners();
    }
  }

  Future<void> loadProductDetail(String id) async {
    _loadingDetail = true;
    _error = null;
    notifyListeners();
    try {
      _selectedProduct = await _productService.getProductById(id);
    } catch (e) {
      _error = e.toString();
    } finally {
      _loadingDetail = false;
      notifyListeners();
    }
  }

  Future<void> search(String query) async {
    if (query.trim().isEmpty) {
      _searchResults = [];
      notifyListeners();
      return;
    }
    try {
      _searchResults = await _productService.searchProducts(query);
    } catch (e) {
      _searchResults = [];
    }
    notifyListeners();
  }
}
