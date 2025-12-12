// lib/services/auth_service.dart
import 'package:hive_flutter/hive_flutter.dart';
import '../models/user_model.dart';

class AuthService {
  final Box<UserModel> _userBox = Hive.box<UserModel>('users');
  
  // Variabel lokal untuk menyimpan data user yang sedang login
  UserModel? _currentUser;
  UserModel? get currentUser => _currentUser;

  // Fungsi untuk melakukan proses login
  UserModel? login(String username, String password) {
    // Izinkan login menggunakan username ATAU idKey (NIP/NIS/ADMIN)
    final cleanedUsername = username.trim();
    final cleanedPassword = password.trim();

    try {
      final user = _userBox.values.cast<UserModel>().firstWhere(
        (u) => (u.username == cleanedUsername || u.idKey == cleanedUsername) && u.password == cleanedPassword,
      );

      _currentUser = user;
      return user;
    } catch (_) {
      // Login gagal
      _currentUser = null;
      return null;
    }
  }

  // Fungsi untuk logout (menghapus sesi lokal)
  void logout() {
    _currentUser = null;
  }
}
