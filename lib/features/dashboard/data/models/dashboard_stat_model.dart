import '../../domain/entities/dashboard_stat.dart';

class DashboardStatModel extends DashboardStat {
  const DashboardStatModel({required super.id});

  factory DashboardStatModel.fromJson(Map<String, dynamic> json) =>
      DashboardStatModel(id: json['id'] as int);

  Map<String, dynamic> toJson() => {'id': id};
}