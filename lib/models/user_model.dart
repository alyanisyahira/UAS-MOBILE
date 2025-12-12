// lib/models/user_model.dart
import 'package:hive/hive.dart';

part 'user_model.g.dart'; // File yang akan digenerate

@HiveType(typeId: 0) // TypeId harus unik
class UserModel extends HiveObject {
  @HiveField(0)
  late String username;

  @HiveField(1)
  late String password;

  @HiveField(2)
  late String role; // 'Admin', 'Guru', 'Siswa'

  @HiveField(3)
  late String idKey; // NIS untuk Siswa, NIP untuk Guru, 'ADMIN' untuk Admin

  UserModel({
    required this.username,
    required this.password,
    required this.role,
    required this.idKey,
  });
}