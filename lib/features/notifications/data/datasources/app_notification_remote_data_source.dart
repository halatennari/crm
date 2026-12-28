import 'package:dio/dio.dart';
import '../models/app_notification_model.dart';

class AppNotificationRemoteDataSource {
  final Dio dio;
  AppNotificationRemoteDataSource(this.dio);

  Future<List<AppNotificationModel>> getAll() async {
    final response = await dio.get<List<dynamic>>('/notifications');
    final data = response.data ?? const [];
    return data
        .map((e) => AppNotificationModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}