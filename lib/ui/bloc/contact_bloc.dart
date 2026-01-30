import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:heimwatt_flutter/core/firebase/auth_service.dart';
import 'package:injectable/injectable.dart';

import '../../core/api/heimwatt_api_client.dart';
import '../../core/models/contact_model.dart';

@singleton
class ContactBloc extends Bloc<ContactEvent, ContactState> {
  final HeimwattApiClient apiClient;

  ContactBloc(this.apiClient) : super(ContactInitial()) {
    on<LoadCurrentContactEvent>(_onLoadCurrentContact);
  }

  Future<void> _onLoadCurrentContact(
    LoadCurrentContactEvent event,
    Emitter<ContactState> emit,
  ) async {
    if (state is ContactLoaded) {
      return;
    }
    emit(ContactLoading());

    try {
      // 1. Get contact_id from JWT claims
      final contactId = await AuthService.instance.getContactId();

      // 2. Call adapter /api/Contact/{id}
      final contact = await apiClient.getContactById(contactId);

      emit(ContactLoaded(contact));
    } catch (e) {
      emit(ContactError(e.toString()));
    }
  }
}

/// STATES

abstract class ContactState extends Equatable {
  @override
  List<Object?> get props => [];
}

class ContactInitial extends ContactState {}

class ContactLoading extends ContactState {}

class ContactLoaded extends ContactState {
  final ContactResponse contact;

  ContactLoaded(this.contact);

  @override
  List<Object?> get props => [contact];
}

class ContactError extends ContactState {
  final String message;

  ContactError(this.message);

  @override
  List<Object?> get props => [message];
}

/// EVENTS

abstract class ContactEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

/// Load the *current* logged in user’s contact
class LoadCurrentContactEvent extends ContactEvent {
  final List<String>? properties;
  final bool showLabels;

  LoadCurrentContactEvent({this.properties, this.showLabels = true});

  @override
  List<Object?> get props => [properties, showLabels];
}
