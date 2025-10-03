import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../models/compra.dart';

class ComprasProvider extends ChangeNotifier {
  late Box<Compra> _box;

  List<Compra> get compras => _box.values.toList();

  Future<void> init() async {
    _box = await Hive.openBox<Compra>('compras');
    notifyListeners();
  }

  Future<void> addCompra(Compra compra) async {
    await _box.put(compra.id, compra);
    notifyListeners();
  }

  Future<void> updateCompra(Compra compraActualizada) async {
    await _box.put(compraActualizada.id, compraActualizada);
    notifyListeners();
  }

  Future<void> deleteCompra(String id) async {
    await _box.delete(id);
    notifyListeners();
  }

  Compra? getCompraById(String id) {
    return _box.get(id);
  }

  Future<void> closeBox() async {
    await _box.close();
  }
}
