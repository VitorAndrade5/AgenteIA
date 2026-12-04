import 'package:flutter_test/flutter_test.dart';
import 'package:files/main.dart';

void main() {
  testWidgets('Design System Smoke Test', (WidgetTester tester) async {
    await tester.pumpWidget(const DesignSystemSampleApp());
    expect(find.text('CampusNav • Design System'), findsOneWidget);
  });
}
