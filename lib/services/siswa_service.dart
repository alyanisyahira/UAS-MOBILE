// lib/services/siswa_service.dart
import '../models/siswa_model.dart';
import 'base_service.dart'; // Pastikan base_service.dart sudah ada

class SiswaService extends BaseService<SiswaModel> {
  SiswaService() : super('siswaBox'); 

  // Fungsi khusus untuk Siswa, misal: mencari berdasarkan NIS
  SiswaModel? getByNis(String nis) {
    try {
      return getAll().firstWhere(
        (siswa) => siswa.nis == nis,
      );
    } catch (e) {
      return null;
    }
  }
}