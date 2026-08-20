import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/network/api_client.dart';
import '../../../core/network/auth_interceptor.dart';
import 'auth_api.dart';

final authApiProvider = Provider<AuthApi>((ref) {
  return AuthApi(ref.watch(apiClientProvider));
});

/// JWT текущей сессии (`null` — вход не выполнен), сохраняется в
/// SharedPreferences между запусками — см. POST /api/login (`AuthApi`).
class AuthController extends Notifier<String?> {
  @override
  String? build() {
    AuthInterceptor.onTokenExpired = () => state = null;
    _load();
    return null;
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    state = prefs.getString(authTokenPrefsKey);
  }

  Future<void> setToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(authTokenPrefsKey, token);
    state = token;
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(authTokenPrefsKey);
    state = null;
  }
}

final authControllerProvider = NotifierProvider<AuthController, String?>(
  AuthController.new,
);

/// `true`, если для текущей сессии есть сохранённый JWT.
final isLoggedInProvider = Provider<bool>((ref) {
  return ref.watch(authControllerProvider) != null;
});
