// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'movimiento_contable.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class MovimientoContableAdapter extends TypeAdapter<MovimientoContable> {
  @override
  final int typeId = 4;

  @override
  MovimientoContable read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return MovimientoContable(
      id: fields[0] as String,
      fecha: fields[1] as DateTime,
      descripcion: fields[2] as String,
      monto: fields[3] as double,
      tipo: fields[4] as int,
    );
  }

  @override
  void write(BinaryWriter writer, MovimientoContable obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.fecha)
      ..writeByte(2)
      ..write(obj.descripcion)
      ..writeByte(3)
      ..write(obj.monto)
      ..writeByte(4)
      ..write(obj.tipo);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MovimientoContableAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
