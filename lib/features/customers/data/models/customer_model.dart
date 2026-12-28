import '../../domain/entities/customer.dart';

class CustomerModel extends Customer {
  const CustomerModel({required super.id});

  factory CustomerModel.fromJson(Map<String, dynamic> json) =>
      CustomerModel(id: json['id'] as int);

  Map<String, dynamic> toJson() => {'id': id};
}