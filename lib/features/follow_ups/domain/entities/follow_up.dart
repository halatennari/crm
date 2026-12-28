import 'package:equatable/equatable.dart';

class FollowUp extends Equatable {
  final int id;
  const FollowUp({required this.id});

  @override
  List<Object?> get props => [id];
}