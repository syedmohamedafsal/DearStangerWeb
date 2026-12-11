import 'package:flutter_test/flutter_test.dart';
import 'package:dear_stranger_web/main.dart';

void main() {
  testWidgets('Dear Stranger website renders homepage, why, features, and about sections',
      (WidgetTester tester) async {
    await tester.pumpWidget(const DearStrangerWebsite());
    await tester.pump(const Duration(milliseconds: 950));

    expect(find.text('Dear Stranger'), findsWidgets);
    expect(find.text('Why Dear Stranger?'), findsOneWidget);
    expect(find.text('Inside Your Slam Book'), findsOneWidget);
    expect(find.text('About Dear Stranger'), findsOneWidget);
  });
}
