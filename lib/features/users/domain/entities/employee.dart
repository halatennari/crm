import 'package:equatable/equatable.dart';

class Employee extends Equatable {
  final int id;
  const Employee({required this.id});

  @override
  List<Object?> get props => [id];
}