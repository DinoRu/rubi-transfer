/// Client API principal avec Dio
///
/// Gère toutes les requêtes HTTP avec intercepteurs, refresh token,
/// retry logic, et error handling.
library;

import 'package:dio/dio.dart';
import 'package:logger/logger.dart';

import 'api_config.dart';
import '../api/api_endpoints.dart';
import '../exceptions/app_exception.dart';
import '../storage/secure_storage.dart';

/// Client API singleton
class ApiClient {
  static final ApiClient _instance = ApiClient._internal();
  factory ApiClient() => _instance;

  late final Dio _dio;
  late final Logger _logger;
  final SecureStorage _storage = SecureStorage();

  ApiClient._internal() {
    _logger = Logger(
      printer: PrettyPrinter(
        methodCount: 0,
        errorMethodCount: 5,
        lineLength: 50,
        colors: true,
        printEmojis: true,
      ),
    );

    _dio = Dio(
      BaseOptions(
        baseUrl: ApiConfig.fullBaseUrl,
        connectTimeout: ApiConfig.connectTimeout,
        receiveTimeout: ApiConfig.receiveTimeout,
        sendTimeout: ApiConfig.sendTimeout,
        headers: ApiConfig.defaultHeaders,
        // ❗ Très important :
        // On considère SEULEMENT 200–299 comme succès.
        // Tous les 4xx/5xx deviennent des erreurs (onError),
        // ce qui évite de parser ApiResponse sur les réponses d'erreur.
        validateStatus: (status) =>
            status != null && status >= 200 && status < 300,
      ),
    );

    _initializeInterceptors();
  }

  /// Obtenir l'instance Dio (pour retrofit ou usage direct)
  Dio get dio => _dio;

  // ---------------------------------------------------------------------------
  //                                  INTERCEPTORS
  // ---------------------------------------------------------------------------

  void _initializeInterceptors() {
    _dio.interceptors.addAll([
      _loggingInterceptor(),
      _authInterceptor(),
      _tokenRefreshInterceptor(),
      _errorHandlingInterceptor(),
      _retryInterceptor(),
    ]);
  }

  /// Intercepteur de logging
  Interceptor _loggingInterceptor() {
    return InterceptorsWrapper(
      onRequest: (options, handler) {
        _logger.d(
          '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━\n'
          '📤 REQUEST\n'
          'Method: ${options.method}\n'
          'URL: ${options.uri}\n'
          'Headers: ${options.headers}\n'
          '${ApiConfig.logRequestBody && options.data != null ? 'Body: ${options.data}\n' : ''}'
          '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━',
        );
        handler.next(options);
      },
      onResponse: (response, handler) {
        _logger.i(
          '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━\n'
          '📥 RESPONSE\n'
          'Status: ${response.statusCode}\n'
          'URL: ${response.requestOptions.uri}\n'
          '${ApiConfig.logResponseBody ? 'Body: ${response.data}\n' : ''}'
          '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━',
        );
        handler.next(response);
      },
      onError: (error, handler) {
        _logger.e(
          '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━\n'
          '❌ ERROR\n'
          'Type: ${error.type}\n'
          'URL: ${error.requestOptions.uri}\n'
          'Message: ${error.message}\n'
          'Response: ${error.response?.data}\n'
          '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━',
        );
        handler.next(error);
      },
    );
  }

  /// Intercepteur d'authentification (ajout du token)
  Interceptor _authInterceptor() {
    return InterceptorsWrapper(
      onRequest: (options, handler) async {
        // Endpoints publics (pas de token)
        final publicEndpoints = [
          ApiEndpoints.login,
          ApiEndpoints.register,
          ApiEndpoints.refreshToken,
          ApiEndpoints.resetPassword,
        ];

        if (publicEndpoints.contains(options.path)) {
          return handler.next(options);
        }

        final token = await _storage.getAccessToken();
        if (token != null) {
          options.headers[ApiConfig.authHeaderKey] =
              '${ApiConfig.authTokenPrefix} $token';
        }

        handler.next(options);
      },
    );
  }

  /// Intercepteur de refresh token automatique
  ///
  /// Il intercepte les 401, tente un refresh,
  /// puis rejoue la requête avec le nouveau token.
  Interceptor _tokenRefreshInterceptor() {
    return QueuedInterceptorsWrapper(
      onError: (error, handler) async {
        final statusCode = error.response?.statusCode;

        // On ne gère ici que les 401
        if (statusCode == 401 &&
            !error.requestOptions.path.contains(ApiEndpoints.refreshToken)) {
          _logger.w('🔄 401 reçu, tentative de refresh token...');

          try {
            final newAccessToken = await _refreshToken();

            if (newAccessToken != null) {
              _logger.i('✅ Refresh token réussi, on rejoue la requête');

              // Cloner la requête originale
              final RequestOptions requestOptions = error.requestOptions;

              // Mettre à jour le header Authorization
              requestOptions.headers[ApiConfig.authHeaderKey] =
                  '${ApiConfig.authTokenPrefix} $newAccessToken';

              // Rejouer la requête
              final Response response = await _dio.fetch(requestOptions);
              return handler.resolve(response);
            } else {
              _logger.w('⚠️ Refresh token a échoué (null retourné)');
              // On nettoie les tokens
              await _storage.clearTokens();
              return handler.next(error);
            }
          } catch (e) {
            _logger.e('❌ Exception pendant le refresh token: $e');
            await _storage.clearTokens();
            return handler.next(error);
          }
        }

        // Pas un 401 ou refresh déjà tenté → on laisse passer
        handler.next(error);
      },
    );
  }

