import '../../domain/entities/follow_up.dart';

class FollowUpModel extends FollowUp {
  const FollowUpModel({required super.id});

  factory FollowUpModel.fromJson(Map<String, dynamic> json) =>
      FollowUpModel(id: json['id'] as int);

  Map<String, dynamic> toJson() => {'id': id};
}