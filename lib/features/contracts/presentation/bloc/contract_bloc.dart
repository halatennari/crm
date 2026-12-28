import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/contract.dart';
import '../../domain/usecases/get_contracts.dart';

part 'contract_event.dart';
part 'contract_state.dart';

class ContractBloc extends Bloc<ContractEvent, ContractState> {
  final GetContracts getContracts;
  ContractBloc(this.getContracts) : super(ContractInitial()) {
    on<ContractsRequested>((event, emit) async {
      emit(ContractLoading());
      try {
        emit(ContractLoaded(await getContracts()));
      } catch (e) {
        emit(ContractFailure(e.toString()));
      }
    });
  }
}