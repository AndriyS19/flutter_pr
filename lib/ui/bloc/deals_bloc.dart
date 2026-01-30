import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../core/api/heimwatt_api_client.dart';
import '../../core/models/deal_model.dart';
import 'package:equatable/equatable.dart';

@singleton
class DealsBloc extends Bloc<DealsEvent, DealsState> {
  final HeimwattApiClient apiClient;

  DealsBloc(this.apiClient) : super(DealsInitial()) {
    on<LoadDealsEvent>(_onLoadDeals);
  }

  Future<void> _onLoadDeals(
      LoadDealsEvent event,
      Emitter<DealsState> emit,
      ) async {
    emit(DealsLoading());

    try {
      final result = await apiClient.searchDeals(
      );
      emit(DealsLoaded(result));
    } catch (e) {
      emit(DealsError(e.toString()));
    }
  }
}


abstract class DealsEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadDealsEvent extends DealsEvent {
}
abstract class DealsState extends Equatable {
  @override
  List<Object?> get props => [];
}

class DealsInitial extends DealsState {}

class DealsLoading extends DealsState {}

class DealsLoaded extends DealsState {
  final List<DealResponse> deals;

  DealsLoaded(this.deals);

  @override
  List<Object?> get props => [deals];
}

class DealsError extends DealsState {
  final String message;

  DealsError(this.message);

  @override
  List<Object?> get props => [message];
}
