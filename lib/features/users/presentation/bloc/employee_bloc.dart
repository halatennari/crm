import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/employee.dart';
import '../../domain/usecases/get_employees.dart';

part 'employee_event.dart';
part 'employee_state.dart';

class EmployeeBloc extends Bloc<EmployeeEvent, EmployeeState> {
  final GetEmployees getEmployees;
  EmployeeBloc(this.getEmployees) : super(EmployeeInitial()) {
    on<EmployeesRequested>((event, emit) async {
      emit(EmployeeLoading());
      try {
        emit(EmployeeLoaded(await getEmployees()));
      } catch (e) {
        emit(EmployeeFailure(e.toString()));
      }
    });
  }
}