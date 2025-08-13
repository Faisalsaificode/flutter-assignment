import 'package:flutter_bloc/flutter_bloc.dart';

sealed class LoginEvent {}
class LoginEmailChanged extends LoginEvent {
  final String email;
  LoginEmailChanged(this.email);
}
class LoginPasswordChanged extends LoginEvent {
  final String password;
  LoginPasswordChanged(this.password);
}
class LoginSubmitted extends LoginEvent {}

sealed class LoginState {
  const LoginState();
}
class LoginInitial extends LoginState {
  final String email;
  final String password;
  const LoginInitial({this.email = '', this.password = ''});
}
class LoginLoading extends LoginState {}
class LoginSuccess extends LoginState {}
class LoginFailure extends LoginState {
  final String message;
  LoginFailure(this.message);
}

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  String _email = '';
  String _password = '';

  LoginBloc() : super(const LoginInitial()) {
    on<LoginEmailChanged>((e, emit) => _email = e.email);
    on<LoginPasswordChanged>((e, emit) => _password = e.password);
    on<LoginSubmitted>(_onSubmit);
  }

  Future<void> _onSubmit(LoginSubmitted event, Emitter<LoginState> emit) async {
    emit(LoginLoading());
    await Future.delayed(const Duration(milliseconds: 600));
    emit(LoginSuccess());
  }
}
