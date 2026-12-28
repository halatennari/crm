import '../entities/contract.dart';

abstract class ContractRepository {
  Future<List<Contract>> getAll();
}