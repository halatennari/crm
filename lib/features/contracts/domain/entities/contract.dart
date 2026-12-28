import 'package:equatable/equatable.dart';

class Contract extends Equatable {
  final int id;
  const Contract({required this.id});

  @override
  List<Object?> get props => [id];
}