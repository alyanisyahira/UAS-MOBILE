// lib/models/guru_model.dart
import 'package:hive/hive.dart';

part 'guru_model.g.dart';

@HiveType(typeId: 2)
class GuruModel extends HiveObject {
  @HiveField(0)
  late String nip; // Nomor Induk Pegawai (Primary Key)

  @HiveField(1)
  late String nama;

  @HiveField(2)
  late String mataPelajaran; // Mata pelajaran yang diampu

  GuruModel({
    required this.nip,
    required this.nama,
    required this.mataPelajaran,
  });
}