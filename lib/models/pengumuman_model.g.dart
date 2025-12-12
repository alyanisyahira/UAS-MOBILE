// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pengumuman_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class PengumumanModelAdapter extends TypeAdapter<PengumumanModel> {
  @override
  final int typeId = 5;

  @override
  PengumumanModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return PengumumanModel(
      judul: fields[0] as String,
      isi: fields[1] as String,
      tanggal: fields[2] as DateTime,
      dibuatOleh: fields[3] as String,
    );
  }

  @override
  void write(BinaryWriter writer, PengumumanModel obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.judul)
      ..writeByte(1)
      ..write(obj.isi)
      ..writeByte(2)
      ..write(obj.tanggal)
      ..writeByte(3)
      ..write(obj.dibuatOleh);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PengumumanModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
