import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/meal_listing.dart';
import '../models/meal_request.dart';
import '../models/user_profile.dart';
import 'meal_service.dart';

/// Manages meal sharing requests, approvals, cancellations, and portion updates.
class RequestService extends ChangeNotifier {
  static const _requestsKey = 'mealiva_requests_v1';

  List<MealRequest> _requests = [];

  List<MealRequest> get allRequests => List.unmodifiable(_requests);

  Future<void> initialize() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_requestsKey);
    if (raw != null && raw.isNotEmpty) {
      _requests = MealRequest.decodeList(raw);
    }
    notifyListeners();
  }

  List<MealRequest> incomingFor(String userId) =>
      _requests.where((r) => r.donorId == userId).toList();

  List<MealRequest> outgoingFor(String userId) =>
      _requests.where((r) => r.requesterId == userId).toList();

  int pendingCountFor(String userId) => _requests
      .where(
        (r) =>
            r.status == 'Pending' &&
            (r.donorId == userId || r.requesterId == userId),
      )
      .length;

  bool hasActiveRequest(String mealId, String userId) => _requests.any(
        (r) =>
            r.mealId == mealId &&
            r.requesterId == userId &&
            (r.status == 'Pending' || r.status == 'Accepted'),
      );

  Future<MealRequest> submitRequest({
    required MealListing meal,
    required UserProfile requester,
    required int portionsRequested,
    required String pickupNote,
  }) async {
    final req = MealRequest(
      id: 'req_${DateTime.now().microsecondsSinceEpoch}',
      mealId: meal.id,
      mealTitle: meal.title,
      donorId: meal.donorId,
      donorName: meal.donorName,
      requesterId: requester.id,
      requesterName: requester.fullName,
      portionsRequested: portionsRequested,
      pickupNote: pickupNote.trim().isEmpty
          ? 'Will arrive within the pickup window.'
          : pickupNote.trim(),
      pickupInstructions: meal.pickupInstructions,
      status: 'Pending',
      createdAt: DateTime.now().toUtc(),
    );
    _requests = [req, ..._requests];
    await _persist();
    notifyListeners();
    return req;
  }

  MealRequest? _findById(String requestId) {
    for (final r in _requests) {
      if (r.id == requestId) return r;
    }
    return null;
  }

  Future<bool> acceptRequest(String requestId, MealService mealService) async {
    final target = _findById(requestId);
    if (target == null) return false;
    final ok = await mealService.decrementPortions(
      target.mealId,
      target.portionsRequested,
    );
    if (!ok) return false;
    await _setStatus(requestId, 'Accepted');
    return true;
  }

  Future<void> declineRequest(String requestId) =>
      _setStatus(requestId, 'Declined');

  Future<void> markCompleted(String requestId) =>
      _setStatus(requestId, 'Completed');

  Future<void> cancelRequest(String requestId, MealService mealService) async {
    final target = _findById(requestId);
    if (target == null) return;
    if (target.status == 'Accepted') {
      await mealService.restorePortions(
        target.mealId,
        target.portionsRequested,
      );
    }
    await _setStatus(requestId, 'Cancelled');
  }

  Future<void> _setStatus(String requestId, String status) async {
    _requests = [
      for (final r in _requests)
        if (r.id == requestId) r.copyWith(status: status) else r,
    ];
    await _persist();
    notifyListeners();
  }

  Future<void> _persist() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_requestsKey, MealRequest.encodeList(_requests));
  }
}
