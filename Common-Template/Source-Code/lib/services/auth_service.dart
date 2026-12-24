import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/user_profile.dart';

/// Exception thrown when registration or authentication fails validation.
class AuthException implements Exception {
  const AuthException(this.message);

  final String message;

  @override
  String toString() => message;
}

/// Manages user registration, credential hashing, and local session state.
class AuthService extends ChangeNotifier {
  static const _usersKey = 'mealiva_users_v1';
  static const _sessionUserIdKey = 'mealiva_active_user_id_v1';

  UserProfile? _currentUser;
  List<UserProfile> _users = [];

  UserProfile? get currentUser => _currentUser;
  bool get isAuthenticated => _currentUser != null;

  /// Loads registered users and active session from local storage.
  Future<void> initialize() async {
    final prefs = await SharedPreferences.getInstance();
    final rawUsers = prefs.getString(_usersKey);
    if (rawUsers != null && rawUsers.isNotEmpty) {
      _users = UserProfile.decodeList(rawUsers);
    }

    final activeId = prefs.getString(_sessionUserIdKey);
    if (activeId != null) {
      for (final user in _users) {
        if (user.id == activeId) {
          _currentUser = user;
          break;
        }
      }
    }
    notifyListeners();
  }

  /// Registers a new user, validates uniqueness, hashes password, and starts session.
  Future<UserProfile> register({
    required String fullName,
    required String email,
    required String password,
    required String areaLabel,
    required String primaryRole,
    List<String> dietaryPreferences = const [],
    List<String> allergenExclusions = const [],
  }) async {
    final normalizedName = fullName.trim();
    final normalizedEmail = email.trim().toLowerCase();
    final normalizedArea = areaLabel.trim();

    if (normalizedName.length < 2) {
      throw const AuthException('Please enter your full name (at least 2 characters).');
    }
    if (!isValidEmail(normalizedEmail)) {
      throw const AuthException('Please enter a valid email address.');
    }
    if (password.length < 6) {
      throw const AuthException('Password must be at least 6 characters long.');
    }
    if (normalizedArea.isEmpty) {
      throw const AuthException('Please enter your neighborhood or campus area.');
    }

    final duplicate = _users.any((u) => u.email.toLowerCase() == normalizedEmail);
    if (duplicate) {
      throw const AuthException('An account with this email already exists.');
    }

    final now = DateTime.now().toUtc();
    final user = UserProfile(
      id: 'usr_${now.microsecondsSinceEpoch}',
      fullName: normalizedName,
      email: normalizedEmail,
      passwordHash: hashPassword(password, normalizedEmail),
      areaLabel: normalizedArea,
      dietaryPreferences: List<String>.unmodifiable(dietaryPreferences),
      allergenExclusions: List<String>.unmodifiable(allergenExclusions),
      primaryRole: primaryRole,
      createdAt: now,
      updatedAt: now,
    );

    _users = [..._users, user];
    _currentUser = user;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_usersKey, UserProfile.encodeList(_users));
    await prefs.setString(_sessionUserIdKey, user.id);

    notifyListeners();
    return user;
  }

  Future<void> signOut() async {
    _currentUser = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_sessionUserIdKey);
    notifyListeners();
  }

  /// Authenticates an existing registered user with email and password.
  Future<UserProfile> login({
    required String email,
    required String password,
  }) async {
    final normalizedEmail = email.trim().toLowerCase();
    if (!isValidEmail(normalizedEmail)) {
      throw const AuthException('Please enter a valid email address.');
    }
    if (password.isEmpty) {
      throw const AuthException('Please enter your password.');
    }

    UserProfile? matched;
    for (final user in _users) {
      if (user.email.toLowerCase() == normalizedEmail) {
        matched = user;
        break;
      }
    }

    if (matched == null) {
      throw const AuthException('Invalid email or password.');
    }

    final expectedHash = hashPassword(password, normalizedEmail);
    if (matched.passwordHash != expectedHash) {
      throw const AuthException('Invalid email or password.');
    }

    _currentUser = matched;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_sessionUserIdKey, matched.id);
    notifyListeners();
    return matched;
  }

  /// Updates the currently signed-in user's personal information and preferences.
  Future<UserProfile> updateProfile({
    required String fullName,
    required String areaLabel,
    required String primaryRole,
    required List<String> dietaryPreferences,
    required List<String> allergenExclusions,
    required String themeMode,
  }) async {
    final current = _currentUser;
    if (current == null) {
      throw const AuthException('No signed-in user.');
    }
    final normalizedName = fullName.trim();
    final normalizedArea = areaLabel.trim();
    if (normalizedName.length < 2) {
      throw const AuthException('Full name must be at least 2 characters.');
    }
    if (normalizedArea.isEmpty) {
      throw const AuthException('Neighborhood or campus area cannot be empty.');
    }

    final updated = current.copyWith(
      fullName: normalizedName,
      areaLabel: normalizedArea,
      primaryRole: primaryRole,
      dietaryPreferences: List<String>.unmodifiable(dietaryPreferences),
      allergenExclusions: List<String>.unmodifiable(allergenExclusions),
      themeMode: themeMode,
      updatedAt: DateTime.now().toUtc(),
    );

    _users = [
      for (final u in _users)
        if (u.id == updated.id) updated else u,
    ];
    _currentUser = updated;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_usersKey, UserProfile.encodeList(_users));
    notifyListeners();
    return updated;
  }

  static bool isValidEmail(String email) {
    final pattern = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
    return pattern.hasMatch(email.trim());
  }

  static String hashPassword(String password, String salt) {
    final bytes = utf8.encode('$salt::$password');
    return sha256.convert(bytes).toString();
  }
}
