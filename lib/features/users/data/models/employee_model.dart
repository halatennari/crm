import '../../domain/entities/employee.dart';

class EmployeeModel extends Employee {
  const EmployeeModel({required super.id});

  factory EmployeeModel.fromJson(Map<String, dynamic> json) =>
      EmployeeModel(id: json['id'] as int);

  Map<String, dynamic> toJson() => {'id': id};
}