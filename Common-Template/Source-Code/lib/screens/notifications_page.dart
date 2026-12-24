import 'package:flutter/material.dart';

import '../services/notification_service.dart';

/// Displays notifications about new meals, requests, and request updates.
class NotificationsPage extends StatelessWidget {
  const NotificationsPage({super.key, required this.notificationService});

  final NotificationService notificationService;

  IconData _iconFor(String type) {
    switch (type) {
      case 'new_meal':
        return Icons.restaurant_outlined;
      case 'new_request':
        return Icons.inbox_outlined;
      default:
        return Icons.notifications_active_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        actions: [
          TextButton(
            onPressed: notificationService.markAllRead,
            child: const Text('Mark all read'),
          ),
          IconButton(
            onPressed: notificationService.clearAll,
            icon: const Icon(Icons.delete_outline),
            tooltip: 'Clear all',
          ),
        ],
      ),
      body: AnimatedBuilder(
        animation: notificationService,
        builder: (context, _) {
          final items = notificationService.notifications;
          if (items.isEmpty) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Text('No notifications yet.'),
              ),
            );
          }

          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 640),
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: items.length,
                itemBuilder: (context, idx) {
                  final n = items[idx];
                  return Card(
                    elevation: 0,
                    margin: const EdgeInsets.only(bottom: 10),
                    color: n.isRead
                        ? theme.colorScheme.surface
                        : theme.colorScheme.primaryContainer.withValues(alpha: 0.45),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                      side: BorderSide(color: theme.colorScheme.outlineVariant),
                    ),
                    child: ListTile(
                      leading: Icon(_iconFor(n.type)),
                      title: Text(
                        n.title,
                        style: TextStyle(
                          fontWeight:
                              n.isRead ? FontWeight.w500 : FontWeight.w700,
                        ),
                      ),
                      subtitle: Text(n.message),
                      trailing: n.isRead
                          ? null
                          : Icon(
                              Icons.circle,
                              size: 10,
                              color: theme.colorScheme.primary,
                            ),
                      onTap: () => notificationService.markRead(n.id),
                    ),
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
