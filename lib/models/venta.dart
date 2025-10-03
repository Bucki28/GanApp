class Venta {
  final String id;
  final DateTime fecha;
  final String finca;
  final List<VentaItem> animales; // Puede haber distintas categorías
  double total; // Suma total de venta
  double ganancia; // Ganancia neta
}
class VentaItem {
  final String ganadoId;
  final String categoria;
  final double pesoVenta;
  final double precioVentaKg;
  final double valorVenta;
}
