import 'package:flutter_test/flutter_test.dart';
import 'package:ppm_sesi5/main.dart';

void main() {
  testWidgets('NusaEvent Hub renders seminar tab', (WidgetTester tester) async {
    await tester.pumpWidget(const NusaEventHubApp());
    expect(find.text('NusaEvent Hub'), findsOneWidget);
  });
}