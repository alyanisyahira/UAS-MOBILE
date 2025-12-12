// lib/models/nilai_model.dart
import 'package:hive/hive.dart';

part 'nilai_model.g.dart';

@HiveType(typeId: 4)
class NilaiModel extends HiveObject {
  @HiveField(0)
  late String nis; // Foreign Key ke SiswaModel

  @HiveField(1)
  late String mataPelajaran;

  @HiveField(2)
  late int nilaiTugas;

  @HiveField(3)
  late int nilaiUTS;

  @HiveField(4)
  late int nilaiUAS;

  @HiveField(5)
  late double nilaiAkhir; // Hasil perhitungan: (Tugas*30%) + (UTS*30%) + (UAS*40%)

  @HiveField(6)
  late String predikat; // Hasil konversi: A, B, C, D

  @HiveField(7)
  late String semester; // Misal: "Ganjil 2025/2026"

  NilaiModel({
    required this.nis,
    required this.mataPelajaran,
    required this.nilaiTugas,
    required this.nilaiUTS,
    required this.nilaiUAS,
    required this.nilaiAkhir,
    required this.predikat,
    required this.semester,
  });
}