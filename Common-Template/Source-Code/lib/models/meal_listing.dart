import 'dart:convert';

/// Represents a shared meal listing in Mealiva.
class MealListing {
  const MealListing({
    required this.id,
    required this.donorId,
    required this.donorName,
    required this.title,
    required this.description,
    required this.totalPortions,
    required this.remainingPortions,
    required this.dietaryTags,
    required this.allergens,
    required this.preparedAtLabel,
    required this.pickupByLabel,
    required this.areaLabel,
    required this.pickupInstructions,
    this.status = 'Available',
  });

  final String id;
  final String donorId;
  final String donorName;
  final String title;
  final String description;
  final int totalPortions;
  final int remainingPortions;
  final List<String> dietaryTags;
  final List<String> allergens;
  final String preparedAtLabel;
  final String pickupByLabel;
  final String areaLabel;
  final String pickupInstructions;
  final String status;

  bool get isAvailable => status == 'Available' && remainingPortions > 0;

  Map<String, dynamic> toJson() => {
        'id': id,
        'donor_id': donorId,
        'donor_name': donorName,
        'title': title,
        'description': description,
        'total_portions': totalPortions,
        'remaining_portions': remainingPortions,
        'dietary_tags': dietaryTags,
        'allergens': allergens,
        'prepared_at_label': preparedAtLabel,
        'pickup_by_label': pickupByLabel,
        'area_label': areaLabel,
        'pickup_instructions': pickupInstructions,
        'status': status,
      };

  factory MealListing.fromJson(Map<String, dynamic> json) => MealListing(
        id: json['id'] as String,
        donorId: json['donor_id'] as String,
        donorName: json['donor_name'] as String,
        title: json['title'] as String,
        description: json['description'] as String,
        totalPortions: json['total_portions'] as int,
        remainingPortions: json['remaining_portions'] as int,
        dietaryTags: List<String>.from(json['dietary_tags'] as List? ?? const []),
        allergens: List<String>.from(json['allergens'] as List? ?? const []),
        preparedAtLabel: json['prepared_at_label'] as String,
        pickupByLabel: json['pickup_by_label'] as String,
        areaLabel: json['area_label'] as String,
        pickupInstructions: json['pickup_instructions'] as String,
        status: (json['status'] as String?) ?? 'Available',
      );

  static String encodeList(List<MealListing> meals) =>
      jsonEncode(meals.map((m) => m.toJson()).toList());

  static List<MealListing> decodeList(String raw) {
    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded
        .map((item) => MealListing.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
