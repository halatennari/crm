import '../../domain/entities/deal.dart';

class DealModel extends Deal {
  const DealModel({required super.id});

  factory DealModel.fromJson(Map<String, dynamic> json) =>
      DealModel(id: json['id'] as int);

  Map<String, dynamic> toJson() => {'id': id};
}