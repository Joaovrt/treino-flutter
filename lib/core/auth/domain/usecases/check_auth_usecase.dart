import 'package:first_flutter_application/core/storage/secure_storage.dart';

class CheckAuthUsecase {
  final SecureStorage secureStorage;

  CheckAuthUsecase(this.secureStorage);

  Future<String?> call() async {
    return await secureStorage.getUserId();
  }
}