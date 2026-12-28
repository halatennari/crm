part of 'customer_bloc.dart';

sealed class CustomerState extends Equatable {
  const CustomerState();

  @override
  List<Object?> get props => [];
}

class CustomerInitial extends CustomerState {}

class CustomerLoading extends CustomerState {}

class CustomerLoaded extends CustomerState {
  final List<Customer> items;
  const CustomerLoaded(this.items);

  @override
  List<Object?> get props => [items];
}

class CustomerFailure extends CustomerState {
  final String message;
  const CustomerFailure(this.message);

  @override
  List<Object?> get props => [message];
}