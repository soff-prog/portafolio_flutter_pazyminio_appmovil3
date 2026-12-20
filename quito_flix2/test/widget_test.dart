
import 'package:flutter_test/flutter_test.dart';
import 'package:quito_flix2/app.dart';

void main() {
  testWidgets('QuitoFlix inicia correctamente', (WidgetTester tester) async {
    await tester.pumpWidget(const QuitoFlixApp());

    expect(find.text('¡Bienvenido a QuitoFlix!'), findsOneWidget);
  });
}
