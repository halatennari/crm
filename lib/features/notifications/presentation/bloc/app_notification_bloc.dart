import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/app_notification.dart';
import '../../domain/usecases/get_app_notifications.dart';

part 'app_notification_event.dart';
part 'app_notification_state.dart';

class AppNotificationBloc extends Bloc<AppNotificationEvent, AppNotificationState> {
  final GetAppNotifications getAppNotifications;
  AppNotificationBloc(this.getAppNotifications) : super(AppNotificationInitial()) {
    on<AppNotificationsRequested>((event, emit) async {
      emit(AppNotificationLoading());
      try {
        emit(AppNotificationLoaded(await getAppNotifications()));
      } catch (e) {
        emit(AppNotificationFailure(e.toString()));
      }
    });
  }
}