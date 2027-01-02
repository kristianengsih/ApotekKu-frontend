import '../models/user.dart';
import '../state/cart.dart';
import 'api_client.dart';
import 'favorit_service.dart';
import 'session.dart';

class AuthService {
  AuthService._();

  static Future<User> login(String email, String password) async {
    final res = ApiClient.data(
      await ApiClient.post(
        '/api/auth/login',
        body: {'email': email, 'password': password},
      ),
    );
    final user = User.fromJson(Map<String, dynamic>.from(res['user'] as Map));
    await Session.save(res['token'] as String, user);
    return user;
  }

  static Future<void> register({
    required String nama,
    required String email,
    required String noHp,
    required String password,
  }) async {
    await ApiClient.post(
      '/api/auth/register',
      body: {'nama': nama, 'email': email, 'no_hp': noHp, 'password': password},
    );
  }

  /// [silent] = true: jika token ditolak jangan otomatis lempar ke login
  /// (dipakai splash screen yang mengatur navigasinya sendiri).
  static Future<User> getProfile({bool silent = false}) async {
    final res = ApiClient.data(
      await ApiClient.get('/api/profile', silent401: silent),
    );
    final user = User.fromJson(Map<String, dynamic>.from(res as Map));
    await Session.updateUser(user);
    return user;
  }

  static Future<User> updateProfile({
    required String nama,
    required String email,
    required String noHp,
  }) async {
    final res = ApiClient.data(
      await ApiClient.put(
        '/api/profile',
        body: {'nama': nama, 'email': email, 'no_hp': noHp},
      ),
    );
    final user = User.fromJson(Map<String, dynamic>.from(res['user'] as Map));
    await Session.updateUser(user);
    return user;
  }

  static Future<void> updatePassword(String passwordLama, String passwordBaru) {
    return ApiClient.put(
      '/api/profile/password',
      body: {'password_lama': passwordLama, 'password_baru': passwordBaru},
    );
  }

  /// Hapus akun di server (permanen), lalu bersihkan data di perangkat.
  static Future<void> hapusAkun(String password) async {
    await ApiClient.delete('/api/profile', body: {'password': password});
    await FavoritService.hapusSemua();
    await logout();
  }

  static Future<void> logout() async {
    await Session.clear();
    CartController.instance.kosongkan();
  }
}
