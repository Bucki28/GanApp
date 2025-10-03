// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'venta.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class VentaAdapter extends TypeAdapter<Venta> {
  @override
  final int typeId = 5;

  @override
  Venta read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Venta(
      id: fields[0] as String,
      fecha: fields[1] as DateTime,
      finca: fields[2] as String,
      animales: (fields[3] as List).cast<VentaItem>(),
      total: fields[4] as double,
      ganancia: fields[5] as double,
    );
  }

  @override
  void write(BinaryWriter writer, Venta obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.fecha)
      ..writeByte(2)
      ..write(obj.finca)
      ..writeByte(3)
      ..write(obj.animales)
      ..writeByte(4)
      ..write(obj.total)
      ..writeByte(5)
      ..write(obj.ganancia);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is VentaAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class VentaItemAdapter extends TypeAdapter<VentaItem> {
  @override
  final int typeId = 6;

  @override
  VentaItem read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return VentaItem(
      ganadoId: fields[0] as String,
      categoria: fields[1] as String,
      pesoVenta: fields[2] as double,
      precioVentaKg: fields[3] as double,
      valorVenta: fields[4] as double,
    );
  }

  @override
  void write(BinaryWriter writer, VentaItem obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.ganadoId)
      ..writeByte(1)
      ..write(obj.categoria)
      ..writeByte(2)
      ..write(obj.pesoVenta)
      ..writeByte(3)
      ..write(obj.precioVentaKg)
      ..writeByte(4)
      ..write(obj.valorVenta);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is VentaItemAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
