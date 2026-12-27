import 'package:clase_09/datos/datos.dart';
import 'package:clase_09/providers/providers.dart';
import 'package:clase_09/ui/pages/pages.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, this.repositorio});

  final ProductosRepositorio? repositorio;

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ProductosProvider(repositorio ?? ProductosRepositorio()) ..cargar()),
        ChangeNotifierProvider(create: (_) => FavoritosProvider()),
        ChangeNotifierProvider(create: (_) => CarritoProvider())
      ],
      child: MaterialApp(
        title: 'Clase 09',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: .fromSeed(seedColor: Colors.teal),
        ),
        home: CatalogoPage(),
      ),
    );
  }
}
