part of 'invoice_bloc.dart';

sealed class InvoiceState extends Equatable {
  const InvoiceState();

  @override
  List<Object?> get props => [];
}

class InvoiceInitial extends InvoiceState {}

class InvoiceLoading extends InvoiceState {}

class InvoiceLoaded extends InvoiceState {
  final List<Invoice> items;
  const InvoiceLoaded(this.items);

  @override
  List<Object?> get props => [items];
}

class InvoiceFailure extends InvoiceState {
  final String message;
  const InvoiceFailure(this.message);

  @override
  List<Object?> get props => [message];
}