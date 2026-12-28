import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/follow_up.dart';
import '../../domain/usecases/get_follow_ups.dart';

part 'follow_up_event.dart';
part 'follow_up_state.dart';

class FollowUpBloc extends Bloc<FollowUpEvent, FollowUpState> {
  final GetFollowUps getFollowUps;
  FollowUpBloc(this.getFollowUps) : super(FollowUpInitial()) {
    on<FollowUpsRequested>((event, emit) async {
      emit(FollowUpLoading());
      try {
        emit(FollowUpLoaded(await getFollowUps()));
      } catch (e) {
        emit(FollowUpFailure(e.toString()));
      }
    });
  }
}