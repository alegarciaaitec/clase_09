import 'package:clase_09/models/models.dart';
import 'package:flutter/foundation.dart';

class CarritoProvider extends ChangeNotifier {
  final Map<int, ItemCarrito> _items = {};

  List<ItemCarrito> get items => List.unmodifiable(_items.values);

  int get cantidadTotal =>
      _items.values.fold(0, (suma, item) => suma + item.cantidad);

  double get total =>
      _items.values.fold(0.0, (suma, item) => suma + item.subtotal);

  bool get estaVacio => _items.isEmpty;

  void agregar(Producto p) {
    final actual = _items[p.id]?.cantidad ?? 0;
    _items[p.id] = ItemCarrito(p, actual + 1);
    notifyListeners();
  }

  void quitar(Producto p) {
    final actual = _items[p.id]?.cantidad ?? 0;
    if (actual <= 1) {
      _items.remove(p.id);
    } else {
      _items[p.id] = ItemCarrito(p, actual - 1);
    }
    notifyListeners();
  }

  void vaciar() {
    _items.clear();
    notifyListeners();
  }
}
