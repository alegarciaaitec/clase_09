import 'package:clase_09/datos/datos.dart';
import 'package:clase_09/models/models.dart';
import 'package:flutter/foundation.dart';

enum EstadoCarga { cargando, listo, error }

class ProductosProvider extends ChangeNotifier {
  ProductosProvider(this._repositorio);

  final ProductosRepositorio _repositorio;

  EstadoCarga _estado = EstadoCarga.cargando;
  List<Producto> _productos = [];
  String? _mensajeError;

  EstadoCarga get estado => _estado;
  List<Producto> get productos => List.unmodifiable(_productos);
  String? get mensajeError => _mensajeError;

  int get siguienteId =>
      _productos.fold(0, (mayor, p) => p.id > mayor ? p.id : mayor) + 1;

  Future<void> cargar() async {
    _estado = EstadoCarga.cargando;
    _mensajeError = null;
    notifyListeners();
    try {
      _productos = await _repositorio.obtenerProductos();
      _estado = EstadoCarga.listo;
    } catch (_) {
      _mensajeError =
          'No se pudieron cargar los productos. \nRevisa tu conexión.';
      _estado = EstadoCarga.error;
    }
    notifyListeners();
  }

  void agregarLocal(Producto p) {
    _productos = [..._productos, p];
    notifyListeners();
  }
}
