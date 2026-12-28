part of 'follow_up_bloc.dart';

sealed class FollowUpState extends Equatable {
  const FollowUpState();

  @override
  List<Object?> get props => [];
}

class FollowUpInitial extends FollowUpState {}

class FollowUpLoading extends FollowUpState {}

class FollowUpLoaded extends FollowUpState {
  final List<FollowUp> items;
  const FollowUpLoaded(this.items);

  @override
  List<Object?> get props => [items];
}

class FollowUpFailure extends FollowUpState {
  final String message;
  const FollowUpFailure(this.message);

  @override
  List<Object?> get props => [message];
}