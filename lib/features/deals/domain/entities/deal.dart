import 'package:equatable/equatable.dart';

class Deal extends Equatable {
  final int id;
  const Deal({required this.id});

  @override
  List<Object?> get props => [id];
}