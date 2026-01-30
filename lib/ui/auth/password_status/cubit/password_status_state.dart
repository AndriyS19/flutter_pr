part of 'password_status_cubit.dart';

abstract class PasswordStatusState {}

class PasswordStatusInitial extends PasswordStatusState {} 

class PasswordStatusSuccess extends PasswordStatusState {}

class PasswordStatusError extends PasswordStatusState {}