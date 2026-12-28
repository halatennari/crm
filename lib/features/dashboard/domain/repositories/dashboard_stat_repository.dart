import '../entities/dashboard_stat.dart';

abstract class DashboardStatRepository {
  Future<List<DashboardStat>> getAll();
}