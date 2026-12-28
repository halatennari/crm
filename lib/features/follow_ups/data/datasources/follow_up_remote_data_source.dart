import 'package:dio/dio.dart';
import '../models/follow_up_model.dart';

class FollowUpRemoteDataSource {
  final Dio dio;
  FollowUpRemoteDataSource(this.dio);

  Future<List<FollowUpModel>> getAll() async {
    final response = await dio.get<List<dynamic>>('/follow_ups');
    final data = response.data ?? const [];
    return data
        .map((e) => FollowUpModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}