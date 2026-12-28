import '../../domain/entities/activity.dart';

class ActivityModel extends Activity {
  const ActivityModel({required super.id});

  factory ActivityModel.fromJson(Map<String, dynamic> json) =>
      ActivityModel(id: json['id'] as int);

  Map<String, dynamic> toJson() => {'id': id};
}