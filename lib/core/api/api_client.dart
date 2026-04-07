import 'package:dio/dio.dart';
import 'package:first_flutter_application/core/api/api_error_interceptor.dart';
import 'package:first_flutter_application/core/api/api_rate_limiter_interceptor.dart';
import 'package:first_flutter_application/core/api/api_auth_interceptor.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiClient {
  final ApiAuthInterceptor _authInterceptor;

  ApiClient(this._authInterceptor);

  Dio getDio() {
    Dio dio = Dio();
    dio.options.baseUrl = dotenv.env['API_URL'] ?? '';
    dio.interceptors.add(_authInterceptor);
    dio.interceptors.add(AppErrorInterceptor());
    dio.interceptors.add(ApiRateLimiterInterceptor(maxRequests: 1, seconds: 5));
    return dio;
  }
}
