import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/customer.dart';
import '../../domain/usecases/get_customers.dart';

part 'customer_event.dart';
part 'customer_state.dart';

class CustomerBloc extends Bloc<CustomerEvent, CustomerState> {
  final GetCustomers getCustomers;
  CustomerBloc(this.getCustomers) : super(CustomerInitial()) {
    on<CustomersRequested>((event, emit) async {
      emit(CustomerLoading());
      try {
        emit(CustomerLoaded(await getCustomers()));
      } catch (e) {
        emit(CustomerFailure(e.toString()));
      }
    });
  }
}