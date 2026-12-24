import 'package:flutter/material.dart';

import '../models/meal_listing.dart';
import '../models/user_profile.dart';
import '../services/notification_service.dart';
import '../services/request_service.dart';

/// Displays complete information about a shared meal, safety details, and request controls.
class MealDetailPage extends StatefulWidget {
  const MealDetailPage({
    super.key,
    required this.meal,
    required this.user,
    required this.requestService,
    required this.notificationService,
  });

  final MealListing meal;
  final UserProfile user;
  final RequestService requestService;
  final NotificationService notificationService;

  @override
  State<MealDetailPage> createState() => _MealDetailPageState();
}

class _MealDetailPageState extends State<MealDetailPage> {
  final _noteController = TextEditingController();
  int _requestedPortions = 1;

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final meal = widget.meal;
    final isOwn = meal.donorId == widget.user.id;
    final alreadyRequested =
        widget.requestService.hasActiveRequest(meal.id, widget.user.id);
    final hasAcceptedRequest = widget.requestService.outgoingFor(widget.user.id).any(
          (r) => r.mealId == meal.id && r.status == 'Accepted',
        );
    final progress = meal.totalPortions > 0
        ? meal.remainingPortions / meal.totalPortions
        : 0.0;

    return Scaffold(
      appBar: AppBar(title: const Text('Meal Details')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Card(
                elevation: 0,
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
                        children: [
                          Expanded(
                            child: Text(
                              meal.title,
                              style: theme.textTheme.headlineSmall?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          Chip(
                            label: Text(meal.status),
                            backgroundColor: meal.isAvailable
                                ? theme.colorScheme.primaryContainer
                                : theme.colorScheme.surfaceContainerHighest,
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Shared by ${meal.donorName} • ${meal.areaLabel}',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 12),
                      LinearProgressIndicator(
                        value: progress,
                        minHeight: 8,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        '${meal.remainingPortions} of ${meal.totalPortions} portions remaining',
                        style: theme.textTheme.bodySmall?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const Divider(height: 24),
                      _InfoRow(label: 'Prepared', value: meal.preparedAtLabel),
                      const SizedBox(height: 6),
                      _InfoRow(label: 'Pickup By', value: meal.pickupByLabel),
                      const SizedBox(height: 6),
                      _InfoRow(label: 'Public Area', value: meal.areaLabel),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Card(
                elevation: 0,
                color: meal.allergens.isEmpty
                    ? theme.colorScheme.surfaceContainerHighest
                    : theme.colorScheme.errorContainer,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Dietary & Allergen Safety',
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 8),
                      if (meal.dietaryTags.isNotEmpty)
                        Wrap(
                          spacing: 6,
                          runSpacing: 6,
                          children: meal.dietaryTags
                              .map((t) => Chip(
                                    label: Text(t),
                                    visualDensity: VisualDensity.compact,
                                  ))
                              .toList(),
                        )
                      else
                        const Text('Dietary Tags: General'),
                      const SizedBox(height: 8),
                      Text(
                        'Allergens: ${meal.allergens.isEmpty ? "None listed" : meal.allergens.join(", ")}',
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Card(
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: BorderSide(color: theme.colorScheme.outlineVariant),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Description & Ingredients',
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(meal.description),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Card(
                elevation: 0,
                color: (isOwn || hasAcceptedRequest)
                    ? theme.colorScheme.primaryContainer
                    : theme.colorScheme.surfaceContainerHighest,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Pickup Instructions',
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        (isOwn || hasAcceptedRequest)
                            ? meal.pickupInstructions
                            : 'Private pickup instructions are revealed after the donor accepts your request.',
                      ),
                    ],
                  ),
                ),
              ),
              if (!isOwn && meal.isAvailable && !alreadyRequested) ...[
                const SizedBox(height: 12),
                TextField(
                  controller: _noteController,
                  decoration: const InputDecoration(
                    labelText: 'Optional Pickup Note',
                    hintText: 'e.g., Will arrive around 7:45 PM',
                    border: OutlineInputBorder(),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color: theme.colorScheme.surface,
            border: Border(
              top: BorderSide(color: theme.colorScheme.outlineVariant),
            ),
          ),
          child: Row(
            children: [
              IconButton.outlined(
                onPressed: _requestedPortions > 1
                    ? () => setState(() => _requestedPortions--)
                    : null,
                icon: const Icon(Icons.remove),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Text(
                  '$_requestedPortions',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              IconButton.outlined(
                onPressed: _requestedPortions < meal.remainingPortions
                    ? () => setState(() => _requestedPortions++)
                    : null,
                icon: const Icon(Icons.add),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: FilledButton(
                  onPressed: isOwn || !meal.isAvailable || alreadyRequested
                      ? null
                      : () async {
                          await widget.requestService.submitRequest(
                            meal: meal,
                            requester: widget.user,
                            portionsRequested: _requestedPortions,
                            pickupNote: _noteController.text,
                          );
                          await widget.notificationService.addNotification(
                            title: 'New Meal Request',
                            message:
                                '${widget.user.fullName} requested $_requestedPortions portion(s) of "${meal.title}".',
                            type: 'new_request',
                          );
                          if (!context.mounted) return;
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                'Requested $_requestedPortions portion(s) of "${meal.title}".',
                              ),
                            ),
                          );
                          Navigator.of(context).pop();
                        },
                  style: FilledButton.styleFrom(
                    minimumSize: const Size.fromHeight(48),
                  ),
                  child: Text(
                    isOwn
                        ? 'Your Own Listing'
                        : alreadyRequested
                            ? 'Already Requested'
                            : 'Request Meal',
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: Theme.of(context).textTheme.bodyMedium),
        Text(
          value,
          style: Theme.of(context)
              .textTheme
              .bodyMedium
              ?.copyWith(fontWeight: FontWeight.w700),
        ),
      ],
    );
  }
}
