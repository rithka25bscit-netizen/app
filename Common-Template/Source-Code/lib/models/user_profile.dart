import 'dart:convert';

/// Represents a registered Mealiva user stored in the `users` schema.
class UserProfile {
  const UserProfile({
    required this.id,
    required this.fullName,
    required this.email,
    required this.passwordHash,
    required this.areaLabel,
    required this.dietaryPreferences,
    required this.allergenExclusions,
    this.primaryRole = 'Community Member',
    this.themeMode = 'system',
    required this.createdAt,
    required this.updatedAt,
  });

  final String id;
  final String fullName;
  final String email;
  final String passwordHash;
  final String areaLabel;
  final List<String> dietaryPreferences;
  final List<String> allergenExclusions;
  final String primaryRole;
  final String themeMode;
  final DateTime createdAt;
  final DateTime updatedAt;

  UserProfile copyWith({
    String? fullName,
    String? areaLabel,
    List<String>? dietaryPreferences,
    List<String>? allergenExclusions,
    String? primaryRole,
    String? themeMode,
    DateTime? updatedAt,
  }) {
    return UserProfile(
      id: id,
      fullName: fullName ?? this.fullName,
      email: email,
      passwordHash: passwordHash,
      areaLabel: areaLabel ?? this.areaLabel,
      dietaryPreferences: dietaryPreferences ?? this.dietaryPreferences,
      allergenExclusions: allergenExclusions ?? this.allergenExclusions,
      primaryRole: primaryRole ?? this.primaryRole,
      themeMode: themeMode ?? this.themeMode,
      createdAt: createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'full_name': fullName,
        'email': email,
        'password_hash': passwordHash,
        'area_label': areaLabel,
        'dietary_preferences': dietaryPreferences,
        'allergen_exclusions': allergenExclusions,
        'primary_role': primaryRole,
        'theme_mode': themeMode,
        'created_at': createdAt.toIso8601String(),
        'updated_at': updatedAt.toIso8601String(),
      };

  factory UserProfile.fromJson(Map<String, dynamic> json) => UserProfile(
        id: json['id'] as String,
        fullName: json['full_name'] as String,
        email: json['email'] as String,
        passwordHash: json['password_hash'] as String,
        areaLabel: json['area_label'] as String,
        dietaryPreferences:
            List<String>.from(json['dietary_preferences'] as List? ?? const []),
        allergenExclusions:
            List<String>.from(json['allergen_exclusions'] as List? ?? const []),
        primaryRole: (json['primary_role'] as String?) ?? 'Community Member',
        themeMode: (json['theme_mode'] as String?) ?? 'system',
        createdAt: DateTime.parse(json['created_at'] as String),
        updatedAt: DateTime.parse(json['updated_at'] as String),
      );

  static String encodeList(List<UserProfile> users) =>
      jsonEncode(users.map((u) => u.toJson()).toList());

  static List<UserProfile> decodeList(String raw) {
    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded
        .map((item) => UserProfile.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
