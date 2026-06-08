import 'package:exemple_camera/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('shows image picker actions', (tester) async {
    await tester.pumpWidget(const CameraExampleApp());

    expect(find.text('Selecció i captura d\'imatges'), findsOneWidget);

    await tester.scrollUntilVisible(find.text('Selecciona de la galeria'), 300);

    expect(find.text('Selecciona de la galeria'), findsOneWidget);
    expect(find.text('Fes una foto'), findsOneWidget);
  });
}
