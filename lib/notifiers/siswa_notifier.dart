// lib/notifiers/siswa_notifier.dart
import 'package:flutter/foundation.dart';
import '../models/siswa_model.dart';
import '../services/siswa_service.dart';

class SiswaNotifier with ChangeNotifier {
  final SiswaService _siswaService = SiswaService();
  List<SiswaModel> _listSiswa = [];

  List<SiswaModel> get listSiswa => _listSiswa;

  SiswaNotifier() {
    fetchSiswa();
  }

  // READ: Mengambil semua data Siswa dari Hive
  void fetchSiswa() {
    _listSiswa = _siswaService.getAll();
    notifyListeners();
  }

  // CREATE/UPDATE: Menyimpan atau memperbarui Siswa
  Future<void> saveSiswa(SiswaModel siswa) async {
    await _siswaService.save(siswa);
    fetchSiswa(); // Refresh list setelah menyimpan
  }

  // DELETE: Menghapus Siswa
  Future<void> deleteSiswa(SiswaModel siswa) async {
    await _siswaService.delete(siswa);
    fetchSiswa(); // Refresh list setelah menghapus
  }
  
  // Mendapatkan data Siswa berdasarkan NIS
  SiswaModel? getSiswaByNis(String nis) {
    for (final siswa in _listSiswa) {
      if (siswa.nis == nis) return siswa;
    }
    return null;
  }
}
