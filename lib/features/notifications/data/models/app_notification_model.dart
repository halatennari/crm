import '../../domain/entities/app_notification.dart';

class AppNotificationModel extends AppNotification {
  const AppNotificationModel({required super.id});

  factory AppNotificationModel.fromJson(Map<String, dynamic> json) =>
      AppNotificationModel(id: json['id'] as int);

  Map<String, dynamic> toJson() => {'id': id};
}