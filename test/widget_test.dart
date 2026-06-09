import 'package:flutter_test/flutter_test.dart';
import 'package:isla_explore/app.dart';

void main() {
  testWidgets('IslaExplore app renders without error', (WidgetTester tester) async {
    await tester.pumpWidget(const IslaExploreApp());
    expect(find.byType(IslaExploreApp), findsOneWidget);
  });
}
