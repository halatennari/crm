import 'package:dio/dio.dart';
import '../models/customer_model.dart';

class CustomerRemoteDataSource {
  final Dio dio;
  CustomerRemoteDataSource(this.dio);

  Future<List<CustomerModel>> getAll() async {
    final response = await dio.get<List<dynamic>>('/customers');
    final data = response.data ?? const [];
    return data
        .map((e) => CustomerModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}