import 'package:equatable/equatable.dart';

class Customer extends Equatable {
  final int id;
  const Customer({required this.id});

  @override
  List<Object?> get props => [id];
}