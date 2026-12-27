import 'dart:convert';

import 'package:clase_09/models/models.dart';
import 'package:http/http.dart' as http;

class ProductosRepositorio {
  ProductosRepositorio({http.Client? cliente})
    : _cliente = cliente ?? http.Client();

  final http.Client _cliente;

  static const _url =
      'https://dummyjson.com/products?limit=20'
      '&select=id,title,description,price,thumbnail,discountPercentage';

  Future<List<Producto>> obtenerProductos() async {
    final respuesta = await _cliente.get(Uri.parse(_url));
    if (respuesta.statusCode != 200) {
      throw Exception('Error del servidor: ${respuesta.statusCode}');
    }
    final datos = jsonDecode(respuesta.body) as Map<String, dynamic>;
    final lista = datos['products'] as List<dynamic>;
    return lista
        .map((j) => Producto.fromJson(j as Map<String, dynamic>))
        .toList();
  }
}
