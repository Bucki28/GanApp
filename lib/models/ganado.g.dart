// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ganado.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class GanadoAdapter extends TypeAdapter<Ganado> {
  @override
  final int typeId = 3;

  @override
  Ganado read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Ganado(
      id: fields[0] as String,
      compraId: fields[1] as String,
      numero: fields[2] as String,
      color: fields[3] as String,
      categoria: fields[4] as String,
      pesoIngreso: fields[5] as double,
      pesoActual: fields[6] as double,
      status: fields[7] as int,
      historialPesos: (fields[8] as List).cast<PesoControl>(),
    );
  }

  @override
  void write(BinaryWriter writer, Ganado obj) {
    writer
      ..writeByte(9)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.compraId)
      ..writeByte(2)
      ..write(obj.numero)
      ..writeByte(3)
      ..write(obj.color)
      ..writeByte(4)
      ..write(obj.categoria)
      ..writeByte(5)
      ..write(obj.pesoIngreso)
      ..writeByte(6)
      ..write(obj.pesoActual)
      ..writeByte(7)
      ..write(obj.status)
      ..writeByte(8)
      ..write(obj.historialPesos);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is GanadoAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class PesoControlAdapter extends TypeAdapter<PesoControl> {
  @override
  final int typeId = 4;

  @override
  PesoControl read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return PesoControl(
      fecha: fields[0] as DateTime,
      peso: fields[1] as double,
      observacion: fields[2] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, PesoControl obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.fecha)
      ..writeByte(1)
      ..write(obj.peso)
      ..writeByte(2)
      ..write(obj.observacion);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PesoControlAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
