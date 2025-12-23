/// Wrappers de réponse API
///
/// Format standardisé pour toutes les réponses de l'API
library;

import 'package:freezed_annotation/freezed_annotation.dart';

part 'api_response.freezed.dart';
part 'api_response.g.dart';

/// Réponse API générique avec data
@Freezed(genericArgumentFactories: true)
class ApiResponse<T> with _$ApiResponse<T> {
  const factory ApiResponse({
    required bool success,
    required String message,
    T? data,
    @JsonKey(name: 'error_code') String? errorCode,
  }) = _ApiResponse<T>;

  factory ApiResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Object?) fromJsonT,
  ) => _$ApiResponseFromJson(json, fromJsonT);
}

/// Réponse paginée
@Freezed(genericArgumentFactories: true)
class PaginatedResponse<T> with _$PaginatedResponse<T> {
  const factory PaginatedResponse({
    required List<T> data,
    required PaginationMeta meta,
  }) = _PaginatedResponse<T>;

  factory PaginatedResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Object?) fromJsonT,
  ) => _$PaginatedResponseFromJson(json, fromJsonT);

  const PaginatedResponse._();

  bool get hasResults => data.isNotEmpty;
  int get itemCount => data.length;
}

@freezed
class PaginationMeta with _$PaginationMeta {
  const factory PaginationMeta({
    required int page,
    @JsonKey(name: 'page_size') required int pageSize,
    required int total,
    @JsonKey(name: 'total_pages') required int totalPages,
    @JsonKey(name: 'has_previous') required bool hasPrevious,
    @JsonKey(name: 'has_next') required bool hasNext,
  }) = _PaginationMeta;

  factory PaginationMeta.fromJson(Map<String, dynamic> json) =>
      _$PaginationMetaFromJson(json);
}

/// Réponse de succès simple
@freezed
class SuccessResponse with _$SuccessResponse {
  const factory SuccessResponse({
    required bool success,
    required String message,
  }) = _SuccessResponse;

  factory SuccessResponse.fromJson(Map<String, dynamic> json) =>
      _$SuccessResponseFromJson(json);
}

/// Réponse d'erreur
@freezed
class ErrorResponse with _$ErrorResponse {
  const factory ErrorResponse({
    required bool success,
    required String message,
    @JsonKey(name: 'error_code') String? errorCode,
    Map<String, dynamic>? errors, // Pour les erreurs de validation
    List<String>? details,
  }) = _ErrorResponse;

  factory ErrorResponse.fromJson(Map<String, dynamic> json) =>
      _$ErrorResponseFromJson(json);

  const ErrorResponse._();

  /// Obtenir le premier message d'erreur
  String get firstError {
    if (errors != null && errors!.isNotEmpty) {
      final firstKey = errors!.keys.first;
      final value = errors![firstKey];
      if (value is List && value.isNotEmpty) {
        return value.first.toString();
      }
      return value.toString();
    }
    if (details != null && details!.isNotEmpty) {
      return details!.first;
    }
    return message;
  }

  /// Obtenir les erreurs pour un champ
  List<String>? getFieldErrors(String field) {
    if (errors == null) return null;
    final fieldErrors = errors![field];
    if (fieldErrors is List) {
      return fieldErrors.cast<String>();
    }
    return null;
  }
}
