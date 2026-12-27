import 'package:clase_09/models/models.dart';
import 'package:clase_09/ui/molecules/molecules.dart';
import 'package:clase_09/ui/templates/templates.dart';
import 'package:material_ui/material_ui.dart';

class FormularioPage extends StatelessWidget {
  const FormularioPage({super.key, required this.siguienteId});

  final int siguienteId;

  @override
  Widget build(BuildContext context) {
    return PlantillaCatalogo(
      titulo: 'Nuevo Producto',
      cuerpo: SingleChildScrollView(
        child: FormularioProducto(
          onGuardar: (nombre, precio) {
            Navigator.pop(
              context,
              Producto(
                id: siguienteId,
                nombre: nombre,
                descripcion: 'Agregado por ti',
                precio: precio,
                icono: Icons.inventory_2
              ),
            );
          },
        ),
      ),
    );
  }
}
