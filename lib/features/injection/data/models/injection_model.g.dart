// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'injection_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class InjectionModelAdapter extends TypeAdapter<InjectionModel> {
  @override
  final int typeId = 2;

  @override
  InjectionModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return InjectionModel(
      id: fields[0] as int,
      medicationId: fields[1] as int,
      date: fields[2] as String,
      time: fields[3] as String,
      site: fields[4] as String,
      note: fields[5] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, InjectionModel obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.medicationId)
      ..writeByte(2)
      ..write(obj.date)
      ..writeByte(3)
      ..write(obj.time)
      ..writeByte(4)
      ..write(obj.site)
      ..writeByte(5)
      ..write(obj.note);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is InjectionModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
