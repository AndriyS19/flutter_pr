import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@singleton
class ServerErrorCubit extends Cubit<String?> {
  ServerErrorCubit() : super('');

  void setServerError(String message) {
    emit(message);
    Future.delayed(const Duration(seconds: 2));
    emit(null);
  }
}