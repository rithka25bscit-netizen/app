import 'package:flutter/material.dart';

import '../models/user_profile.dart';
import '../services/meal_service.dart';
import '../services/notification_service.dart';

/// Page allowing users to post new meals and manage their posted listings.
class ShareMealPage extends StatefulWidget {
  const ShareMealPage({
    super.key,
    required this.user,
    required this.mealService,
    required this.notificationService,
  });

  final UserProfile user;
  final MealService mealService;
  final NotificationService notificationService;

  @override
  State<ShareMealPage> createState() => _ShareMealPageState();
}

class _ShareMealPageState extends State<ShareMealPage> {
  static const _dietOptions = ['Veg', 'Vegan', 'Halal', 'Gluten-Free', 'High-Protein'];
  static const _allergenOptions = ['Nuts', 'Dairy', 'Gluten', 'Soy'];
  static const _preparedOptions = ['Just now', '30 mins ago', '1 hour ago'];
  static const _pickupOptions = [
    'Today, 8:30 PM',
    'Today, 9:30 PM',
    'Tomorrow, 12:30 PM',
  ];

  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descController = TextEditingController();
  late final TextEditingController _areaController;
  final _instructionsController = TextEditingController();

  int _portions = 2;
  String _preparedAt = 'Just now';
  String _pickupBy = 'Today, 8:30 PM';
  final Set<String> _selectedDiets = {'Veg'};
  final Set<String> _selectedAllergens = {};
  bool _showMine = false;
  bool _submitting = false;

  @override
  void initState() {
    super.initState();
    _areaController = TextEditingController(text: widget.user.areaLabel);
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descController.dispose();
    _areaController.dispose();
    _instructionsController.dispose();
    super.dispose();
  }

