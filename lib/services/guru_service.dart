// lib/services/guru_service.dart
import '../models/guru_model.dart';
import 'base_service.dart';

class GuruService extends BaseService<GuruModel> {
  // Nama Box di Hive: 'guruBox'
  GuruService() : super('guruBox'); 

  // Fungsi khusus untuk Guru, misal: mencari berdasarkan NIP
  GuruModel? getByNip(String nip) {
    try {
      return getAll().firstWhere(
        (guru) => guru.nip == nip,
      );
    } catch (e) {
      return null;
    }
  }

  // Fungsi untuk mendapatkan semua guru pengampu mata pelajaran tertentu
  List<GuruModel> getByMataPelajaran(String mataPelajaran) {
    return getAll()
        .where((guru) => guru.mataPelajaran.toLowerCase() == mataPelajaran.toLowerCase())
        .toList();
  }
}