import '../../domain/entities/contract.dart';

class ContractModel extends Contract {
  const ContractModel({required super.id});

  factory ContractModel.fromJson(Map<String, dynamic> json) =>
      ContractModel(id: json['id'] as int);

  Map<String, dynamic> toJson() => {'id': id};
}