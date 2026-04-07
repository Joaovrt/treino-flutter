import 'package:first_flutter_application/features/user/domain/entities/user.dart';

abstract class LoginState {}

class LoginInitialState extends LoginState {}

class LoginFormState extends LoginState {
  final String email;
  final String password;
  final String? emailError;
  final String? passwordError;

  LoginFormState(this.email, this.password, this.emailError, this.passwordError);

  bool get isFormValid => emailError == null && passwordError == null && email.isNotEmpty && password.isNotEmpty;
}

class LoginLoadingState extends LoginState {}

class LoginSuccessState extends LoginState {
  final UserEntity user;

  LoginSuccessState(this.user);
}

class LoginErrorState extends LoginFormState {
  final String error;

  LoginErrorState(this.error, String email, String password, {String? emailError, String? passwordError}) : super(email, password, emailError, passwordError);
}