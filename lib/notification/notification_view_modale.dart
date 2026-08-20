// ==================== VIEW MODELS ====================
// viewmodels/notification_viewmodel.dart

import 'package:flutter/cupertino.dart';
import 'notification_modale.dart';
import 'notification_repository.dart';

class NotificationViewModel extends ChangeNotifier {
  final NotificationRepository _repository = NotificationRepository();

  List<NotificationModel> _notifications = [];
  List<NotificationModel> get notifications => _notifications;

  List<NotificationModel> _filteredNotifications = [];
  List<NotificationModel> get filteredNotifications => _filteredNotifications;

  String _currentFilter = 'All';
  String get currentFilter => _currentFilter;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _error;
  String? get error => _error;

  void setFilter(String filter) {
    _currentFilter = filter;
    _applyFilter();
  }

  void _applyFilter() {
    if (_currentFilter == 'All') {
      _filteredNotifications = List.from(_notifications);
    } else if (_currentFilter == 'Unread') {
      _filteredNotifications = _notifications.where((n) => !n.isRead).toList();
    } else {
      _filteredNotifications = _notifications.where((n) => n.type == _currentFilter.toLowerCase()).toList();
    }
    notifyListeners();
  }

  Future<void> loadNotifications() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _notifications = await _repository.getNotifications();
      _applyFilter();
    } catch (e) {
      _error = e.toString();
      _notifications = [];
      _filteredNotifications = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> markAsRead(String notificationId) async {
    try {
      await _repository.markAsRead(notificationId);
      final index = _notifications.indexWhere((n) => n.id == notificationId);
      if (index != -1) {
        _notifications[index].isRead = true;
        _applyFilter();
      }
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  Future<void> markAllAsRead() async {
    try {
      await _repository.markAllAsRead();
      for (var notification in _notifications) {
        notification.isRead = true;
      }
      _applyFilter();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  Future<void> deleteNotification(String notificationId) async {
    try {
      await _repository.deleteNotification(notificationId);
      _notifications.removeWhere((n) => n.id == notificationId);
      _applyFilter();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  int get unreadCount => _notifications.where((n) => !n.isRead).length;
}