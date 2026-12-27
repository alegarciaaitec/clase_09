import 'package:clase_09/providers/providers.dart';
import 'package:clase_09/ui/molecules/molecules.dart';
import 'package:clase_09/ui/templates/templates.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class CarritoPage extends StatelessWidget {
  const CarritoPage({super.key});

  @override
  Widget build(BuildContext context) {
    final carrito = context.watch<CarritoProvider>();
    return PlantillaCatalogo(
      titulo: 'Carrito',
      acciones: [
        if (!carrito.estaVacio)
          IconButton(
            onPressed: context.read<CarritoProvider>().vaciar, 
            icon: Icon(Icons.delete_outline)
          )
      ],
      cuerpo: carrito.estaVacio ?
              Center(child: Text('Tu carrito está vacio.'),) :
              Column(
                children: [
                  Expanded(
                    child: ListView(
                      children: [
                        for (final item in carrito.items)
                          FilaCarrito(
                            item: item, 
                            onMas: () => context.read<CarritoProvider>().agregar(item.producto), 
                            onMenos: () => context.read<CarritoProvider>().quitar(item.producto),
                          ),
                      ],
                    )
                  ),
                  SizedBox(height: 12,),
                  Text(
                    'Total: \$${carrito.total.toStringAsFixed(2)}',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold
                    )
                  )
                ],
              )
    );
  }
}
