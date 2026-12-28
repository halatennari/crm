import '../../domain/entities/invoice.dart';
import '../../domain/repositories/invoice_repository.dart';
import '../datasources/invoice_remote_data_source.dart';

class InvoiceRepositoryImpl implements InvoiceRepository {
  final InvoiceRemoteDataSource remote;
  InvoiceRepositoryImpl(this.remote);

  @override
  Future<List<Invoice>> getAll() => remote.getAll();
}