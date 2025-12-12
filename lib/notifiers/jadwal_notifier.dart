// lib/notifiers/jadwal_notifier.dart
import 'package:flutter/foundation.dart';
import '../models/jadwal_model.dart';
import '../services/jadwal_service.dart';

class JadwalNotifier with ChangeNotifier {
  final JadwalService _jadwalService = JadwalService();
  List<JadwalModel> _listJadwal = [];

  List<JadwalModel> get listJadwal => _listJadwal;

  JadwalNotifier() {
    fetchJadwal();
  }

  // READ: Mengambil semua data Jadwal
  void fetchJadwal() {
    _listJadwal = _jadwalService.getAll();
    notifyListeners();
  }

  // CREATE/UPDATE: Menyimpan atau memperbarui Jadwal
  Future<void> saveJadwal(JadwalModel jadwal) async {
    await _jadwalService.save(jadwal);
    fetchJadwal(); 
  }

  // DELETE: Menghapus Jadwal
  Future<void> deleteJadwal(JadwalModel jadwal) async {
    await _jadwalService.delete(jadwal);
    fetchJadwal(); 
  }
  
  // Mendapatkan Jadwal berdasarkan Kelas
  List<JadwalModel> getJadwalByKelas(String kelas) {
    return _jadwalService.getByKelas(kelas);
  }
}