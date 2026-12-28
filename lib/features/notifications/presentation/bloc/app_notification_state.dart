part of 'app_notification_bloc.dart';

sealed class AppNotificationState extends Equatable {
  const AppNotificationState();

  @override
  List<Object?> get props => [];
}

class AppNotificationInitial extends AppNotificationState {}

class AppNotificationLoading extends AppNotificationState {}

class AppNotificationLoaded extends AppNotificationState {
  final List<AppNotification> items;
  const AppNotificationLoaded(this.items);

  @override
  List<Object?> get props => [items];
}

class AppNotificationFailure extends AppNotificationState {
  final String message;
  const AppNotificationFailure(this.message);

  @override
  List<Object?> get props => [message];
}