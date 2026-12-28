import 'package:equatable/equatable.dart';

class Payment extends Equatable {
  final int id;
  const Payment({required this.id});

  @override
  List<Object?> get props => [id];
}