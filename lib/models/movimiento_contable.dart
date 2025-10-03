import 'package:hive/hive.dart';
part 'movimiento_contable.g.dart';

@HiveType(typeId: 4)
class MovimientoContable extends HiveObject {
@HiveField(0)
String id;
@HiveField(1)
DateTime fecha;
@HiveField(2)
String descripcion;
@HiveField(3)
double monto;
@HiveField(4)
int tipo; // 0: gasto, 1: abono

MovimientoContable({
required this.id,
required this.fecha,
required this.descripcion,
required this.monto,
required this.tipo,
});
}