import 'package:flutter_test/flutter_test.dart';
import 'package:fbla_connect_app/main.dart';
import 'package:fbla_connect_app/services/mock_api_service.dart';

void main() {
  testWidgets('App launches smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(FblaConnectApp(api: MockApiService()));
    await tester.pump();
    expect(find.byType(FblaConnectApp), findsOneWidget);
  });
}
