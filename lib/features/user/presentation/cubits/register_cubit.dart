import 'package:first_flutter_application/core/utils/validators.dart';
import 'package:first_flutter_application/features/user/domain/usecases/register_usecase.dart';
import 'package:first_flutter_application/features/user/presentation/cubits/register_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RegisterCubit extends Cubit<RegisterState> {
  final RegisterUsecase registerUsecase;

  RegisterCubit(this.registerUsecase) : super(RegisterFormState('', '', '', null, null, null));

  void updateEmail(String email) {
    final currentState = state as RegisterFormState;
    final emailError = EmailValidator.validate(email);
    emit(RegisterFormState(email, currentState.password, currentState.confirmPassword, emailError, currentState.passwordError, currentState.confirmPasswordError));
  }

  void updatePassword(String password) {
    final currentState = state as RegisterFormState;
    final passwordError = PasswordValidator.validateWithLength(password, 6);
    final confirmPasswordError = ConfirmPasswordValidator.validate(currentState.confirmPassword, password);
    emit(RegisterFormState(currentState.email, password, currentState.confirmPassword, currentState.emailError, passwordError, confirmPasswordError));
  }

  void updateConfirmPassword(String confirmPassword) {
    final currentState = state as RegisterFormState;
    final confirmPasswordError = ConfirmPasswordValidator.validate(confirmPassword, currentState.password);
    emit(RegisterFormState(currentState.email, currentState.password, confirmPassword, currentState.emailError, currentState.passwordError, confirmPasswordError));
  }

  Future<void> register() async {
    final currentState = state as RegisterFormState;
    if (!currentState.isFormValid) return;

    emit(RegisterLoadingState());
    try {
      final user = await registerUsecase(currentState.email, currentState.password, currentState.confirmPassword);
      emit(RegisterSuccessState(user));
    } catch (e) {
      emit(RegisterErrorState(e.toString(), currentState.email, currentState.password, currentState.confirmPassword));
    }
  }
}