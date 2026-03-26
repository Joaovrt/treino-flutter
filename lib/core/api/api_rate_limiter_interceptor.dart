import 'dart:async';
import 'package:dio/dio.dart';

class ApiRateLimiterInterceptor extends Interceptor {
  final int maxRequestsPerSecond;
  final List<DateTime> _requestTimes = [];

  ApiRateLimiterInterceptor({required this.maxRequestsPerSecond});

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    final now = DateTime.now();

    _requestTimes.removeWhere((time) => now.difference(time).inSeconds >= 1);

    if (_requestTimes.length >= maxRequestsPerSecond) {
      final oldestRequest = _requestTimes.first;
      final timeSinceOldest = now.difference(oldestRequest).inMilliseconds;
      final minInterval = 1000 ~/ maxRequestsPerSecond;
      final delay = minInterval - timeSinceOldest;

      if (delay > 0) {
        await Future.delayed(Duration(milliseconds: delay));
      }
    }

    _requestTimes.add(DateTime.now());
    handler.next(options);
  }
}