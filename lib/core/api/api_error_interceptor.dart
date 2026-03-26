import 'package:dio/dio.dart';
import 'package:first_flutter_application/core/errors/app_errors.dart';

class AppErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final appError = _mapDioExceptionToAppError(err);
    handler.reject(err.copyWith(error: appError));
  }

  AppError _mapDioExceptionToAppError(DioException e) {
    if (e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.receiveTimeout ||
        e.type == DioExceptionType.sendTimeout) {
      return NetworkError('Timeout na conexão com a API', originalError: e);
    } else if (e.type == DioExceptionType.connectionError) {
      return NetworkError('Erro de conexão: verifique sua internet', originalError: e);
    } else if (e.response != null) {
      final statusCode = e.response?.statusCode;
      switch (statusCode) {
        case 400:
          return BadRequestError('Requisição malformada', statusCode: statusCode, originalError: e);
        case 401:
          return UnauthorizedError('Não autorizado: verifique suas credenciais', statusCode: statusCode, originalError: e);
        case 403:
          return ForbiddenError('Acesso proibido: sem permissão', statusCode: statusCode, originalError: e);
        case 404:
          return NotFoundError('Recurso não encontrado na API', statusCode: statusCode, originalError: e);
        case 409:
          return ConflictError('Conflito: recurso já existe ou conflito de estado', statusCode: statusCode, originalError: e);
        case 429:
          return TooManyRequestsError('Muitas requisições: aguarde antes de tentar novamente', statusCode: statusCode, originalError: e);
        case 500:
          return InternalServerError('Erro interno do servidor', statusCode: statusCode, originalError: e);
        default:
          return GenericApiError('Erro na API: ${e.response?.statusMessage ?? 'Desconhecido'}', statusCode: statusCode, originalError: e);
      }
    } else {
      return NetworkError('Erro de rede inesperado: ${e.message}', originalError: e);
    }
  }
}