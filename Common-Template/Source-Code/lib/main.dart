import 'package:flutter/material.dart';

import 'screens/login_page.dart';
import 'screens/register_page.dart';
import 'services/auth_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final authService = AuthService();
  await authService.initialize();
  runApp(MealivaApp(authService: authService));
}

class MealivaApp extends StatefulWidget {
  const MealivaApp({super.key, required this.authService});

  final AuthService authService;

  @override
  State<MealivaApp> createState() => _MealivaAppState();
}

class _MealivaAppState extends State<MealivaApp> {
  bool _showRegister = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mealiva',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF2E7D32),
        brightness: Brightness.light,
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF2E7D32),
        brightness: Brightness.dark,
      ),
      home: AnimatedBuilder(
        animation: widget.authService,
        builder: (context, _) {
          final user = widget.authService.currentUser;
          if (user == null) {
            if (_showRegister) {
              return RegisterPage(
                authService: widget.authService,
                onBackToLogin: () => setState(() => _showRegister = false),
              );
            }
            return LoginPage(
              authService: widget.authService,
              onGoToRegister: () => setState(() => _showRegister = true),
            );
          }
          return Scaffold(
            appBar: AppBar(
              title: const Text('Mealiva'),
              actions: [
                TextButton(
                  onPressed: widget.authService.signOut,
                  child: const Text('Sign Out'),
                ),
              ],
            ),
            body: Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Signed in as ${user.fullName}',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 8),
                    Text('${user.email} • ${user.areaLabel} (${user.primaryRole})'),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
