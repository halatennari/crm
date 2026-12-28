import '../../domain/entities/dashboard_stat.dart';
import '../../domain/repositories/dashboard_stat_repository.dart';
import '../datasources/dashboard_stat_remote_data_source.dart';

class DashboardStatRepositoryImpl implements DashboardStatRepository {
  final DashboardStatRemoteDataSource remote;
  DashboardStatRepositoryImpl(this.remote);

  @override
  Future<List<DashboardStat>> getAll() => remote.getAll();
}