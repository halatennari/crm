import 'package:dio/dio.dart';
import '../models/activity_model.dart';

class ActivityRemoteDataSource {
  final Dio dio;
  ActivityRemoteDataSource(this.dio);

  Future<List<ActivityModel>> getAll() async {
    final response = await dio.get<List<dynamic>>('/activities');
    final data = response.data ?? const [];
    return data
        .map((e) => ActivityModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}