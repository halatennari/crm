import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/deal.dart';
import '../../domain/usecases/get_deals.dart';

part 'deal_event.dart';
part 'deal_state.dart';

class DealBloc extends Bloc<DealEvent, DealState> {
  final GetDeals getDeals;
  DealBloc(this.getDeals) : super(DealInitial()) {
    on<DealsRequested>((event, emit) async {
      emit(DealLoading());
      try {
        emit(DealLoaded(await getDeals()));
      } catch (e) {
        emit(DealFailure(e.toString()));
      }
    });
  }
}