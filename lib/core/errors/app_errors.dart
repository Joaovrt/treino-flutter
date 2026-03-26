abstract class AppError implements Exception {
  final String message;
  final String? code;
  final dynamic originalError;

  AppError(this.message, {this.code, this.originalError});

  @override
  String toString() => message;
}

class NetworkError extends AppError {
  NetworkError(super.message, {super.originalError}) : super(code: 'NETWORK_ERROR');
}

class ValidationError extends AppError {
  ValidationError(super.message, {super.originalError}) : super(code: 'VALIDATION_ERROR');
}

class UnknownError extends AppError {
  UnknownError(super.message, {super.originalError}) : super(code: 'UNKNOWN_ERROR');
}

abstract class ApiError extends AppError {
  final int? statusCode;

  ApiError(super.message, {this.statusCode, super.originalError}) : super(code: 'API_ERROR');
}

class BadRequestError extends ApiError {
  BadRequestError(super.message, {super.statusCode, super.originalError});
}

class UnauthorizedError extends ApiError {
  UnauthorizedError(super.message, {super.statusCode, super.originalError});
}

class ForbiddenError extends ApiError {
  ForbiddenError(super.message, {super.statusCode, super.originalError});
}

class NotFoundError extends ApiError {
  NotFoundError(super.message, {super.statusCode, super.originalError});
}

class ConflictError extends ApiError {
  ConflictError(super.message, {super.statusCode, super.originalError});
}

class TooManyRequestsError extends ApiError {
  TooManyRequestsError(super.message, {super.statusCode, super.originalError});
}

class InternalServerError extends ApiError {
  InternalServerError(super.message, {super.statusCode, super.originalError});
}

class GenericApiError extends ApiError {
  GenericApiError(super.message, {super.statusCode, super.originalError});
}