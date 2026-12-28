import 'package:dio/dio.dart';
import '../models/deal_model.dart';

class DealRemoteDataSource {
  final Dio dio;
  DealRemoteDataSource(this.dio);

  Future<List<DealModel>> getAll() async {
    final response = await dio.get<List<dynamic>>('/deals');
    final data = response.data ?? const [];
    return data
        .map((e) => DealModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}