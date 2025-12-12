// lib/notifiers/pengumuman_notifier.dart
import 'package:flutter/foundation.dart';
import '../models/pengumuman_model.dart';
import '../services/pengumuman_service.dart';

class PengumumanNotifier with ChangeNotifier {
  final PengumumanService _pengumumanService = PengumumanService();
  List<PengumumanModel> _listPengumuman = [];
  bool _hasNewAnnouncement = false; // Untuk Notifikasi/Badge

  List<PengumumanModel> get listPengumuman => _listPengumuman;
  bool get hasNewAnnouncement => _hasNewAnnouncement;

  PengumumanNotifier() {
    fetchPengumuman();
  }

  // READ: Mengambil semua data Pengumuman, diurutkan terbaru
  void fetchPengumuman() {
    _listPengumuman = _pengumumanService.getLatestPengumuman();
    _hasNewAnnouncement = false; // Reset badge setelah dilihat
    notifyListeners();
  }

  // CREATE: Menyimpan Pengumuman baru
  Future<void> savePengumuman(PengumumanModel pengumuman) async {
    await _pengumumanService.save(pengumuman);
    _hasNewAnnouncement = true; // Set badge untuk notifikasi
    // TODO: Di sini tambahkan logic untuk mengirim notifikasi lokal (jika sudah diimplementasikan)
    fetchPengumuman(); 
  }

  // DELETE: Menghapus Pengumuman
  Future<void> deletePengumuman(PengumumanModel pengumuman) async {
    await _pengumumanService.delete(pengumuman);
    fetchPengumuman(); 
  }

  // Menandai bahwa pengguna telah melihat pengumuman
  void markAnnouncementsAsSeen() {
    _hasNewAnnouncement = false;
    notifyListeners();
  }
}