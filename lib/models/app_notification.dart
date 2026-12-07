/// Stores a notification shown in the app.
class AppNotification {
  const AppNotification({
    required this.title,
    required this.message,
    required this.createdAt,
    required this.type,
    this.isRead = false,
  });

  final String title;
  final String message;
  final DateTime createdAt;
  final AppNotificationType type;
  final bool isRead;

  AppNotification copyWith({bool? isRead}) {
    return AppNotification(
      title: title,
      message: message,
      createdAt: createdAt,
      type: type,
      isRead: isRead ?? this.isRead,
    );
  }
}

enum AppNotificationType { productAdded, orderConfirmed }
