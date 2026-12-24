import 'package:flutter/material.dart';

import 'screens/login_page.dart';
import 'screens/profile_page.dart';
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

  ThemeMode _resolveThemeMode(String? mode) {
    switch (mode) {
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
      default:
        return ThemeMode.system;
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: widget.authService,
      builder: (context, _) {
        final user = widget.authService.currentUser;
        return MaterialApp(
          title: 'Mealiva',
          debugShowCheckedModeBanner: false,
          themeMode: _resolveThemeMode(user?.themeMode),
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
          home: user == null
              ? (_showRegister
                  ? RegisterPage(
                      authService: widget.authService,
                      onBackToLogin: () => setState(() => _showRegister = false),
                    )
                  : LoginPage(
                      authService: widget.authService,
                      onGoToRegister: () => setState(() => _showRegister = true),
                    ))
              : ProfilePage(
                  authService: widget.authService,
                  user: user,
                ),
        );
      },
    );
  }
}
