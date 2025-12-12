// lib/services/pengumuman_service.dart
import '../models/pengumuman_model.dart';
import 'base_service.dart';

class PengumumanService extends BaseService<PengumumanModel> {
  // Nama Box di Hive: 'pengumumanBox'
  PengumumanService() : super('pengumumanBox');

  // Mendapatkan semua pengumuman yang diurutkan berdasarkan tanggal terbaru
  List<PengumumanModel> getLatestPengumuman() {
    final list = getAll();
    // Urutkan dari tanggal terbaru (Descending)
    list.sort((a, b) => b.tanggal.compareTo(a.tanggal));
    return list;
  }
}