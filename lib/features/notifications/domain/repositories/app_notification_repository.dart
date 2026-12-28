import '../entities/app_notification.dart';

abstract class AppNotificationRepository {
  Future<List<AppNotification>> getAll();
}