import '../entities/follow_up.dart';
import '../repositories/follow_up_repository.dart';

class GetFollowUps {
  final FollowUpRepository repository;
  GetFollowUps(this.repository);

  Future<List<FollowUp>> call() => repository.getAll();
}