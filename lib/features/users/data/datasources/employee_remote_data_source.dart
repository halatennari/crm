import 'package:dio/dio.dart';
import '../models/employee_model.dart';

class EmployeeRemoteDataSource {
  final Dio dio;
  EmployeeRemoteDataSource(this.dio);

  Future<List<EmployeeModel>> getAll() async {
    final response = await dio.get<List<dynamic>>('/users');
    final data = response.data ?? const [];
    return data
        .map((e) => EmployeeModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}