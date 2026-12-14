import 'package:material_ui/material_ui.dart';

import 'api.dart';
import 'screens/home_screen.dart';
import 'screens/login_screen.dart';

void main() => runApp(ApnaCareApp(api: ApiClient()));

class ApnaCareApp extends StatelessWidget {
  const ApnaCareApp({super.key, required this.api});
  final ApiClient api;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ApnaCare',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: const Color(0xFF0E8A7E), useMaterial3: true),
      home: _Startup(api: api),
    );
  }
}

class _Startup extends StatelessWidget {
  const _Startup({required this.api});
  final ApiClient api;

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<String?>(
      future: api.token,
      builder: (context, snap) {
        if (snap.connectionState != ConnectionState.done) {
          return const Scaffold(body: Center(child: CircularProgressIndicator()));
        }
        return snap.data == null ? LoginScreen(api: api) : HomeScreen(api: api);
      },
    );
  }
}
