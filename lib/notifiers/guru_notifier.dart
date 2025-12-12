// lib/notifiers/guru_notifier.dart
import 'package:flutter/foundation.dart';
import '../models/guru_model.dart';
import '../services/guru_service.dart';

class GuruNotifier with ChangeNotifier {
  final GuruService _guruService = GuruService();
  List<GuruModel> _listGuru = [];

  List<GuruModel> get listGuru => _listGuru;

  GuruNotifier() {
    fetchGuru();
  }

  // READ: Mengambil semua data Guru dari Hive
  void fetchGuru() {
    _listGuru = _guruService.getAll();
    notifyListeners();
  }

  // CREATE/UPDATE: Menyimpan atau memperbarui Guru
  Future<void> saveGuru(GuruModel guru) async {
    await _guruService.save(guru);
    fetchGuru(); // Refresh list setelah menyimpan
  }

  // DELETE: Menghapus Guru
  Future<void> deleteGuru(GuruModel guru) async {
    await _guruService.delete(guru);
    fetchGuru(); // Refresh list setelah menghapus
  }
  
  // Mendapatkan data Guru berdasarkan NIP
  GuruModel? getGuruByNip(String nip) {
    return _guruService.getByNip(nip);
  }
}