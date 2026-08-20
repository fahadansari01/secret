

import 'notification_util.dart';

class NotificationModel {
  final String id;
  final String type; // 'application', 'interview', 'social', 'job', 'profile', 'system'
  final String title;
  final String description;
  final DateTime timestamp;
  bool isRead;
  final Map<String, dynamic> metadata;
  final NotificationAction action;

  NotificationModel({
    required this.id,
    required this.type,
    required this.title,
    required this.description,
    required this.timestamp,
    this.isRead = false,
    this.metadata = const {},
    required this.action,
  });

  // For API response parsing (future)
  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    return NotificationModel(
      id: json['id'] ?? '',
      type: json['type'] ?? 'system',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      timestamp: DateTime.parse(json['timestamp'] ?? DateTime.now().toIso8601String()),
      isRead: json['isRead'] ?? false,
      metadata: json['metadata'] ?? {},
      action: NotificationAction.fromJson(json['action'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': type,
      'title': title,
      'description': description,
      'timestamp': timestamp.toIso8601String(),
      'isRead': isRead,
      'metadata': metadata,
      'action': action.toJson(),
    };
  }
}