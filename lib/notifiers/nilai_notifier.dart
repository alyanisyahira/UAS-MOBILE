// lib/notifiers/nilai_notifier.dart
import 'package:flutter/foundation.dart';
import '../models/nilai_model.dart';
import '../services/nilai_service.dart';
import '../models/siswa_model.dart';
import '../services/siswa_service.dart';

class NilaiNotifier with ChangeNotifier {
  final NilaiService _nilaiService = NilaiService();
  final SiswaService _siswaService = SiswaService(); // Diperlukan untuk mapping data
  List<NilaiModel> _listNilai = [];

  List<NilaiModel> get listNilai => _listNilai;

  NilaiNotifier() {
    fetchNilai();
  }

  // READ: Mengambil semua data Nilai
  void fetchNilai() {
    _listNilai = _nilaiService.getAll();
    notifyListeners();
  }

  // CREATE/UPDATE: Menyimpan nilai baru, termasuk perhitungan otomatis
  Future<void> saveNilai({
    required NilaiModel nilai,
    required int tugas,
    required int uts,
    required int uas,
    required String semester,
  }) async {
    // 1. Hitung Nilai Akhir dan Predikat
    final result = NilaiService.calculateNilai(tugas, uts, uas);

    // 2. Update Model
    nilai.nilaiTugas = tugas;
    nilai.nilaiUTS = uts;
    nilai.nilaiUAS = uas;
    nilai.nilaiAkhir = result['nilaiAkhir'];
    nilai.predikat = result['predikat'];
    nilai.semester = semester;

    // 3. Simpan ke Hive
    await _nilaiService.save(nilai);
    fetchNilai(); 
  }

  // DELETE: Menghapus Nilai
  Future<void> deleteNilai(NilaiModel nilai) async {
    await _nilaiService.delete(nilai);
    fetchNilai(); 
  }
  
  // Mendapatkan Rapor Siswa (Nilai berdasarkan NIS)
  List<NilaiModel> getRaporByNis(String nis) {
    return _nilaiService.getNilaiByNis(nis);
  }

  // Mendapatkan semua siswa yang nilainya belum lengkap (untuk Guru)
  List<SiswaModel> getSiswaForGuruInput(String mataPelajaran) {
    // Implementasi yang disederhanakan: ambil semua siswa, Guru nanti yang memfilter.
    return _siswaService.getAll();
  }
}