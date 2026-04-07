import 'package:first_flutter_application/core/auth/domain/usecases/check_auth_usecase.dart';
import 'package:first_flutter_application/core/auth/domain/usecases/login_auth_usecase.dart';
import 'package:first_flutter_application/core/auth/domain/usecases/logout_auth_usecase.dart';
import 'package:first_flutter_application/core/auth/presentation/cubits/auth_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AuthCubit extends Cubit<AuthState> {
  final CheckAuthUsecase checkAuthUsecase;
  final LogoutAuthUsecase logoutAuthUsecase;
  final LoginAuthUsecase loginAuthUsecase;

  AuthCubit(this.checkAuthUsecase, this.logoutAuthUsecase, this.loginAuthUsecase) : super(AuthInitial()) {
    checkAuth();
  }

  Future<void> checkAuth() async {
    final userId = await checkAuthUsecase();
    if (userId != null) {
      emit(Authenticated(userId));
    } else {
      emit(Unauthenticated());
    }
  }

  Future<void> login(String userId) async {
    await loginAuthUsecase(userId);
    emit(Authenticated(userId));
  }

  Future<void> logout() async {
    await logoutAuthUsecase();
    emit(Unauthenticated());
  }
}