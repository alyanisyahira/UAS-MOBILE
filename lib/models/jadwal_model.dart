// lib/models/jadwal_model.dart
import 'package:hive/hive.dart';

part 'jadwal_model.g.dart';

@HiveType(typeId: 3)
class JadwalModel extends HiveObject {
  @HiveField(0)
  late String hari; // Contoh: "Senin", "Selasa"

  @HiveField(1)
  late String jamMulai; // Contoh: "07:30"

  @HiveField(2)
  late String jamSelesai; // Contoh: "09:00"

  @HiveField(3)
  late String mataPelajaran;

  @HiveField(4)
  late String guruNip; // Foreign Key ke GuruModel

  @HiveField(5)
  late String kelas; // Kelas yang diajar

  JadwalModel({
    required this.hari,
    required this.jamMulai,
    required this.jamSelesai,
    required this.mataPelajaran,
    required this.guruNip,
    required this.kelas,
  });
}