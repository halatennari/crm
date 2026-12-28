import '../entities/deal.dart';

abstract class DealRepository {
  Future<List<Deal>> getAll();
}