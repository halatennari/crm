import 'package:equatable/equatable.dart';

class AppNotification extends Equatable {
  final int id;
  const AppNotification({required this.id});

  @override
  List<Object?> get props => [id];
}