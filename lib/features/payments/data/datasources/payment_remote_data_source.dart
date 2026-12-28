import 'package:dio/dio.dart';
import '../models/payment_model.dart';

class PaymentRemoteDataSource {
  final Dio dio;
  PaymentRemoteDataSource(this.dio);

  Future<List<PaymentModel>> getAll() async {
    final response = await dio.get<List<dynamic>>('/payments');
    final data = response.data ?? const [];
    return data
        .map((e) => PaymentModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}