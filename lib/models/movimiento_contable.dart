class MovimientoContable {
  final String id;
  final DateTime fecha;
  final String descripcion;
  final double monto;
  final MovimientoTipo tipo; // Gasto o Abono
}
enum MovimientoTipo { gasto, abono }
