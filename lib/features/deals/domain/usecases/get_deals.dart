import '../entities/deal.dart';
import '../repositories/deal_repository.dart';

class GetDeals {
  final DealRepository repository;
  GetDeals(this.repository);

  Future<List<Deal>> call() => repository.getAll();
}