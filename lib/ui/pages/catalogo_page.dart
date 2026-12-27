import 'package:clase_09/models/models.dart';
import 'package:clase_09/providers/providers.dart';
import 'package:clase_09/ui/molecules/molecules.dart';
import 'package:clase_09/ui/organisms/organisms.dart';
import 'package:clase_09/ui/pages/pages.dart';
import 'package:clase_09/ui/templates/templates.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class CatalogoPage extends StatefulWidget {
  const CatalogoPage({super.key, this.cuadricula = false});

  final bool cuadricula;

  @override
  State<CatalogoPage> createState() => _CatalogoPageState();
}

class _CatalogoPageState extends State<CatalogoPage> {
  late bool _cuadricula = widget.cuadricula;
  String _busqueda = '';

  List<Producto> _filtrar(List<Producto> todos) {
    final q = _busqueda.trim().toLowerCase();
    if (q.isEmpty) return todos;
    return todos.where((p) => p.nombre.toLowerCase().contains(q)).toList();
  }

  void _agregarAlCarrito(Producto p) {
    context.read<CarritoProvider>().agregar(p);
    _avisarAgregado(p);
  }

  void _avisarAgregado(Producto p) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text('${p.nombre} agregado')));
  }

  Future<void> _abrirDetalle(Producto p) async {
    final agregado = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => DetallePage(producto: p)),
    );

    if (!mounted) return;
    if (agregado == true) _avisarAgregado(p);
  }

  void _abrirCarrito() {
    Navigator.push(context, MaterialPageRoute(builder: (_) => CarritoPage()));
  }

  Future<void> _abrirFormulario() async {
    final siguienteId = context.read<ProductosProvider>().siguienteId;
    final nuevo = await Navigator.push<Producto>(
      context,
      MaterialPageRoute(
        builder: (_) => FormularioPage(siguienteId: siguienteId),
      ),
    );
    if (!mounted || nuevo == null) return;
    context.read<ProductosProvider>().agregarLocal(nuevo);
  }

  Widget _cuerpo(ProductosProvider datos, FavoritosProvider favoritos) {
    switch (datos.estado) {
      case EstadoCarga.cargando:
        return Center(child: CircularProgressIndicator());
      case EstadoCarga.error:
        return Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(datos.mensajeError ?? 'Error', textAlign: TextAlign.center),
              SizedBox(height: 12),
              FilledButton(onPressed: datos.cargar, child: Text('Reintentar')),
            ],
          ),
        );
      case EstadoCarga.listo:
        final visibles = _filtrar(datos.productos);
        if (visibles.isEmpty) {
          return Center(child: Text('Sin resultados'));
        }
        return _cuadricula
            ? CuadriculaProductos(
                productos: visibles,
                favoritos: favoritos.ids,
                onFavorito: (p) => favoritos.alternar(p.id),
                onAgregar: _agregarAlCarrito,
                onAbrir: _abrirDetalle,
              )
            : ListaProductos(
                productos: visibles,
                favoritos: favoritos.ids,
                onFavorito: (p) => favoritos.alternar(p.id),
                onAgregar: _agregarAlCarrito,
                onAbrir: _abrirDetalle,
              );
    }
  }

  @override
  Widget build(BuildContext context) {
    final datos = context.watch<ProductosProvider>();
    final favoritos = context.watch<FavoritosProvider>();
    final enCarrito = context.watch<CarritoProvider>().cantidadTotal;

    return PlantillaCatalogo(
      titulo: 'Catalogo',
      acciones: [
        Center(child: Text('Favoritos: ${favoritos.cantidad}')),
        IconButton(
          onPressed: () => setState(() => _cuadricula = !_cuadricula),
          icon: Icon(_cuadricula ? Icons.view_list : Icons.grid_view),
        ),
        IconButton(onPressed: _abrirFormulario, icon: Icon(Icons.add)),
        IconButton(
          onPressed: _abrirCarrito,
          icon: Badge(
            label: Text('$enCarrito'),
            isLabelVisible: enCarrito > 0,
            child: Icon(Icons.shopping_cart_outlined),
          ),
        ),
      ],
      cuerpo: Column(
        children: [
          BarraBusqueda(onChanged: (t) => setState(() => _busqueda = t)),
          const SizedBox(height: 12),
          Expanded(
            child: _cuerpo(datos, favoritos),
          ),
        ],
      ),
    );
  }
}
