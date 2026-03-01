import '../config/api_config.dart';
import '../models/category.dart';
import '../models/product.dart';
import 'api_service.dart';

class ProductService {
  Future<List<CategoryModel>> getCategories() async {
    final data = await ApiService.get(ApiConfig.categories);
    return (data as List).map((e) => CategoryModel.fromJson(e)).toList();
  }

  Future<List<ProductModel>> getProducts({String? categoryId}) async {
    final url = categoryId != null
        ? ApiConfig.productsByCategory(categoryId)
        : ApiConfig.products;
    final data = await ApiService.get(url);
    return (data as List).map((e) => ProductModel.fromJson(e)).toList();
  }

  Future<ProductModel> getProductById(String id) async {
    final data = await ApiService.get(ApiConfig.productDetail(id));
    return ProductModel.fromJson(data);
  }

  Future<List<ProductModel>> searchProducts(String query) async {
    final data = await ApiService.get(ApiConfig.productSearch(query));
    return (data as List).map((e) => ProductModel.fromJson(e)).toList();
  }
}
