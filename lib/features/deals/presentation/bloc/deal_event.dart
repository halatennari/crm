part of 'deal_bloc.dart';

sealed class DealEvent extends Equatable {
  const DealEvent();

  @override
  List<Object?> get props => [];
}

class DealsRequested extends DealEvent {
  const DealsRequested();
}