import '../entities/follow_up.dart';

abstract class FollowUpRepository {
  Future<List<FollowUp>> getAll();
}