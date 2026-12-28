import '../../domain/entities/contract.dart';
import '../../domain/repositories/contract_repository.dart';
import '../datasources/contract_remote_data_source.dart';

class ContractRepositoryImpl implements ContractRepository {
  final ContractRemoteDataSource remote;
  ContractRepositoryImpl(this.remote);

  @override
  Future<List<Contract>> getAll() => remote.getAll();
}