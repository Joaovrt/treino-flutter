import 'package:first_flutter_application/features/user/domain/entities/user.dart';

abstract class RegisterState {}

class RegisterInitialState extends RegisterState {}

class RegisterFormState extends RegisterState {
  final String email;
  final String password;
  final String confirmPassword;
  final String? emailError;
  final String? passwordError;
  final String? confirmPasswordError;

  RegisterFormState(this.email, this.password, this.confirmPassword, this.emailError, this.passwordError, this.confirmPasswordError);

  bool get isFormValid => emailError == null && passwordError == null && confirmPasswordError == null && email.isNotEmpty && password.isNotEmpty && confirmPassword.isNotEmpty;
}

class RegisterLoadingState extends RegisterState {}

class RegisterSuccessState extends RegisterState {
  final UserEntity user;

  RegisterSuccessState(this.user);
}

class RegisterErrorState extends RegisterFormState {
  final String error;

  RegisterErrorState(this.error, String email, String password, String confirmPassword, {String? emailError, String? passwordError, String? confirmPasswordError}) : super(email, password, confirmPassword, emailError, passwordError, confirmPasswordError);
}