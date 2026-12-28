import '../../domain/entities/customer.dart';
import '../../domain/repositories/customer_repository.dart';
import '../datasources/customer_remote_data_source.dart';

class CustomerRepositoryImpl implements CustomerRepository {
  final CustomerRemoteDataSource remote;
  CustomerRepositoryImpl(this.remote);

  @override
  Future<List<Customer>> getAll() => remote.getAll();
}