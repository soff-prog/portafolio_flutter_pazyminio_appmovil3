
import 'package:flutter_test/flutter_test.dart';
import 'package:prueba_pazyminio/main.dart';

void main() {
  testWidgets('La aplicación inicia correctamente', (WidgetTester tester) async {
    await tester.pumpWidget(const MiAplicacion());

    expect(find.text('Inicio'), findsOneWidget);
  });
}
