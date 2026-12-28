import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/invoice.dart';
import '../../domain/usecases/get_invoices.dart';

part 'invoice_event.dart';
part 'invoice_state.dart';

class InvoiceBloc extends Bloc<InvoiceEvent, InvoiceState> {
  final GetInvoices getInvoices;
  InvoiceBloc(this.getInvoices) : super(InvoiceInitial()) {
    on<InvoicesRequested>((event, emit) async {
      emit(InvoiceLoading());
      try {
        emit(InvoiceLoaded(await getInvoices()));
      } catch (e) {
        emit(InvoiceFailure(e.toString()));
      }
    });
  }
}