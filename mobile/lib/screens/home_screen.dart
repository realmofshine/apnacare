import 'package:material_ui/material_ui.dart';

import '../api.dart';
import 'login_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.api});
  final ApiClient api;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late Future<Map<String, dynamic>> _me = widget.api.me();

  Future<void> _logout() async {
    await widget.api.logout();
    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => LoginScreen(api: widget.api)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ApnaCare'),
        actions: [IconButton(onPressed: _logout, icon: const Icon(Icons.logout), tooltip: 'Sign out')],
      ),
      body: FutureBuilder<Map<String, dynamic>>(
        future: _me,
        builder: (context, snap) {
          if (snap.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snap.hasError) {
            return Center(
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                Text(snap.error.toString()),
                TextButton(
                  onPressed: () => setState(() => _me = widget.api.me()),
                  child: const Text('Retry'),
                ),
                TextButton(onPressed: _logout, child: const Text('Sign in again')),
              ]),
            );
          }
          final user = snap.data!;
          return Padding(
            padding: const EdgeInsets.all(24),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Hello, ${user['fullName']}', style: Theme.of(context).textTheme.headlineSmall),
              const SizedBox(height: 4),
              Text(user['email'] as String),
            ]),
          );
        },
      ),
    );
  }
}
