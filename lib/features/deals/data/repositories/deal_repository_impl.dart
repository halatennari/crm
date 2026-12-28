import '../../domain/entities/deal.dart';
import '../../domain/repositories/deal_repository.dart';
import '../datasources/deal_remote_data_source.dart';

class DealRepositoryImpl implements DealRepository {
  final DealRemoteDataSource remote;
  DealRepositoryImpl(this.remote);

  @override
  Future<List<Deal>> getAll() => remote.getAll();
}