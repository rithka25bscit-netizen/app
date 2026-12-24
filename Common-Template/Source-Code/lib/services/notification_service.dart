import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/app_notification.dart';

/// Manages in-app notifications for new meals, requests, and status updates.
class NotificationService extends ChangeNotifier {
  static const _notificationsKey = 'mealiva_notifications_v1';

  List<AppNotification> _notifications = [];

  List<AppNotification> get notifications => List.unmodifiable(_notifications);

  int get unreadCount => _notifications.where((n) => !n.isRead).length;

  Future<void> initialize() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_notificationsKey);
    if (raw != null && raw.isNotEmpty) {
      _notifications = AppNotification.decodeList(raw);
    }
    notifyListeners();
  }

  Future<void> addNotification({
    required String title,
    required String message,
    required String type,
  }) async {
    final item = AppNotification(
      id: 'notif_${DateTime.now().microsecondsSinceEpoch}',
      title: title,
      message: message,
      type: type,
      createdAt: DateTime.now().toUtc(),
    );
    _notifications = [item, ..._notifications];
    await _persist();
    notifyListeners();
  }

  Future<void> markRead(String id) async {
    _notifications = [
      for (final n in _notifications)
        if (n.id == id) n.copyWith(isRead: true) else n,
    ];
    await _persist();
    notifyListeners();
  }

  Future<void> markAllRead() async {
    _notifications = [
      for (final n in _notifications) n.copyWith(isRead: true),
    ];
    await _persist();
    notifyListeners();
  }

  Future<void> clearAll() async {
    _notifications = [];
    await _persist();
    notifyListeners();
  }

  Future<void> _persist() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _notificationsKey,
      AppNotification.encodeList(_notifications),
    );
  }
}
