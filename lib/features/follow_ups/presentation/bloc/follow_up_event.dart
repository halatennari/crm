part of 'follow_up_bloc.dart';

sealed class FollowUpEvent extends Equatable {
  const FollowUpEvent();

  @override
  List<Object?> get props => [];
}

class FollowUpsRequested extends FollowUpEvent {
  const FollowUpsRequested();
}