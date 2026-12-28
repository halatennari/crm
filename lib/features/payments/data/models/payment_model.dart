import '../../domain/entities/payment.dart';

class PaymentModel extends Payment {
  const PaymentModel({required super.id});

  factory PaymentModel.fromJson(Map<String, dynamic> json) =>
      PaymentModel(id: json['id'] as int);

  Map<String, dynamic> toJson() => {'id': id};
}