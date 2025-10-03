import 'package:hive/hive.dart';
part 'ganado.g.dart';

@HiveType(typeId: 3)
class Ganado extends HiveObject {
  @HiveField(0)
  String id;
  @HiveField(1)
  String compraId;
  @HiveField(2)
  String numero;
  @HiveField(3)
  String color;
  @HiveField(4)
  String categoria;
  @HiveField(5)
  double pesoIngreso;
  @HiveField(6)
  double pesoActual;
  @HiveField(7)
  int status; // 0: disponible, 1: vendido, 2: muerto, 3: perdido
  @HiveField(8)
  List<PesoControl> historialPesos;

  Ganado({
    required this.id,
    required this.compraId,
    required this.numero,
    required this.color,
    required this.categoria,
    required this.pesoIngreso,
    required this.pesoActual,
    required this.status,
    required this.historialPesos,
  });
}

@HiveType(typeId: 4)
class PesoControl {
  @HiveField(0)
  DateTime fecha;
  @HiveField(1)
  double peso;
  @HiveField(2)
  String? observacion;

  PesoControl({required this.fecha, required this.peso, this.observacion});
}
