import 'package:flutter_test/flutter_test.dart';
import 'package:page_adham/main.dart';

void main() {
  testWidgets('Portfolio app renders hero', (WidgetTester tester) async {
    await tester.pumpWidget(const PortfolioApp());
    await tester.pump();

    expect(find.text('Adham Alashi'), findsOneWidget);
  });
}
