import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lesson_07_state_counter/main.dart';

void main() {
  testWidgets('the counter only changes the screen through setState',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('0'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();
    expect(find.text('1'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();
    expect(find.text('2'), findsOneWidget);

    // dispose the tree so the periodic timer is cancelled
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('the favorite button flips its icon and its label',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.byIcon(Icons.favorite_border), findsOneWidget);

    await tester.tap(find.byIcon(Icons.favorite_border));
    await tester.pump();

    expect(find.byIcon(Icons.favorite), findsOneWidget);
    expect(find.text('متضافة للمفضلة'), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('the loading state goes back to the content after the await',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.text('هات البيانات'));
    await tester.pump();
    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    await tester.pump(const Duration(seconds: 2));
    expect(find.text('البيانات وصلت ✓'), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
  });
}
