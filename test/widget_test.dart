import 'package:flutter_test/flutter_test.dart';
import 'package:talent_excel/main.dart';

void main() {
  testWidgets('Splash screen smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const TalentExcelApp());

    // Verify that TalentExcel text is shown.
    expect(find.text('TalentExcel'), findsOneWidget);
    expect(find.text('Get Started'), findsOneWidget);
  });
}
