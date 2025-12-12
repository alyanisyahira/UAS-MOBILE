// lib/services/jadwal_service.dart
import '../models/jadwal_model.dart';
import 'base_service.dart';

class JadwalService extends BaseService<JadwalModel> {
  // Nama Box di Hive: 'jadwalBox'
  JadwalService() : super('jadwalBox');

  // Mendapatkan semua jadwal untuk kelas tertentu
  List<JadwalModel> getByKelas(String kelas) {
    return getAll()
        .where((jadwal) => jadwal.kelas.toLowerCase() == kelas.toLowerCase())
        .toList();
  }

  // Mendapatkan semua jadwal untuk hari tertentu
  List<JadwalModel> getByHari(String hari) {
    return getAll()
        .where((jadwal) => jadwal.hari.toLowerCase() == hari.toLowerCase())
        .toList();
  }

  // Mendapatkan jadwal berdasarkan guru NIP
  List<JadwalModel> getByGuruNip(String nip) {
    return getAll()
        .where((jadwal) => jadwal.guruNip == nip)
        .toList();
  }
}