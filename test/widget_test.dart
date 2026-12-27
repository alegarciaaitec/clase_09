import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:clase_09/main.dart';

void main() {
  testWidgets('agregar un producto actualiza el contador del carrito', (tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Teclado'), findsOneWidget);
    expect(find.text('1'), findsNothing);

    await tester.tap(find.byIcon(Icons.add_shopping_cart).first);
    await tester.pump();

    expect(find.text('1'), findsOneWidget);
  });
}
