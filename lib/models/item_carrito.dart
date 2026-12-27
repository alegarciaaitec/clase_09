import 'package:clase_09/models/producto.dart';

class ItemCarrito {
  final Producto producto;
  final int cantidad;

  ItemCarrito(this.producto, this.cantidad);

  double get subtotal => producto.precio * cantidad;
}
