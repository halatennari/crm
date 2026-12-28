import 'package:dio/dio.dart';
import '../models/contract_model.dart';

class ContractRemoteDataSource {
  final Dio dio;
  ContractRemoteDataSource(this.dio);

  Future<List<ContractModel>> getAll() async {
    final response = await dio.get<List<dynamic>>('/contracts');
    final data = response.data ?? const [];
    return data
        .map((e) => ContractModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}