import 'package:hive/hive.dart';
part 'compra.g.dart';

@HiveType(typeId: 1)
class Compra extends HiveObject {
  @HiveField(0)
  String id;
  @HiveField(1)
  DateTime fecha;
  @HiveField(2)
  String descripcion;
  @HiveField(3)
  String finca;
  @HiveField(4)
  List<CompraCategoria> categorias;
  @HiveField(5)
  double valorTotal;
  @HiveField(6)
  int status; // 0: activa, 1: liquidada, 2: cerrada

  Compra({
    required this.id,
    required this.fecha,
    required this.descripcion,
    required this.finca,
    required this.categorias,
    required this.valorTotal,
    required this.status,
  });
}

@HiveType(typeId: 2)
class CompraCategoria {
  @HiveField(0)
  String categoria;
  @HiveField(1)
  double precioKg;
  @HiveField(2)
  int cantidad;
  @HiveField(3)
  double pesoTotal;
  @HiveField(4)
  double valorSubtotal;

  CompraCategoria({
    required this.categoria,
    required this.precioKg,
    required this.cantidad,
    required this.pesoTotal,
    required this.valorSubtotal,
  });
}
