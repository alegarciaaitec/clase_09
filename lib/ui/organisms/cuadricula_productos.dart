import 'package:clase_09/models/models.dart';
import 'package:clase_09/ui/molecules/molecules.dart';
import 'package:material_ui/material_ui.dart';

class CuadriculaProductos extends StatelessWidget {
  const CuadriculaProductos({
    super.key,
    required this.productos,
    required this.onAgregar,
    required this.favoritos,
    required this.onFavorito, 
    required this.onAbrir,
  });

  final List<Producto> productos;
  final ValueChanged<Producto> onAgregar;
  final Set<int> favoritos;
  final ValueChanged<Producto> onFavorito;
  final ValueChanged<Producto> onAbrir;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        EncabezadoSeccion(titulo: 'Productos', cantidad: productos.length),
        Expanded(
          child: GridView.builder(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              mainAxisExtent: 290,
            ),
            itemCount: productos.length,
            itemBuilder: (context, i) {
              final p = productos[i];
              return TarjetaProducto(
                producto: p,
                esFavorito: favoritos.contains(p.id),
                onFavorito: () => onFavorito(p),
                onAgregar: () => onAgregar(p),
                onTap: () => onAbrir(p),
              );
            },
          ),
        ),
      ],
    );
  }
}
