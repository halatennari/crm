import 'package:equatable/equatable.dart';

class Invoice extends Equatable {
  final int id;
  const Invoice({required this.id});

  @override
  List<Object?> get props => [id];
}