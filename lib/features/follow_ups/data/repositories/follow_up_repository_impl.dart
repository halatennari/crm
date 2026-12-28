import '../../domain/entities/follow_up.dart';
import '../../domain/repositories/follow_up_repository.dart';
import '../datasources/follow_up_remote_data_source.dart';

class FollowUpRepositoryImpl implements FollowUpRepository {
  final FollowUpRemoteDataSource remote;
  FollowUpRepositoryImpl(this.remote);

  @override
  Future<List<FollowUp>> getAll() => remote.getAll();
}