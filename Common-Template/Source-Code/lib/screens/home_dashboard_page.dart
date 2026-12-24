import 'package:flutter/material.dart';

import '../models/meal_listing.dart';
import '../models/user_profile.dart';
import '../services/meal_service.dart';
import '../services/notification_service.dart';
import '../services/request_service.dart';
import 'meal_detail_page.dart';
import 'notifications_page.dart';

/// Main dashboard displaying available meals and key community highlights.
class HomeDashboardPage extends StatefulWidget {
  const HomeDashboardPage({
    super.key,
    required this.user,
    required this.mealService,
    required this.requestService,
    required this.notificationService,
  });

  final UserProfile user;
  final MealService mealService;
  final RequestService requestService;
  final NotificationService notificationService;

  @override
  State<HomeDashboardPage> createState() => _HomeDashboardPageState();
}

class _HomeDashboardPageState extends State<HomeDashboardPage> {
  static const _filters = ['All', 'Veg', 'Vegan', 'Gluten-Free', 'Allergen-Safe'];

  final _searchController = TextEditingController();
  String _selectedFilter = 'All';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AnimatedBuilder(
      animation: widget.mealService,
      builder: (context, _) {
        final meals = widget.mealService.filterMeals(
          query: _searchController.text,
          selectedFilter: _selectedFilter,
          userAllergenExclusions: widget.user.allergenExclusions,
        );
        final availableCount = widget.mealService.availableMeals.length;
        final totalPortions = widget.mealService.totalAvailablePortions;

        return Scaffold(
          appBar: AppBar(
            title: const Text('Mealiva'),
            actions: [
              AnimatedBuilder(
                animation: widget.notificationService,
                builder: (context, _) {
                  final unread = widget.notificationService.unreadCount;
                  return IconButton(
                    onPressed: () => Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => NotificationsPage(
                          notificationService: widget.notificationService,
                        ),
                      ),
                    ),
                    icon: Badge(
                      isLabelVisible: unread > 0,
                      label: Text('$unread'),
                      child: const Icon(Icons.notifications_outlined),
                    ),
                    tooltip: 'Notifications',
                  );
                },
              ),
              Padding(
                padding: const EdgeInsets.only(right: 12),
                child: Chip(
                  avatar: const Icon(Icons.location_on_outlined, size: 16),
                  label: Text(widget.user.areaLabel),
                ),
              ),
            ],
          ),
          body: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 720),
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  Card(
                    elevation: 0,
                    color: theme.colorScheme.primaryContainer,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Hello, ${widget.user.fullName}',
                            style: theme.textTheme.titleLarge?.copyWith(
                              color: theme.colorScheme.onPrimaryContainer,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '$availableCount meals available • $totalPortions total portions nearby',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: theme.colorScheme.onPrimaryContainer,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  TextField(
                    controller: _searchController,
                    onChanged: (_) => setState(() {}),
                    decoration: InputDecoration(
                      hintText: 'Search dish, ingredient, or area...',
                      prefixIcon: const Icon(Icons.search),
                      suffixIcon: _searchController.text.isNotEmpty
                          ? IconButton(
                              onPressed: () {
                                _searchController.clear();
                                setState(() {});
                              },
                              icon: const Icon(Icons.clear),
                            )
                          : null,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: _filters.map((filter) {
                        return Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: ChoiceChip(
                            label: Text(filter),
                            selected: _selectedFilter == filter,
                            onSelected: (_) =>
                                setState(() => _selectedFilter = filter),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                  const SizedBox(height: 14),
                  if (meals.isEmpty)
                    Card(
                      elevation: 0,
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          children: [
                            const Text('No available meals match your filters.'),
                            const SizedBox(height: 8),
                            TextButton(
                              onPressed: () {
                                _searchController.clear();
                                setState(() => _selectedFilter = 'All');
                              },
                              child: const Text('Clear Filters'),
                            ),
                          ],
                        ),
                      ),
                    )
                  else
                    ...meals.map(
                      (meal) => _MealCard(
                        meal: meal,
                        onTap: () => Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => MealDetailPage(
                              meal: meal,
                              user: widget.user,
                              requestService: widget.requestService,
                              notificationService: widget.notificationService,
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _MealCard extends StatelessWidget {
  const _MealCard({required this.meal, required this.onTap});

  final MealListing meal;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: theme.colorScheme.outlineVariant),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    meal.title,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                Chip(
                  label: Text('${meal.remainingPortions} left'),
                  backgroundColor: theme.colorScheme.primaryContainer,
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              '${meal.areaLabel} • Pickup by ${meal.pickupByLabel} • Prepared ${meal.preparedAtLabel}',
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 8),
            Text(meal.description, style: theme.textTheme.bodyMedium),
            const SizedBox(height: 10),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                ...meal.dietaryTags.map(
                  (tag) => Chip(
                    label: Text(tag),
                    visualDensity: VisualDensity.compact,
                  ),
                ),
                Chip(
                  label: Text(
                    meal.allergens.isEmpty
                        ? 'No listed allergens'
                        : 'Allergens: ${meal.allergens.join(', ')}',
                  ),
                  backgroundColor: meal.allergens.isEmpty
                      ? null
                      : theme.colorScheme.errorContainer,
                  visualDensity: VisualDensity.compact,
                ),
              ],
            ),
          ],
        ),
      ),
      ),
    );
  }
}
