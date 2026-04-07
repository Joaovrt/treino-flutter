import 'package:first_flutter_application/core/auth/presentation/cubits/auth_cubit.dart';
import 'package:first_flutter_application/features/user/domain/entities/user.dart';
import 'package:first_flutter_application/features/user/domain/repositories/user_repository.dart';
import 'package:first_flutter_application/features/user/data/datasources/user_remote_datasource.dart';

class UserRepositoryImpl implements UserRepository {
  final UserRemoteDatasource remoteDatasource;
  final AuthCubit authCubit;

  UserRepositoryImpl(this.remoteDatasource, this.authCubit);

  @override
  Future<UserEntity> login(String email, String password) async {
    final userModel = await remoteDatasource.login(email, password);
    await authCubit.login(userModel.id);
    return UserEntity(
      id: userModel.id,
      email: userModel.email,
    );
  }

  @override
  Future<UserEntity> register(String email, String password, String confirmPassword) async {
    final userModel = await remoteDatasource.register(email, password);
    return UserEntity(
      id: userModel.id,
      email: userModel.email,
    );
  }
}