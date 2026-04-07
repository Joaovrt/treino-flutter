import 'package:dio/dio.dart';
import 'package:first_flutter_application/core/storage/secure_storage.dart';

class ApiAuthInterceptor extends Interceptor {
  final SecureStorage _secureStorage;

  ApiAuthInterceptor(this._secureStorage);

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    final userId = await _secureStorage.getUserId();
    if (userId != null) {
      options.headers['Authorization'] = 'Bearer $userId';
    }
    handler.next(options);
  }
}