  Future<void> _publish() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _submitting = true);

    final meal = await widget.mealService.addMeal(
      donorId: widget.user.id,
      donorName: widget.user.fullName,
      title: _titleController.text,
      description: _descController.text,
      totalPortions: _portions,
      dietaryTags: _selectedDiets.toList(),
      allergens: _selectedAllergens.toList(),
      preparedAtLabel: _preparedAt,
      pickupByLabel: _pickupBy,
      areaLabel: _areaController.text,
      pickupInstructions: _instructionsController.text,
    );

    await widget.notificationService.addNotification(
      title: 'New Meal Shared: ${meal.title}',
      message:
          '${meal.totalPortions} portion(s) available in ${meal.areaLabel} (pickup by ${meal.pickupByLabel}).',
      type: 'new_meal',
    );

    if (!mounted) return;
    _titleController.clear();
    _descController.clear();
    _instructionsController.clear();
    setState(() {
      _portions = 2;
      _submitting = false;
      _showMine = true;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Published "${meal.title}" (${meal.totalPortions} portions).')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Share Meal')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                child: SegmentedButton<bool>(
                  segments: const [
                    ButtonSegment(value: false, label: Text('Post Meal')),
                    ButtonSegment(value: true, label: Text('My Posts')),
                  ],
                  selected: {_showMine},
                  onSelectionChanged: (val) =>
                      setState(() => _showMine = val.first),
                ),
              ),
              Expanded(
                child: _showMine
                    ? _buildMyPosts(theme)
                    : _buildPostForm(theme),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPostForm(ThemeData theme) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextFormField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: 'Food / Dish Name',
                hintText: 'e.g., Homemade Dal & Jeera Rice',
                border: OutlineInputBorder(),
              ),
              validator: (v) => v == null || v.trim().isEmpty
                  ? 'Enter the food name.'
                  : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _descController,
              maxLines: 2,
              decoration: const InputDecoration(
                labelText: 'Description / Ingredients',
                hintText: 'Freshly cooked lentil curry with cumin rice...',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Quantity (Portions)', style: theme.textTheme.labelLarge),
                Row(
                  children: [
                    IconButton.outlined(
                      onPressed: _portions > 1
                          ? () => setState(() => _portions--)
                          : null,
                      icon: const Icon(Icons.remove),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Text(
                        '$_portions',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    IconButton.outlined(
                      onPressed: _portions < 12
                          ? () => setState(() => _portions++)
                          : null,
                      icon: const Icon(Icons.add),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text('Dietary Tags', style: theme.textTheme.labelLarge),
            const SizedBox(height: 6),
            Wrap(
              spacing: 8,
              children: _dietOptions.map((diet) {
                return FilterChip(
                  label: Text(diet),
                  selected: _selectedDiets.contains(diet),
                  onSelected: (val) => setState(() {
                    val ? _selectedDiets.add(diet) : _selectedDiets.remove(diet);
                  }),
                );
              }).toList(),
            ),
            const SizedBox(height: 12),
            Text('Allergens Present', style: theme.textTheme.labelLarge),
            const SizedBox(height: 6),
            Wrap(
              spacing: 8,
              children: _allergenOptions.map((allergen) {
                return FilterChip(
                  label: Text(allergen),
                  selected: _selectedAllergens.contains(allergen),
                  onSelected: (val) => setState(() {
                    val
                        ? _selectedAllergens.add(allergen)
                        : _selectedAllergens.remove(allergen);
                  }),
                );
              }).toList(),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField<String>(
                    value: _preparedAt,
                    decoration: const InputDecoration(
                      labelText: 'Prepared',
                      border: OutlineInputBorder(),
                    ),
                    items: _preparedOptions
                        .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                        .toList(),
                    onChanged: (v) {
                      if (v != null) setState(() => _preparedAt = v);
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: DropdownButtonFormField<String>(
                    value: _pickupBy,
                    decoration: const InputDecoration(
                      labelText: 'Availability / Pickup By',
                      border: OutlineInputBorder(),
                    ),
                    items: _pickupOptions
                        .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                        .toList(),
                    onChanged: (v) {
                      if (v != null) setState(() => _pickupBy = v);
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _areaController,
              decoration: const InputDecoration(
                labelText: 'Location / Public Area',
                border: OutlineInputBorder(),
              ),
              validator: (v) => v == null || v.trim().isEmpty
                  ? 'Enter a general pickup area.'
                  : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _instructionsController,
              decoration: const InputDecoration(
                labelText: 'Private Pickup Instructions (hidden until Accepted)',
                hintText: 'e.g., Block B, Apt 204 — call on arrival',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            FilledButton(
              onPressed: _submitting ? null : _publish,
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(48),
              ),
              child: const Text('Publish Meal'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMyPosts(ThemeData theme) {
    return AnimatedBuilder(
      animation: widget.mealService,
      builder: (context, _) {
        final mine = widget.mealService.allMeals
            .where((m) => m.donorId == widget.user.id)
            .toList();
        if (mine.isEmpty) {
          return const Center(
            child: Padding(
              padding: EdgeInsets.all(24),
              child: Text('You have not posted any meals yet.'),
            ),
          );
        }
        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: mine.length,
          itemBuilder: (context, idx) {
            final m = mine[idx];
            return Card(
              elevation: 0,
              margin: const EdgeInsets.only(bottom: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: BorderSide(color: theme.colorScheme.outlineVariant),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            m.title,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        Chip(label: Text(m.status)),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${m.remainingPortions} of ${m.totalPortions} portions left • ${m.areaLabel} • ${m.pickupByLabel}',
                      style: theme.textTheme.bodySmall,
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      children: [
                        if (m.status == 'Available')
                          OutlinedButton(
                            onPressed: () =>
                                widget.mealService.updateMealStatus(m.id, 'Paused'),
                            child: const Text('Pause'),
                          ),
                        if (m.status == 'Paused')
                          FilledButton.tonal(
                            onPressed: () => widget.mealService
                                .updateMealStatus(m.id, 'Available'),
                            child: const Text('Resume'),
                          ),
                        if (m.status != 'Claimed')
                          TextButton(
                            onPressed: () => widget.mealService
                                .updateMealStatus(m.id, 'Claimed'),
                            child: const Text('Close'),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
