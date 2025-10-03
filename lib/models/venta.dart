import 'package:hive/hive.dart';
part 'venta.g.dart';

@HiveType(typeId: 5)
class Venta extends HiveObject {
  @HiveField(0)
  String id;
  @HiveField(1)
  DateTime fecha;
  @HiveField(2)
  String finca;
  @HiveField(3)
  List<VentaItem> animales;
  @HiveField(4)
  double total;
  @HiveField(5)
  double ganancia;

  Venta({
    required this.id,
    required this.fecha,
    required this.finca,
    required this.animales,
    required this.total,
    required this.ganancia,
  });
}

@HiveType(typeId: 6)
class VentaItem {
  @HiveField(0)
  String ganadoId;
  @HiveField(1)
  String categoria;
  @HiveField(2)
  double pesoVenta;
  @HiveField(3)
  double precioVentaKg;
  @HiveField(4)
  double valorVenta;

  VentaItem({
    required this.ganadoId,
    required this.categoria,
    required this.pesoVenta,
    required this.precioVentaKg,
    required this.valorVenta,
    });
}