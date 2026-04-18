import 'package:flutter_test/flutter_test.dart';
import 'package:learnsphere/main.dart';


void main() {
  testWidgets('EcoTrack app smoke test', (WidgetTester tester) async {
    // Build EcoTrackApp and trigger a frame.
    await tester.pumpWidget(const EcoTrackApp());
    await tester.pump();
    // App should launch without errors
    expect(find.byType(EcoTrackApp), findsOneWidget);
  });
}
