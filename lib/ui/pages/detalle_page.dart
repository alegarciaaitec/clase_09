import 'package:clase_09/models/models.dart';
import 'package:clase_09/providers/providers.dart';
import 'package:clase_09/ui/atoms/atoms.dart';
import 'package:clase_09/ui/templates/templates.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class DetallePage extends StatelessWidget {
  const DetallePage({super.key, required this.producto});
  final Producto producto;

  @override
  Widget build(BuildContext context) {
    final esFavorito = context.watch<FavoritosProvider>().esFavorito(
      producto.id,
    );

    return PlantillaCatalogo(
      titulo: producto.nombre,
      cuerpo: ListView(
        children: [
          Card(
            clipBehavior: Clip.antiAlias,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                FotoProducto(
                  icono: producto.icono,
                  imagenUrl: producto.imagenUrl,
                ),
                Padding(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          PrecioProducto(precio: producto.precio),
                          SizedBox(width: 8),
                          if (producto.enOferta) Insignia(texto: 'Oferta'),
                          Spacer(),
                          BotonFavorito(
                            esFavorito: esFavorito,
                            onPressed: () => context
                                .read<FavoritosProvider>()
                                .alternar(producto.id),
                          ),
                        ],
                      ),
                      SizedBox(height: 12),
                      Text(
                        producto.descripcion,
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 16),
          FilledButton.icon(
            onPressed: () {
              context.read<CarritoProvider>().agregar(producto);
              Navigator.pop(context, true);
            },
            icon: Icon(Icons.add_shopping_cart),
            label: Text('Agregar al carrito'),
          ),
        ],
      ),
    );
  }
}
