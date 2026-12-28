import '../entities/dashboard_stat.dart';
import '../repositories/dashboard_stat_repository.dart';

class GetDashboardStats {
  final DashboardStatRepository repository;
  GetDashboardStats(this.repository);

  Future<List<DashboardStat>> call() => repository.getAll();
}