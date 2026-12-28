import 'package:equatable/equatable.dart';

class DashboardStat extends Equatable {
  final int id;
  const DashboardStat({required this.id});

  @override
  List<Object?> get props => [id];
}