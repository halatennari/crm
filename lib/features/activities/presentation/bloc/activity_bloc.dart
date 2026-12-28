import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/activity.dart';
import '../../domain/usecases/get_activities.dart';

part 'activity_event.dart';
part 'activity_state.dart';

class ActivityBloc extends Bloc<ActivityEvent, ActivityState> {
  final GetActivities getActivities;
  ActivityBloc(this.getActivities) : super(ActivityInitial()) {
    on<ActivitiesRequested>((event, emit) async {
      emit(ActivityLoading());
      try {
        emit(ActivityLoaded(await getActivities()));
      } catch (e) {
        emit(ActivityFailure(e.toString()));
      }
    });
  }
}