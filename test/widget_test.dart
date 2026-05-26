import 'package:flutter_test/flutter_test.dart';
import 'package:smartscan_ai/main.dart';

void main() {
  testWidgets('App launches with splash screen', (WidgetTester tester) async {
    await tester.pumpWidget(const SmartScanApp());
    expect(find.text('SmartScan AI'), findsOneWidget);
  });
}
