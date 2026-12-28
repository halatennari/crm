part of 'dashboard_stat_bloc.dart';

sealed class DashboardStatState extends Equatable {
  const DashboardStatState();

  @override
  List<Object?> get props => [];
}

class DashboardStatInitial extends DashboardStatState {}

class DashboardStatLoading extends DashboardStatState {}

class DashboardStatLoaded extends DashboardStatState {
  final List<DashboardStat> items;
  const DashboardStatLoaded(this.items);

  @override
  List<Object?> get props => [items];
}

class DashboardStatFailure extends DashboardStatState {
  final String message;
  const DashboardStatFailure(this.message);

  @override
  List<Object?> get props => [message];
}