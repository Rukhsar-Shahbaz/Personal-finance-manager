import 'package:flutter/material.dart';

class AppNotification {
  final String id;
  final String title;
  final String body;
  final IconData icon;
  final Color color;
  final DateTime time;
  bool isRead;

  AppNotification({
    required this.id,
    required this.title,
    required this.body,
    required this.icon,
    required this.color,
    required this.time,
    this.isRead = false,
  });
}

class NotificationProvider extends ChangeNotifier {
  final List<AppNotification> _notifications = [
    AppNotification(id: '1', title: 'Salary Received', body: 'Your salary of \$4,000 has been credited.', icon: Icons.account_balance_wallet_rounded, color: Color(0xFF00C48C), time: DateTime(2026, 4, 30, 9, 0), isRead: false),
    AppNotification(id: '2', title: 'High Spending Alert', body: 'You have spent \$199.99 on Shopping today.', icon: Icons.warning_amber_rounded, color: Color(0xFFFF6B6B), time: DateTime(2026, 4, 28, 14, 30), isRead: false),
    AppNotification(id: '3', title: 'Budget Tip', body: 'You are 80% through your food budget this month.', icon: Icons.lightbulb_outline_rounded, color: Color(0xFFFF9800), time: DateTime(2026, 4, 27, 10, 0), isRead: true),
    AppNotification(id: '4', title: 'Freelance Income', body: 'Freelance payment of \$850 received.', icon: Icons.trending_up_rounded, color: Color(0xFF00C48C), time: DateTime(2026, 4, 25, 16, 0), isRead: true),
    AppNotification(id: '5', title: 'Bill Reminder', body: 'Electricity bill of \$75 is due today.', icon: Icons.bolt_rounded, color: Color(0xFFFF5722), time: DateTime(2026, 4, 24, 8, 0), isRead: true),
  ];

  List<AppNotification> get notifications => List.unmodifiable(_notifications);

  int get unreadCount => _notifications.where((n) => !n.isRead).length;

  void markAsRead(String id) {
    final n = _notifications.firstWhere((n) => n.id == id, orElse: () => _notifications.first);
    n.isRead = true;
    notifyListeners();
  }

  void markAllAsRead() {
    for (final n in _notifications) {
      n.isRead = true;
    }
    notifyListeners();
  }

  void addNotification(AppNotification n) {
    _notifications.insert(0, n);
    notifyListeners();
  }

  void deleteNotification(String id) {
    _notifications.removeWhere((n) => n.id == id);
    notifyListeners();
  }
}
