// lib/models/siswa_model.dart
import 'package:hive/hive.dart';

part 'siswa_model.g.dart';

@HiveType(typeId: 1)
class SiswaModel extends HiveObject {
  @HiveField(0)
  late String nis; // Nomor Induk Siswa (Primary Key)

  @HiveField(1)
  late String nama;

  @HiveField(2)
  late String kelas;

  @HiveField(3)
  late String jurusan;

  SiswaModel({
    required this.nis,
    required this.nama,
    required this.kelas,
    required this.jurusan,
  });
}