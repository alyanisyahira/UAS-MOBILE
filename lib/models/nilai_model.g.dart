// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'nilai_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class NilaiModelAdapter extends TypeAdapter<NilaiModel> {
  @override
  final int typeId = 4;

  @override
  NilaiModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return NilaiModel(
      nis: fields[0] as String,
      mataPelajaran: fields[1] as String,
      nilaiTugas: fields[2] as int,
      nilaiUTS: fields[3] as int,
      nilaiUAS: fields[4] as int,
      nilaiAkhir: fields[5] as double,
      predikat: fields[6] as String,
      semester: fields[7] as String,
    );
  }

  @override
  void write(BinaryWriter writer, NilaiModel obj) {
    writer
      ..writeByte(8)
      ..writeByte(0)
      ..write(obj.nis)
      ..writeByte(1)
      ..write(obj.mataPelajaran)
      ..writeByte(2)
      ..write(obj.nilaiTugas)
      ..writeByte(3)
      ..write(obj.nilaiUTS)
      ..writeByte(4)
      ..write(obj.nilaiUAS)
      ..writeByte(5)
      ..write(obj.nilaiAkhir)
      ..writeByte(6)
      ..write(obj.predikat)
      ..writeByte(7)
      ..write(obj.semester);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is NilaiModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
