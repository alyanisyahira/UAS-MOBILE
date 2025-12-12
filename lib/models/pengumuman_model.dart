// lib/models/pengumuman_model.dart
import 'package:hive/hive.dart';

part 'pengumuman_model.g.dart';

@HiveType(typeId: 5)
class PengumumanModel extends HiveObject {
  @HiveField(0)
  late String judul;

  @HiveField(1)
  late String isi;

  @HiveField(2)
  late DateTime tanggal;

  @HiveField(3)
  late String dibuatOleh; // Misal: 'Admin'

  PengumumanModel({
    required this.judul,
    required this.isi,
    required this.tanggal,
    required this.dibuatOleh,
  });
}