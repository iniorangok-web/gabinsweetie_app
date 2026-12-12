
import 'package:flutter_test/flutter_test.dart';
import 'package:gabinsweetie_app/main.dart';

void main() {
  testWidgets('Gabin Sweetie app can be created', (WidgetTester tester) async {
    await tester.pumpWidget(const GabinSweetieApp());

    expect(find.byType(GabinSweetieApp), findsOneWidget);
  });
}
