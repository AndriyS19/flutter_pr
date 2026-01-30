import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../core/api/heimwatt_api_client.dart';
import '../../core/models/deal_model.dart';

@singleton
class DealBloc extends Bloc<DealEvent, DealState> {
  final HeimwattApiClient apiClient;

  DealBloc(this.apiClient) : super(DealInitial()) {
    on<LoadDealEvent>(_onLoadDeal);
  }

  Future<void> _onLoadDeal(
      LoadDealEvent event,
      Emitter<DealState> emit,
      ) async {
    emit(DealLoading());

    try {
      final deal = await apiClient.getDealById(
        event.dealId
      );

      emit(DealLoaded(deal));
    } catch (e) {
      emit(DealError(e.toString()));
    }
  }
}

abstract class DealState extends Equatable {
  @override
  List<Object?> get props => [];
}

class DealInitial extends DealState {}

class DealLoading extends DealState {}

class DealLoaded extends DealState {
  final DealResponse deal;

  DealLoaded(this.deal);

  @override
  List<Object?> get props => [deal];
}

class DealError extends DealState {
  final String message;

  DealError(this.message);

  @override
  List<Object?> get props => [message];
}

abstract class DealEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadDealEvent extends DealEvent {
  final String dealId;


  LoadDealEvent({
    required this.dealId,

  });

  @override
  List<Object?> get props => [dealId];
}