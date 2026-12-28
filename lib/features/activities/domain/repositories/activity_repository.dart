import '../entities/activity.dart';

abstract class ActivityRepository {
  Future<List<Activity>> getAll();
}