import '../../domain/entities/invoice.dart';

class InvoiceModel extends Invoice {
  const InvoiceModel({required super.id});

  factory InvoiceModel.fromJson(Map<String, dynamic> json) =>
      InvoiceModel(id: json['id'] as int);

  Map<String, dynamic> toJson() => {'id': id};
}