import 'package:material_ui/material_ui.dart';

class FotoProducto extends StatelessWidget {
  const FotoProducto({super.key, required this.icono, this.imagenUrl});

  final IconData icono;
  final String? imagenUrl;

  @override
  Widget build(BuildContext context) {
    final fondo = Theme.of(context).colorScheme.primaryContainer;
    final iconoCentrado = Center(child: Icon(icono, size: 64));

    return Container(
      height: 140,
      width: double.infinity,
      color: fondo,
      child: imagenUrl == null ?
             iconoCentrado :
             Image.network(
              imagenUrl!,
              fit: BoxFit.contain,
              loadingBuilder: (context, hijo, progreso) => 
                progreso == null ? hijo : iconoCentrado,
              errorBuilder: (context, error, pila) => iconoCentrado,
             ),
    );
  }
}
