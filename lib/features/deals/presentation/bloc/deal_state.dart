part of 'deal_bloc.dart';

sealed class DealState extends Equatable {
  const DealState();

  @override
  List<Object?> get props => [];
}

class DealInitial extends DealState {}

class DealLoading extends DealState {}

class DealLoaded extends DealState {
  final List<Deal> items;
  const DealLoaded(this.items);

  @override
  List<Object?> get props => [items];
}

class DealFailure extends DealState {
  final String message;
  const DealFailure(this.message);

  @override
  List<Object?> get props => [message];
}