import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/meal_listing.dart';

/// Manages available meal listings and discovery filtering.
class MealService extends ChangeNotifier {
  static const _mealsKey = 'mealiva_meals_v1';

  List<MealListing> _meals = [];

  List<MealListing> get allMeals => List.unmodifiable(_meals);

  List<MealListing> get availableMeals =>
      _meals.where((m) => m.isAvailable).toList();

  int get totalAvailablePortions =>
      availableMeals.fold(0, (sum, m) => sum + m.remainingPortions);

  Future<void> initialize() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_mealsKey);
    if (raw != null && raw.isNotEmpty) {
      _meals = MealListing.decodeList(raw);
    } else {
      _meals = _seedMeals();
      await prefs.setString(_mealsKey, MealListing.encodeList(_meals));
    }
    notifyListeners();
  }

  /// Publishes a new meal listing and persists it locally.
  Future<MealListing> addMeal({
    required String donorId,
    required String donorName,
    required String title,
    required String description,
    required int totalPortions,
    required List<String> dietaryTags,
    required List<String> allergens,
    required String preparedAtLabel,
    required String pickupByLabel,
    required String areaLabel,
    required String pickupInstructions,
  }) async {
    final meal = MealListing(
      id: 'meal_${DateTime.now().microsecondsSinceEpoch}',
      donorId: donorId,
      donorName: donorName,
      title: title.trim(),
      description: description.trim().isEmpty
          ? 'Fresh home-cooked meal ready for pickup.'
          : description.trim(),
      totalPortions: totalPortions,
      remainingPortions: totalPortions,
      dietaryTags: List<String>.unmodifiable(dietaryTags),
      allergens: List<String>.unmodifiable(allergens),
      preparedAtLabel: preparedAtLabel,
      pickupByLabel: pickupByLabel,
      areaLabel: areaLabel.trim(),
      pickupInstructions: pickupInstructions.trim().isEmpty
          ? 'Contact donor upon arrival.'
          : pickupInstructions.trim(),
      status: 'Available',
    );
    _meals = [meal, ..._meals];
    await _persist();
    notifyListeners();
    return meal;
  }

  /// Updates the availability status of a meal listing.
  Future<void> updateMealStatus(String mealId, String status) async {
    _meals = [
      for (final m in _meals)
        if (m.id == mealId)
          MealListing(
            id: m.id,
            donorId: m.donorId,
            donorName: m.donorName,
            title: m.title,
            description: m.description,
            totalPortions: m.totalPortions,
            remainingPortions: status == 'Claimed' ? 0 : m.remainingPortions,
            dietaryTags: m.dietaryTags,
            allergens: m.allergens,
            preparedAtLabel: m.preparedAtLabel,
            pickupByLabel: m.pickupByLabel,
            areaLabel: m.areaLabel,
            pickupInstructions: m.pickupInstructions,
            status: status,
          )
        else
          m,
    ];
    await _persist();
    notifyListeners();
  }

  Future<void> _persist() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_mealsKey, MealListing.encodeList(_meals));
  }

  /// Atomically decrements remaining portions when a request is accepted.
  Future<bool> decrementPortions(String mealId, int count) async {
    var updated = false;
    _meals = [
      for (final m in _meals)
        if (m.id == mealId && m.remainingPortions >= count) ...[
          (() {
            updated = true;
            final nextRemaining = m.remainingPortions - count;
            return MealListing(
              id: m.id,
              donorId: m.donorId,
              donorName: m.donorName,
              title: m.title,
              description: m.description,
              totalPortions: m.totalPortions,
              remainingPortions: nextRemaining,
              dietaryTags: m.dietaryTags,
              allergens: m.allergens,
              preparedAtLabel: m.preparedAtLabel,
              pickupByLabel: m.pickupByLabel,
              areaLabel: m.areaLabel,
              pickupInstructions: m.pickupInstructions,
              status: nextRemaining == 0 ? 'Claimed' : m.status,
            );
          })(),
        ] else
          m,
    ];
    if (!updated) return false;
    await _persist();
    notifyListeners();
    return true;
  }

  /// Restores portions when an Accepted request is cancelled.
  Future<void> restorePortions(String mealId, int count) async {
    _meals = [
      for (final m in _meals)
        if (m.id == mealId)
          MealListing(
            id: m.id,
            donorId: m.donorId,
            donorName: m.donorName,
            title: m.title,
            description: m.description,
            totalPortions: m.totalPortions,
            remainingPortions: (m.remainingPortions + count)
                .clamp(0, m.totalPortions),
            dietaryTags: m.dietaryTags,
            allergens: m.allergens,
            preparedAtLabel: m.preparedAtLabel,
            pickupByLabel: m.pickupByLabel,
            areaLabel: m.areaLabel,
            pickupInstructions: m.pickupInstructions,
            status: m.status == 'Claimed' ? 'Available' : m.status,
          )
        else
          m,
    ];
    await _persist();
    notifyListeners();
  }

  List<MealListing> filterMeals({
    required String query,
    required String selectedFilter,
    required List<String> userAllergenExclusions,
  }) {
    final q = query.trim().toLowerCase();
    return availableMeals.where((m) {
      if (q.isNotEmpty) {
        final haystack = '${m.title} ${m.description} ${m.areaLabel} ${m.donorName}'.toLowerCase();
        if (!haystack.contains(q)) return false;
      }
      if (selectedFilter == 'Allergen-Safe') {
        final hasConflict =
            m.allergens.any((a) => userAllergenExclusions.contains(a));
        if (hasConflict) return false;
      } else if (selectedFilter != 'All' &&
          !m.dietaryTags.contains(selectedFilter)) {
        return false;
      }
      return true;
    }).toList();
  }

  static List<MealListing> _seedMeals() => const [
        MealListing(
          id: 'meal_1',
          donorId: 'seed_ananya',
          donorName: 'Ananya Sharma',
          title: 'Vegetable Pulao & Raita',
          description:
              'Freshly cooked basmati rice with peas, carrots, and mild whole spices.',
          totalPortions: 3,
          remainingPortions: 2,
          dietaryTags: ['Veg', 'Gluten-Free'],
          allergens: ['Dairy'],
          preparedAtLabel: '45 mins ago',
          pickupByLabel: 'Today, 8:30 PM',
          areaLabel: 'North Campus',
          pickupInstructions: 'Block B, Apt 204 — ring bell on arrival.',
        ),
        MealListing(
          id: 'meal_2',
          donorId: 'seed_meera',
          donorName: 'Meera Nair',
          title: 'Chickpea Spinach Curry',
          description:
              'High-protein home-style chana palak prepared with olive oil and ginger.',
          totalPortions: 3,
          remainingPortions: 3,
          dietaryTags: ['Veg', 'Vegan', 'Gluten-Free', 'High-Protein'],
          allergens: [],
          preparedAtLabel: '30 mins ago',
          pickupByLabel: 'Today, 9:15 PM',
          areaLabel: 'Maple Residency',
          pickupInstructions: 'Gate 2 lobby shelf between 7:30 PM and 9:15 PM.',
        ),
        MealListing(
          id: 'meal_3',
          donorId: 'seed_karthik',
          donorName: 'Karthik Rao',
          title: 'Peanut Noodle Stir-Fry',
          description:
              'Sesame soy noodles tossed with bell peppers and roasted peanuts.',
          totalPortions: 2,
          remainingPortions: 1,
          dietaryTags: ['Veg', 'Vegan'],
          allergens: ['Nuts', 'Gluten', 'Soy'],
          preparedAtLabel: '1 hour ago',
          pickupByLabel: 'Today, 8:00 PM',
          areaLabel: 'Hostel Wing C',
          pickupInstructions: 'Ground floor common room desk.',
        ),
      ];
}
