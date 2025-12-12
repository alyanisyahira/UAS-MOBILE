// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'jadwal_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class JadwalModelAdapter extends TypeAdapter<JadwalModel> {
  @override
  final int typeId = 3;

  @override
  JadwalModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return JadwalModel(
      hari: fields[0] as String,
      jamMulai: fields[1] as String,
      jamSelesai: fields[2] as String,
      mataPelajaran: fields[3] as String,
      guruNip: fields[4] as String,
      kelas: fields[5] as String,
    );
  }

  @override
  void write(BinaryWriter writer, JadwalModel obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.hari)
      ..writeByte(1)
      ..write(obj.jamMulai)
      ..writeByte(2)
      ..write(obj.jamSelesai)
      ..writeByte(3)
      ..write(obj.mataPelajaran)
      ..writeByte(4)
      ..write(obj.guruNip)
      ..writeByte(5)
      ..write(obj.kelas);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is JadwalModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
