import '../entities/activity.dart';
import '../repositories/activity_repository.dart';

class GetActivities {
  final ActivityRepository repository;
  GetActivities(this.repository);

  Future<List<Activity>> call() => repository.getAll();
}