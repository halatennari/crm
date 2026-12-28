import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/payment.dart';
import '../../domain/usecases/get_payments.dart';

part 'payment_event.dart';
part 'payment_state.dart';

class PaymentBloc extends Bloc<PaymentEvent, PaymentState> {
  final GetPayments getPayments;
  PaymentBloc(this.getPayments) : super(PaymentInitial()) {
    on<PaymentsRequested>((event, emit) async {
      emit(PaymentLoading());
      try {
        emit(PaymentLoaded(await getPayments()));
      } catch (e) {
        emit(PaymentFailure(e.toString()));
      }
    });
  }
}