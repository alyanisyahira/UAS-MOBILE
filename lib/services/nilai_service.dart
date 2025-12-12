// lib/services/nilai_service.dart
import '../models/nilai_model.dart';
import 'base_service.dart';

class NilaiService extends BaseService<NilaiModel> {
  // Nama Box di Hive: 'nilaiBox'
  NilaiService() : super('nilaiBox');

  // Mendapatkan semua nilai untuk seorang siswa (Rapor)
  List<NilaiModel> getNilaiByNis(String nis) {
    return getAll()
        .where((nilai) => nilai.nis == nis)
        .toList();
  }

  // Mendapatkan nilai spesifik siswa untuk mata pelajaran tertentu
  NilaiModel? getNilaiByNisAndMapel(String nis, String mataPelajaran) {
    try {
      return getAll().firstWhere(
          (nilai) => nilai.nis == nis && nilai.mataPelajaran == mataPelajaran);
    } catch (e) {
      return null;
    }
  }

  // Fungsi untuk menghitung Nilai Akhir dan Predikat
  static Map<String, dynamic> calculateNilai(int tugas, int uts, int uas) {
    // Nilai Akhir = (Tugas * 30%) + (UTS * 30%) + (UAS * 40%)
    double nilaiAkhir = (tugas * 0.3) + (uts * 0.3) + (uas * 0.4);
    nilaiAkhir = double.parse(nilaiAkhir.toStringAsFixed(2)); // Bulatkan 2 desimal

    String predikat;
    if (nilaiAkhir >= 85) {
      predikat = 'A';
    } else if (nilaiAkhir >= 75) {
      predikat = 'B';
    } else if (nilaiAkhir >= 65) {
      predikat = 'C';
    } else {
      predikat = 'D';
    }

    return {'nilaiAkhir': nilaiAkhir, 'predikat': predikat};
  }
}