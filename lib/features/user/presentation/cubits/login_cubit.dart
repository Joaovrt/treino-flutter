import 'package:first_flutter_application/core/utils/validators.dart';
import 'package:first_flutter_application/features/user/domain/usecases/login_usecase.dart';
import 'package:first_flutter_application/features/user/presentation/cubits/login_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginCubit extends Cubit<LoginState> {
  final LoginUsecase loginUsecase;

  LoginCubit(this.loginUsecase) : super(LoginFormState('', '', null, null));

  void updateEmail(String email) {
    final currentState = state as LoginFormState;
    final emailError = EmailValidator.validate(email);
    emit(LoginFormState(email, currentState.password, emailError, currentState.passwordError));
  }

  void updatePassword(String password) {
    final currentState = state as LoginFormState;
    final passwordError = PasswordValidator.validate(password);
    emit(LoginFormState(currentState.email, password, currentState.emailError, passwordError));
  }

  Future<void> login() async {
    final currentState = state as LoginFormState;
    if (!currentState.isFormValid) return;

    emit(LoginLoadingState());
    try {
      final user = await loginUsecase(currentState.email, currentState.password);
      emit(LoginSuccessState(user));
    } catch (e) {
      emit(LoginErrorState(e.toString(), currentState.email, currentState.password));
    }
  }
}