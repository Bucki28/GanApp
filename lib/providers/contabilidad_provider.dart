import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../models/movimiento_contable.dart';

class ContabilidadProvider extends ChangeNotifier {
  late Box<MovimientoContable> _box;

  List<MovimientoContable> get movimientos => _box.values.toList();

  Future<void> init() async {
    _box = await Hive.openBox<MovimientoContable>('movimientos');
    notifyListeners();
  }

  Future<void> addMovimiento(MovimientoContable mov) async {
    await _box.put(mov.id, mov);
    notifyListeners();
  }

  Future<void> deleteMovimiento(String id) async {
    await _box.delete(id);
    notifyListeners();
  }

  double saldoActual() {
    double abonos = _box.values.where((m) => m.tipo == 1) // abono
        .fold(0, (sum, m) => sum + m.monto);
    double gastos = _box.values.where((m) => m.tipo == 0) // gasto
        .fold(0, (sum, m) => sum + m.monto);
    return gastos - abonos;
  }

  Future<void> closeBox() async {
    await _box.close();
  }
}
