import 'package:flutter_test/flutter_test.dart';
import 'package:appefivon/main.dart';

void main() {
  testWidgets('App loads', (WidgetTester tester) async {
    await tester.pumpWidget(const AppEfivon(hasCompletedOnboarding: false));
    expect(find.text('AppEfivon'), findsOneWidget);
  });
}
