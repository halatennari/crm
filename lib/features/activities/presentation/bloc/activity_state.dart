part of 'activity_bloc.dart';

sealed class ActivityState extends Equatable {
  const ActivityState();

  @override
  List<Object?> get props => [];
}

class ActivityInitial extends ActivityState {}

class ActivityLoading extends ActivityState {}

class ActivityLoaded extends ActivityState {
  final List<Activity> items;
  const ActivityLoaded(this.items);

  @override
  List<Object?> get props => [items];
}

class ActivityFailure extends ActivityState {
  final String message;
  const ActivityFailure(this.message);

  @override
  List<Object?> get props => [message];
}