import 'dart:async';
import 'package:dio/dio.dart';

class ApiRateLimiterInterceptor extends Interceptor {
  final int maxRequests;
  final int seconds;
  final List<DateTime> _requestTimes = [];

  ApiRateLimiterInterceptor({required this.maxRequests, required this.seconds});

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final now = DateTime.now();

    _requestTimes.removeWhere(
      (time) => now.difference(time).inSeconds >= seconds,
    );

    if (_requestTimes.length >= maxRequests) {
      final oldestRequest = _requestTimes.first;
      final timeToWait =
          Duration(seconds: seconds) - now.difference(oldestRequest);

      if (timeToWait > Duration.zero) {
        await Future.delayed(timeToWait);
      }
    }

    _requestTimes.add(DateTime.now());
    handler.next(options);
  }
}
