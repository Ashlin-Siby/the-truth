import 'package:flutter_test/flutter_test.dart';
import 'package:the_truth/main.dart';

void main() {
  testWidgets('App launches successfully', (WidgetTester tester) async {
    await tester.pumpWidget(const TheTruthApp());
    expect(find.text('The Truth'), findsOneWidget);
  });
}
