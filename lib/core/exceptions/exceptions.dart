class ServerException implements Exception {
  final String message;
  ServerException([this.message = 'Server error occurred']);
}

class NetworkException implements Exception {
  final String message;
  NetworkException([this.message = 'No internet connection']);
}

class UnauthorizedException implements Exception {
  final String message;
  UnauthorizedException([this.message = 'Unauthorized access']);
}

class NotFoundException implements Exception {
  final String message;
  NotFoundException([this.message = 'Resource not found']);
}

class BadRequestException implements Exception {
  final String message;
  BadRequestException([this.message = 'Bad request']);
}

class CacheException implements Exception {
  final String message;
  CacheException([this.message = 'Cache error']);
}

class ValidationException implements Exception {
  final String message;
  final Map<String, dynamic>? errors;

  ValidationException([this.message = 'Validation failed', this.errors]);
}

class InvalidCredentialsException implements Exception {
  final String message;
  InvalidCredentialsException([this.message = 'Invalid credentials']);
}

class EmailAlreadyExistsException implements Exception {
  final String message;
  EmailAlreadyExistsException([this.message = 'Email already exists']);
}

class InsufficientBalanceException implements Exception {
  final String message;
  InsufficientBalanceException([this.message = 'Insufficient balance']);
}

class TransactionLimitExceededException implements Exception {
  final String message;
  TransactionLimitExceededException([
    this.message = 'Transaction limit exceeded',
  ]);
}

class RecipientNotFoundException implements Exception {
  final String message;
  RecipientNotFoundException([this.message = 'Recipient not found']);
}

class KYCRequiredException implements Exception {
  final String message;
  KYCRequiredException([this.message = 'KYC verification required']);
}
