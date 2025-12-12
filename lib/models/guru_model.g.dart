// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'guru_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class GuruModelAdapter extends TypeAdapter<GuruModel> {
  @override
  final int typeId = 2;

  @override
  GuruModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return GuruModel(
      nip: fields[0] as String,
      nama: fields[1] as String,
      mataPelajaran: fields[2] as String,
    );
  }

  @override
  void write(BinaryWriter writer, GuruModel obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.nip)
      ..writeByte(1)
      ..write(obj.nama)
      ..writeByte(2)
      ..write(obj.mataPelajaran);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is GuruModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
