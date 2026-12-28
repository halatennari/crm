part of 'contract_bloc.dart';

sealed class ContractState extends Equatable {
  const ContractState();

  @override
  List<Object?> get props => [];
}

class ContractInitial extends ContractState {}

class ContractLoading extends ContractState {}

class ContractLoaded extends ContractState {
  final List<Contract> items;
  const ContractLoaded(this.items);

  @override
  List<Object?> get props => [items];
}

class ContractFailure extends ContractState {
  final String message;
  const ContractFailure(this.message);

  @override
  List<Object?> get props => [message];
}