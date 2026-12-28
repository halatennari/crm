import '../../domain/entities/app_notification.dart';
import '../../domain/repositories/app_notification_repository.dart';
import '../datasources/app_notification_remote_data_source.dart';

class AppNotificationRepositoryImpl implements AppNotificationRepository {
  final AppNotificationRemoteDataSource remote;
  AppNotificationRepositoryImpl(this.remote);

  @override
  Future<List<AppNotification>> getAll() => remote.getAll();
}