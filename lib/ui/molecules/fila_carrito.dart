import 'package:clase_09/models/models.dart';
import 'package:clase_09/ui/atoms/atoms.dart';
import 'package:material_ui/material_ui.dart';

class FilaCarrito extends StatelessWidget {
  const FilaCarrito({super.key, required this.item, required this.onMas, required this.onMenos});

  final ItemCarrito item;
  final VoidCallback onMas;
  final VoidCallback onMenos;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Icon(item.producto.icono),
        title: Text(item.producto.nombre),
        subtitle: PrecioProducto(precio: item.subtotal),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(onPressed: onMenos, icon: Icon(Icons.remove_circle_outline)),
            Text('${item.cantidad}'),
            IconButton(onPressed: onMas, icon: Icon(Icons.add_circle_outline))
          ],
        ),
      ),
    );
  }
}
