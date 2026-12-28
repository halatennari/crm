import '../../domain/entities/activity.dart';
import '../../domain/repositories/activity_repository.dart';
import '../datasources/activity_remote_data_source.dart';

class ActivityRepositoryImpl implements ActivityRepository {
  final ActivityRemoteDataSource remote;
  ActivityRepositoryImpl(this.remote);

  @override
  Future<List<Activity>> getAll() => remote.getAll();
}