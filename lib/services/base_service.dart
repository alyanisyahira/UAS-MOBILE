// lib/services/base_service.dart
import 'package:hive_flutter/hive_flutter.dart';

abstract class BaseService<T extends HiveObject> {
  // Box disimpan di sini agar dapat diakses oleh semua turunan service
  final Box<T> _box;

  // Constructor menerima nama box dan menginisialisasinya
  BaseService(String boxName)
      : _box = Hive.box<T>(boxName);

  // CREATE / UPDATE
  Future<void> save(T data) async {
    // Jika objek sudah berada di box (edit), HiveObject#save akan meng-update.
    // Jika belum (create), gunakan add agar Hive mendaftarkan objek ke box terlebih dulu.
    if (data.isInBox) {
      await data.save();
    } else {
      await _box.add(data);
    }
  }

  // READ ALL
  List<T> getAll() {
    return _box.values.toList();
  }

  // DELETE
  Future<void> delete(T data) async {
    await data.delete();
  }
}
