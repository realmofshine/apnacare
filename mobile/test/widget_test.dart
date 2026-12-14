import 'package:apnacare/api.dart';
import 'package:apnacare/screens/login_screen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('login screen validates empty input', (tester) async {
    await tester.pumpWidget(MaterialApp(home: LoginScreen(api: ApiClient())));
    expect(find.text('Sign in to continue'), findsOneWidget);
    await tester.tap(find.widgetWithText(FilledButton, 'Sign in'));
    await tester.pump();
    expect(find.text('Enter a valid email'), findsOneWidget);
  });
}
