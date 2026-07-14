import 'package:flutter_test/flutter_test.dart';
import 'package:hospedale_provider_app/core/utils/logger.dart';

void main() {
  setUpAll(initTalker);

  testWidgets('Sanity check', (WidgetTester tester) async {
    // Just a simple test to ensure the test environment is working
    expect(true, isTrue);
  });
}
