part of 'dashboard_stat_bloc.dart';

sealed class DashboardStatEvent extends Equatable {
  const DashboardStatEvent();

  @override
  List<Object?> get props => [];
}

class DashboardStatsRequested extends DashboardStatEvent {
  const DashboardStatsRequested();
}