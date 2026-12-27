import 'package:material_ui/material_ui.dart';

class Producto {
  final int id;
  final String nombre;
  final String descripcion;
  final double precio;
  final IconData icono; //mas adelante sera la URL de una imagen
  final String? imagenUrl;
  final bool enOferta;

  const Producto({
    required this.id,
    required this.nombre,
    required this.descripcion,
    required this.precio,
    this.icono = Icons.inventory_2,
    this.imagenUrl,
    this.enOferta = false,
  });

  factory Producto.fromJson(Map<String, dynamic> json) {
    return Producto(
      id: json['id'] as int,
      nombre: json['title'] as String,
      descripcion: json['description'] as String,
      precio: (json['price'] as num).toDouble(),
      imagenUrl: json['thumbnail'] as String?,
      enOferta: ((json['discountPercentage'] as num?) ?? 0) >= 10
    );
  }
}
