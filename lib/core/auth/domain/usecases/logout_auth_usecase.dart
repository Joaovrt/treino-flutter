import 'package:first_flutter_application/core/storage/secure_storage.dart';

class LogoutAuthUsecase {
  final SecureStorage secureStorage;

  LogoutAuthUsecase(this.secureStorage);

  Future<void> call() async {
    await secureStorage.deleteUserId();
  }
}