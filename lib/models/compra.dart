class Compra {
  final String id; // UUID o código único
  final DateTime fecha;
  final String descripcion; // Ej: “Carimagua Jarwin 29/09”
  final String finca; // Identificar finca
  final List<CompraCategoria> categorias; // Detalle por cada tipo de animal
  final double valorTotal; // Valor actual de la compra (dinero aún en inventario)
  CompraStatus status; // Activa, Liquidada (vendido todo), Cerrada (fin)
}
class CompraCategoria {
  final String categoria; // ML, HL, TO, VC
  final double precioKg;
  int cantidad; // Animales disponibles
  double pesoTotal; // Kg totales disponibles
  double valorSubtotal; // Valor proporcional aún disponible
}
enum CompraStatus { activa, liquidada, cerrada }
