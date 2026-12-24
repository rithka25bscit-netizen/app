import 'dart:convert';

/// Represents a meal sharing request between a Food Receiver and Food Donor.
class MealRequest {
  const MealRequest({
    required this.id,
    required this.mealId,
    required this.mealTitle,
    required this.donorId,
    required this.donorName,
    required this.requesterId,
    required this.requesterName,
    required this.portionsRequested,
    required this.pickupNote,
    required this.pickupInstructions,
    this.status = 'Pending',
    required this.createdAt,
  });

  final String id;
  final String mealId;
  final String mealTitle;
  final String donorId;
  final String donorName;
  final String requesterId;
  final String requesterName;
  final int portionsRequested;
  final String pickupNote;
  final String pickupInstructions;
  final String status;
  final DateTime createdAt;

  MealRequest copyWith({String? status}) => MealRequest(
        id: id,
        mealId: mealId,
        mealTitle: mealTitle,
        donorId: donorId,
        donorName: donorName,
        requesterId: requesterId,
        requesterName: requesterName,
        portionsRequested: portionsRequested,
        pickupNote: pickupNote,
        pickupInstructions: pickupInstructions,
        status: status ?? this.status,
        createdAt: createdAt,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'meal_id': mealId,
        'meal_title': mealTitle,
        'donor_id': donorId,
        'donor_name': donorName,
        'requester_id': requesterId,
        'requester_name': requesterName,
        'portions_requested': portionsRequested,
        'pickup_note': pickupNote,
        'pickup_instructions': pickupInstructions,
        'status': status,
        'created_at': createdAt.toIso8601String(),
      };

  factory MealRequest.fromJson(Map<String, dynamic> json) => MealRequest(
        id: json['id'] as String,
        mealId: json['meal_id'] as String,
        mealTitle: json['meal_title'] as String,
        donorId: json['donor_id'] as String,
        donorName: json['donor_name'] as String,
        requesterId: json['requester_id'] as String,
        requesterName: json['requester_name'] as String,
        portionsRequested: json['portions_requested'] as int,
        pickupNote: (json['pickup_note'] as String?) ?? '',
        pickupInstructions: (json['pickup_instructions'] as String?) ?? '',
        status: (json['status'] as String?) ?? 'Pending',
        createdAt: DateTime.parse(json['created_at'] as String),
      );

  static String encodeList(List<MealRequest> requests) =>
      jsonEncode(requests.map((r) => r.toJson()).toList());

  static List<MealRequest> decodeList(String raw) {
    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded
        .map((item) => MealRequest.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
