class Ganado {
  final String id;
  final String compraId; // Relación al lote
  final String numero;
  final String color;
  final String categoria;
  final double pesoIngreso;
  double pesoActual;
  GanadoStatus status; // Disponible, Vendido, Muerto, Perdido
  List<PesoControl> historialPesos;
}
enum GanadoStatus { disponible, vendido, muerto, perdido }
class PesoControl {
  final DateTime fecha;
  final double peso;
  final String? observacion;
}
