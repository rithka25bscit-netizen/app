import 'package:flutter/material.dart';

import '../models/meal_request.dart';
import '../models/user_profile.dart';
import '../services/meal_service.dart';
import '../services/notification_service.dart';
import '../services/request_service.dart';

/// Manages Incoming (Donor) and Outgoing (Receiver) meal sharing requests.
class RequestsPage extends StatefulWidget {
  const RequestsPage({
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
  State<RequestsPage> createState() => _RequestsPageState();
}

class _RequestsPageState extends State<RequestsPage> {
  bool _showOutgoing = true;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Requests')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                child: SegmentedButton<bool>(
                  segments: const [
                    ButtonSegment(
                      value: false,
                      label: Text('Incoming (Donor)'),
                    ),
                    ButtonSegment(
                      value: true,
                      label: Text('Outgoing (Receiver)'),
                    ),
                  ],
                  selected: {_showOutgoing},
                  onSelectionChanged: (val) =>
                      setState(() => _showOutgoing = val.first),
                ),
              ),
              Expanded(
                child: AnimatedBuilder(
                  animation: widget.requestService,
                  builder: (context, _) {
                    final list = _showOutgoing
                        ? widget.requestService.outgoingFor(widget.user.id)
                        : widget.requestService.incomingFor(widget.user.id);

                    if (list.isEmpty) {
                      return Center(
                        child: Padding(
                          padding: const EdgeInsets.all(24),
                          child: Text(
                            _showOutgoing
                                ? 'No outgoing meal requests yet.'
                                : 'No incoming requests for your shared meals yet.',
                          ),
                        ),
                      );
                    }

                    return ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: list.length,
                      itemBuilder: (context, idx) => _RequestCard(
                        request: list[idx],
                        isOutgoing: _showOutgoing,
                        mealService: widget.mealService,
                        requestService: widget.requestService,
                        notificationService: widget.notificationService,
                        theme: theme,
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RequestCard extends StatelessWidget {
  const _RequestCard({
    required this.request,
    required this.isOutgoing,
    required this.mealService,
    required this.requestService,
    required this.notificationService,
    required this.theme,
  });

  final MealRequest request;
  final bool isOutgoing;
  final MealService mealService;
  final RequestService requestService;
  final NotificationService notificationService;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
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
                    request.mealTitle,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                Chip(label: Text(request.status)),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              '${isOutgoing ? "Donor" : "Requester"}: ${isOutgoing ? request.donorName : request.requesterName} • ${request.portionsRequested} portion(s)',
              style: theme.textTheme.bodySmall,
            ),
            const SizedBox(height: 6),
            Text('"${request.pickupNote}"'),
            if (isOutgoing && request.status == 'Accepted') ...[
              const SizedBox(height: 10),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: theme.colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  'Pickup Info Unlocked:\n${request.pickupInstructions}',
                  style: TextStyle(
                    color: theme.colorScheme.onPrimaryContainer,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              children: [
                if (!isOutgoing && request.status == 'Pending') ...[
                  OutlinedButton(
                    onPressed: () async {
                      await requestService.declineRequest(request.id);
                      await notificationService.addNotification(
                        title: 'Request Declined',
                        message:
                            'Request for "${request.mealTitle}" was declined.',
                        type: 'request_update',
                      );
                    },
                    child: const Text('Decline'),
                  ),
                  FilledButton.tonal(
                    onPressed: () async {
                      final ok = await requestService.acceptRequest(
                        request.id,
                        mealService,
                      );
                      if (ok) {
                        await notificationService.addNotification(
                          title: 'Request Accepted',
                          message:
                              'Pickup instructions unlocked for "${request.mealTitle}".',
                          type: 'request_update',
                        );
                      } else if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Not enough portions remaining.'),
                          ),
                        );
                      }
                    },
                    child: const Text('Accept'),
                  ),
                ],
                if (!isOutgoing && request.status == 'Accepted')
                  FilledButton.tonal(
                    onPressed: () async {
                      await requestService.markCompleted(request.id);
                      await notificationService.addNotification(
                        title: 'Pickup Completed',
                        message:
                            'Meal handoff for "${request.mealTitle}" is complete.',
                        type: 'request_update',
                      );
                    },
                    child: const Text('Mark Completed'),
                  ),
                if (isOutgoing &&
                    (request.status == 'Pending' ||
                        request.status == 'Accepted'))
                  OutlinedButton(
                    onPressed: () async {
                      await requestService.cancelRequest(
                        request.id,
                        mealService,
                      );
                      await notificationService.addNotification(
                        title: 'Request Cancelled',
                        message:
                            'Cancelled request for "${request.mealTitle}".',
                        type: 'request_update',
                      );
                    },
                    child: const Text('Cancel Request'),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