  /// Intercepteur de gestion d'erreurs applicatives
  Interceptor _errorHandlingInterceptor() {
    return InterceptorsWrapper(
      onError: (error, handler) {
        // On transforme TOUTES les erreurs Dio en AppException
        final exception = AppException.fromDioError(error);
        handler.reject(
          DioException(
            requestOptions: error.requestOptions,
            error: exception,
            type: error.type,
            response: error.response,
          ),
        );
      },
    );
  }

  /// Intercepteur de retry automatique
  Interceptor _retryInterceptor() {
    return InterceptorsWrapper(
      onError: (error, handler) async {
        // Retry uniquement pour les timeouts et erreurs de connexion
        if (error.type == DioExceptionType.connectionTimeout ||
            error.type == DioExceptionType.receiveTimeout ||
            error.type == DioExceptionType.connectionError) {
          final retryCount = error.requestOptions.extra['retryCount'] ?? 0;

          if (retryCount < ApiConfig.maxRetries) {
            _logger.w('🔁 Retry ${retryCount + 1}/${ApiConfig.maxRetries}...');

            await Future.delayed(ApiConfig.retryDelay * (retryCount + 1));

            error.requestOptions.extra['retryCount'] = retryCount + 1;

            try {
              final response = await _dio.fetch(error.requestOptions);
              return handler.resolve(response);
            } catch (e) {
              if (e is DioException) {
                return handler.reject(e);
              }
            }
          }
        }

        handler.next(error);
      },
    );
  }

  // ---------------------------------------------------------------------------
  //                               TOKEN REFRESH
  // ---------------------------------------------------------------------------

  /// Rafraîchir le token d'accès
  ///
  /// Retourne le **nouvel accessToken** ou `null` si échec.
  Future<String?> _refreshToken() async {
    try {
      final refreshToken = await _storage.getRefreshToken();
      if (refreshToken == null) {
        _logger.w('⚠️ Aucun refresh token en storage');
        return null;
      }

      _logger.d('🔄 Appel API refresh token...');

      final response = await _dio.post(
        ApiEndpoints.refreshToken,
        data: {'refresh_token': refreshToken},
      );

      // Ici, grâce à validateStatus (200–299), si le backend renvoie 4xx,
      // on tombe directement dans onError + AppException.
      // Donc si on arrive ici, on est en 2xx.

      if (response.data is! Map) {
        _logger.e('❌ Format de réponse refresh inattendu: ${response.data}');
        return null;
      }

      final Map<String, dynamic> body = Map<String, dynamic>.from(
        response.data as Map,
      );

      // Si ton backend wrappe comme :
      // { "success": true, "data": { ... } }
      if (body['success'] == true && body['data'] != null) {
        final data = Map<String, dynamic>.from(body['data'] as Map);

        final accessToken = data['access_token'] as String?;
        final newRefreshToken = data['refresh_token'] as String?;

        if (accessToken == null || newRefreshToken == null) {
          _logger.e('❌ access_token ou refresh_token manquant dans data');
          return null;
        }

        await _storage.saveAccessToken(accessToken);
        await _storage.saveRefreshToken(newRefreshToken);

        _logger.i('✅ Tokens mis à jour via refresh');
        return accessToken;
      }

      _logger.e('❌ Réponse refresh sans success=true ou data=null: $body');
      return null;
    } on DioException catch (e) {
      // Ici, grâce à _errorHandlingInterceptor, e.error est déjà un AppException
      _logger.e('❌ Erreur Dio pendant refresh token', error: e.error);
      return null;
    } catch (e) {
      _logger.e('❌ Exception inattendue pendant refresh token: $e');
      return null;
    }
  }

  // ---------------------------------------------------------------------------
  //                              MÉTHODES HTTP
  // ---------------------------------------------------------------------------

  /// GET request
  Future<Response<T>> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      return await _dio.get<T>(
        path,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  /// POST request
  Future<Response<T>> post<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      return await _dio.post<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  /// PUT request
  Future<Response<T>> put<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      return await _dio.put<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  /// PATCH request
  Future<Response<T>> patch<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      return await _dio.patch<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  /// DELETE request
  Future<Response<T>> delete<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      return await _dio.delete<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  // ---------------------------------------------------------------------------
  //                             ERROR HANDLING
  // ---------------------------------------------------------------------------

  /// Gérer les erreurs
  AppException _handleError(DioException error) {
    if (error.error is AppException) {
      return error.error as AppException;
    }
    return AppException.fromDioError(error);
  }

  // ---------------------------------------------------------------------------
  //                                CLEANUP
  // ---------------------------------------------------------------------------

  /// Fermer le client
  void dispose() {
    _dio.close(force: true);
  }
}
