import 'package:dio/dio.dart';
import '../models/dashboard_stat_model.dart';

class DashboardStatRemoteDataSource {
  final Dio dio;
  DashboardStatRemoteDataSource(this.dio);

  Future<List<DashboardStatModel>> getAll() async {
    final response = await dio.get<List<dynamic>>('/dashboard');
    final data = response.data ?? const [];
    return data
        .map((e) => DashboardStatModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}