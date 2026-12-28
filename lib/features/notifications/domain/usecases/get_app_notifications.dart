import '../entities/app_notification.dart';
import '../repositories/app_notification_repository.dart';

class GetAppNotifications {
  final AppNotificationRepository repository;
  GetAppNotifications(this.repository);

  Future<List<AppNotification>> call() => repository.getAll();
}