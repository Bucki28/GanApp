import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../models/ganado.dart';

class GanadoProvider extends ChangeNotifier {
  late Box<Ganado> _box;

  List<Ganado> get ganados => _box.values.toList();

  Future<void> init() async {
    _box = await Hive.openBox<Ganado>('ganados');
    notifyListeners();
  }

  Future<void> addGanado(Ganado animal) async {
    await _box.put(animal.id, animal);
    notifyListeners();
  }

  Future<void> updateGanado(Ganado actualizado) async {
    await _box.put(actualizado.id, actualizado);
    notifyListeners();
  }

  Future<void> deleteGanado(String id) async {
    await _box.delete(id);
    notifyListeners();
  }

  List<Ganado> inventarioActual() {
    return _box.values.where((g) => g.status == 0).toList(); // disponible
  }

  List<Ganado> buscarPorNumero(String numero) {
    return _box.values.where((g) => g.numero == numero).toList();
  }
}
