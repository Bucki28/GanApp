import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../models/venta.dart';

class VentasProvider extends ChangeNotifier {
  late Box<Venta> _box;

  List<Venta> get ventas => _box.values.toList();

  Future<void> init() async {
    _box = await Hive.openBox<Venta>('ventas');
    notifyListeners();
  }

  Future<void> addVenta(Venta venta) async {
    await _box.put(venta.id, venta);
    notifyListeners();
  }

  Future<void> deleteVenta(String id) async {
    await _box.delete(id);
    notifyListeners();
  }

  Venta? getVentaById(String id) {
    return _box.get(id);
  }

  double gananciaTotal() {
    return _box.values.fold(0, (sum, v) => sum + v.ganancia);
  }

  Future<void> closeBox() async {
    await _box.close();
  }
}
