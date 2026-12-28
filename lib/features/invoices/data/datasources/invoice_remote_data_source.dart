import 'package:dio/dio.dart';
import '../models/invoice_model.dart';

class InvoiceRemoteDataSource {
  final Dio dio;
  InvoiceRemoteDataSource(this.dio);

  Future<List<InvoiceModel>> getAll() async {
    final response = await dio.get<List<dynamic>>('/invoices');
    final data = response.data ?? const [];
    return data
        .map((e) => InvoiceModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}