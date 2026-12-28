import '../entities/contract.dart';
import '../repositories/contract_repository.dart';

class GetContracts {
  final ContractRepository repository;
  GetContracts(this.repository);

  Future<List<Contract>> call() => repository.getAll();
}