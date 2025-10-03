// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'compra.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class CompraAdapter extends TypeAdapter<Compra> {
  @override
  final int typeId = 1;

  @override
  Compra read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Compra(
      id: fields[0] as String,
      fecha: fields[1] as DateTime,
      descripcion: fields[2] as String,
      finca: fields[3] as String,
      categorias: (fields[4] as List).cast<CompraCategoria>(),
      valorTotal: fields[5] as double,
      status: fields[6] as int,
    );
  }

  @override
  void write(BinaryWriter writer, Compra obj) {
    writer
      ..writeByte(7)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.fecha)
      ..writeByte(2)
      ..write(obj.descripcion)
      ..writeByte(3)
      ..write(obj.finca)
      ..writeByte(4)
      ..write(obj.categorias)
      ..writeByte(5)
      ..write(obj.valorTotal)
      ..writeByte(6)
      ..write(obj.status);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CompraAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class CompraCategoriaAdapter extends TypeAdapter<CompraCategoria> {
  @override
  final int typeId = 2;

  @override
  CompraCategoria read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return CompraCategoria(
      categoria: fields[0] as String,
      precioKg: fields[1] as double,
      cantidad: fields[2] as int,
      pesoTotal: fields[3] as double,
      valorSubtotal: fields[4] as double,
    );
  }

  @override
  void write(BinaryWriter writer, CompraCategoria obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.categoria)
      ..writeByte(1)
      ..write(obj.precioKg)
      ..writeByte(2)
      ..write(obj.cantidad)
      ..writeByte(3)
      ..write(obj.pesoTotal)
      ..writeByte(4)
      ..write(obj.valorSubtotal);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CompraCategoriaAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
