class NotificationAction {
  final String label;
  final String route;
  final Map<String, dynamic> params;

  NotificationAction({
    required this.label,
    required this.route,
    this.params = const {},
  });

  factory NotificationAction.fromJson(Map<String, dynamic> json) {
    return NotificationAction(
      label: json['label'] ?? 'View',
      route: json['route'] ?? '/',
      params: json['params'] ?? {},
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'label': label,
      'route': route,
      'params': params,
    };
  }
}

