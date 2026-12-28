import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/dashboard_stat.dart';
import '../../domain/usecases/get_dashboard_stats.dart';

part 'dashboard_stat_event.dart';
part 'dashboard_stat_state.dart';

class DashboardStatBloc extends Bloc<DashboardStatEvent, DashboardStatState> {
  final GetDashboardStats getDashboardStats;
  DashboardStatBloc(this.getDashboardStats) : super(DashboardStatInitial()) {
    on<DashboardStatsRequested>((event, emit) async {
      emit(DashboardStatLoading());
      try {
        emit(DashboardStatLoaded(await getDashboardStats()));
      } catch (e) {
        emit(DashboardStatFailure(e.toString()));
      }
    });
  }
}