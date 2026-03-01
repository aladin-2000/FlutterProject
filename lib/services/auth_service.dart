import '../config/api_config.dart';
import '../models/user.dart';
import 'api_service.dart';

class AuthService {
  /// Register a new user. Returns the created [UserModel].
  Future<UserModel> register({
    required String name,
    required String email,
    required String password,
    String? phone,
  }) async {
    final data = await ApiService.post(ApiConfig.register, {
      'name': name,
      'email': email,
      'password': password,
      if (phone != null && phone.isNotEmpty) 'phone': phone,
    }, auth: false);
    await ApiService.saveToken(data['access_token']);
    return UserModel.fromJson(data['user']);
  }

  /// Login with email/password. Saves JWT and returns [UserModel].
  Future<UserModel> login({
    required String email,
    required String password,
  }) async {
    final data = await ApiService.post(ApiConfig.login, {
      'email': email,
      'password': password,
    }, auth: false);
    await ApiService.saveToken(data['access_token']);
    return UserModel.fromJson(data['user']);
  }

  /// Clear stored token (logout).
  Future<void> logout() => ApiService.clearToken();

  /// Check whether a token currently exists (user is logged in).
  Future<bool> isLoggedIn() async {
    final token = await ApiService.getToken();
    return token != null;
  }
}
