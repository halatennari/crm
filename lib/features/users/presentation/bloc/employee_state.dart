part of 'employee_bloc.dart';

sealed class EmployeeState extends Equatable {
  const EmployeeState();

  @override
  List<Object?> get props => [];
}

class EmployeeInitial extends EmployeeState {}

class EmployeeLoading extends EmployeeState {}

class EmployeeLoaded extends EmployeeState {
  final List<Employee> items;
  const EmployeeLoaded(this.items);

  @override
  List<Object?> get props => [items];
}

class EmployeeFailure extends EmployeeState {
  final String message;
  const EmployeeFailure(this.message);

  @override
  List<Object?> get props => [message];
}