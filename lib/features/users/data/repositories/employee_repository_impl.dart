import '../../domain/entities/employee.dart';
import '../../domain/repositories/employee_repository.dart';
import '../datasources/employee_remote_data_source.dart';

class EmployeeRepositoryImpl implements EmployeeRepository {
  final EmployeeRemoteDataSource remote;
  EmployeeRepositoryImpl(this.remote);

  @override
  Future<List<Employee>> getAll() => remote.getAll();
}