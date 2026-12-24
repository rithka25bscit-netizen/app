import 'package:flutter/material.dart';

import 'screens/home_dashboard_page.dart';
import 'screens/login_page.dart';
import 'screens/profile_page.dart';
import 'screens/register_page.dart';
import 'screens/requests_page.dart';
import 'screens/share_meal_page.dart';
import 'services/auth_service.dart';
import 'services/meal_service.dart';
import 'services/notification_service.dart';
import 'services/request_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final authService = AuthService();
  final mealService = MealService();
  final requestService = RequestService();
  final notificationService = NotificationService();
  await Future.wait([
    authService.initialize(),
    mealService.initialize(),
    requestService.initialize(),
    notificationService.initialize(),
  ]);
  runApp(MealivaApp(
    authService: authService,
    mealService: mealService,
    requestService: requestService,
    notificationService: notificationService,
  ));
}

class MealivaApp extends StatefulWidget {
  const MealivaApp({
    super.key,
    required this.authService,
    required this.mealService,
    required this.requestService,
    required this.notificationService,
  });

  final AuthService authService;
  final MealService mealService;
  final RequestService requestService;
  final NotificationService notificationService;

  @override
  State<MealivaApp> createState() => _MealivaAppState();
}

class _MealivaAppState extends State<MealivaApp> {
  bool _showRegister = false;
  int _selectedTab = 0;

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
              : Scaffold(
                  body: IndexedStack(
                    index: _selectedTab,
                    children: [
                      HomeDashboardPage(
                        user: user,
                        mealService: widget.mealService,
                        requestService: widget.requestService,
                        notificationService: widget.notificationService,
                      ),
                      ShareMealPage(
                        user: user,
                        mealService: widget.mealService,
                        notificationService: widget.notificationService,
                      ),
                      RequestsPage(
                        user: user,
                        mealService: widget.mealService,
                        requestService: widget.requestService,
                        notificationService: widget.notificationService,
                      ),
                      ProfilePage(
                        authService: widget.authService,
                        user: user,
                      ),
                    ],
                  ),
                  bottomNavigationBar: NavigationBar(
                    selectedIndex: _selectedTab,
                    onDestinationSelected: (idx) =>
                        setState(() => _selectedTab = idx),
                    destinations: const [
                      NavigationDestination(
                        icon: Icon(Icons.explore_outlined),
                        selectedIcon: Icon(Icons.explore),
                        label: 'Discover',
                      ),
                      NavigationDestination(
                        icon: Icon(Icons.add_circle_outline),
                        selectedIcon: Icon(Icons.add_circle),
                        label: 'Share',
                      ),
                      NavigationDestination(
                        icon: Icon(Icons.inbox_outlined),
                        selectedIcon: Icon(Icons.inbox),
                        label: 'Requests',
                      ),
                      NavigationDestination(
                        icon: Icon(Icons.person_outline),
                        selectedIcon: Icon(Icons.person),
                        label: 'Profile',
                      ),
                    ],
                  ),
                ),
        );
      },
    );
  }
}
