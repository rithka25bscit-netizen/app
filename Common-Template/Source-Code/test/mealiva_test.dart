import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:mealiva/services/auth_service.dart';
import 'package:mealiva/services/meal_service.dart';
import 'package:mealiva/services/notification_service.dart';
import 'package:mealiva/services/request_service.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  group('AuthService', () {
    test('registers, signs out, logs in, and updates profile', () async {
      final auth = AuthService();
      await auth.initialize();

      final user = await auth.register(
        fullName: 'Ananya Sharma',
        email: 'ananya@mealiva.app',
        password: 'password123',
        areaLabel: 'North Campus',
        primaryRole: 'Food Donor',
        dietaryPreferences: ['Veg'],
        allergenExclusions: ['Nuts'],
      );
      expect(auth.isAuthenticated, isTrue);
      expect(user.fullName, 'Ananya Sharma');

      await auth.signOut();
      expect(auth.isAuthenticated, isFalse);

      final loggedIn = await auth.login(
        email: 'ananya@mealiva.app',
        password: 'password123',
      );
      expect(loggedIn.id, user.id);

      final updated = await auth.updateProfile(
        fullName: 'Ananya S.',
        areaLabel: 'Block B',
        primaryRole: 'Community Member',
        dietaryPreferences: ['Veg', 'Gluten-Free'],
        allergenExclusions: ['Nuts'],
        themeMode: 'dark',
      );
      expect(updated.areaLabel, 'Block B');
      expect(updated.themeMode, 'dark');
    });
  });

  group('MealService & RequestService', () {
    test('posts meal, submits request, accepts, and restores on cancel', () async {
      final auth = AuthService();
      final meals = MealService();
      final requests = RequestService();
      final notifications = NotificationService();
      await Future.wait([
        auth.initialize(),
        meals.initialize(),
        requests.initialize(),
        notifications.initialize(),
      ]);

      final donor = await auth.register(
        fullName: 'Donor One',
        email: 'donor@mealiva.app',
        password: 'password123',
        areaLabel: 'North Campus',
        primaryRole: 'Food Donor',
      );

      final meal = await meals.addMeal(
        donorId: donor.id,
        donorName: donor.fullName,
        title: 'Veg Pulao',
        description: 'Freshly cooked',
        totalPortions: 2,
        dietaryTags: ['Veg'],
        allergens: [],
        preparedAtLabel: 'Just now',
        pickupByLabel: 'Today, 8:30 PM',
        areaLabel: 'North Campus',
        pickupInstructions: 'Apt 204',
      );
      expect(meal.remainingPortions, 2);

      final req = await requests.submitRequest(
        meal: meal,
        requester: donor,
        portionsRequested: 2,
        pickupNote: 'On my way',
      );
      expect(req.status, 'Pending');

      final accepted = await requests.acceptRequest(req.id, meals);
      expect(accepted, isTrue);
      final afterAccept = meals.allMeals.firstWhere((m) => m.id == meal.id);
      expect(afterAccept.remainingPortions, 0);
      expect(afterAccept.status, 'Claimed');

      await requests.cancelRequest(req.id, meals);
      final afterCancel = meals.allMeals.firstWhere((m) => m.id == meal.id);
      expect(afterCancel.remainingPortions, 2);
      expect(afterCancel.status, 'Available');

      await notifications.addNotification(
        title: 'Test',
        message: 'Notification recorded',
        type: 'new_meal',
      );
      expect(notifications.unreadCount, 1);
    });
  });
}
