import 'package:flutter_bloc/flutter_bloc.dart';

part 'password_status_state.dart';

class PasswordStatusCubit extends Cubit<PasswordStatusState> {
  PasswordStatusCubit() : super(PasswordStatusInitial());

  void checkStatus(bool isSuccess) {
    if (isSuccess) {
      emit(PasswordStatusSuccess());
    } else {
      emit(PasswordStatusError());
    }
  }
}