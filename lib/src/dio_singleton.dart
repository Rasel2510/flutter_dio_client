import 'package:dio/dio.dart';
import 'package:dio_ansi_logger/dio_ansi_logger.dart';

import 'network_constants.dart';

/// A singleton Dio HTTP client with built-in ANSI logging.
///
/// ## Setup
/// Call [DioClient.create] once at app startup (before login):
/// ```dart
/// DioClient.create(
///   baseUrl: 'https://api.example.com/v1/',
///   headers: {
///     DioNetworkConstants.accept: DioNetworkConstants.acceptType,
///   },
/// );
/// ```
///
/// After login, call [DioClient.update] to inject the auth token:
/// ```dart
/// DioClient.update(
///   baseUrl: 'https://api.example.com/v1/',
///   token: 'your_bearer_token',
/// );
/// ```
///
/// ## Making requests
/// Use the top-level helpers:
/// ```dart
/// final response = await getHttp('users/me');
/// final response = await postHttp('auth/login', {'email': '...', 'password': '...'});
/// ```
final class DioClient {
  static final DioClient _singleton = DioClient._internal();
  DioClient._internal();

  /// The global singleton instance.
  static DioClient get instance => _singleton;

  /// A shared [CancelToken] for cancelling all in-flight requests.
  static CancelToken cancelToken = CancelToken();

  late Dio _dio;

  /// The underlying [Dio] instance. Use top-level helpers instead.
  Dio get dio => _dio;

  // ─── Create ───────────────────────────────────────────────────────────────

  /// Creates the Dio instance with the given [baseUrl] and [headers].
  ///
  /// Call this once at app startup before any API calls.
  ///
  /// ```dart
  /// DioClient.create(
  ///   baseUrl: 'https://api.example.com/v1/',
  ///   headers: {
  ///     DioNetworkConstants.accept: DioNetworkConstants.acceptType,
  ///   },
  ///   connectTimeout: const Duration(seconds: 30),
  ///   receiveTimeout: const Duration(seconds: 30),
  /// );
  /// ```
  void create({
    required String baseUrl,
    Map<String, dynamic>? headers,
    Duration connectTimeout = const Duration(seconds: 100),
    Duration receiveTimeout = const Duration(seconds: 100),
  }) {
    AnsiLog.info('DioClient created → $baseUrl', tag: 'DioClient');
    _dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: connectTimeout,
        receiveTimeout: receiveTimeout,
        headers: headers ?? {},
      ),
    )..interceptors.add(const DioLogger());
  }

  // ─── Update (with auth token) ─────────────────────────────────────────────

  /// Updates the Dio instance with a Bearer [token] for authenticated requests.
  ///
  /// Call this after login:
  /// ```dart
  /// DioClient.update(
  ///   baseUrl: 'https://api.example.com/v1/',
  ///   token: accessToken,
  ///   extraHeaders: {
  ///     DioNetworkConstants.acceptLanguage: 'en',
  ///   },
  /// );
  /// ```
  void update({
    required String baseUrl,
    required String token,
    Map<String, dynamic>? extraHeaders,
    Duration connectTimeout = const Duration(seconds: 100),
    Duration receiveTimeout = const Duration(seconds: 100),
  }) {
    AnsiLog.info('DioClient updated with token', tag: 'DioClient');
    _dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        responseType: ResponseType.json,
        connectTimeout: connectTimeout,
        receiveTimeout: receiveTimeout,
        headers: {
          DioNetworkConstants.accept: DioNetworkConstants.acceptType,
          DioNetworkConstants.authorization: DioNetworkConstants.bearer(token),
          ...?extraHeaders,
        },
      ),
    )..interceptors.add(const DioLogger());
  }

  // ─── Clear (logout) ───────────────────────────────────────────────────────

  /// Resets Dio to an unauthenticated state.
  ///
  /// Call this on logout:
  /// ```dart
  /// DioClient.instance.clear(baseUrl: 'https://api.example.com/v1/');
  /// ```
  void clear({
    required String baseUrl,
    Map<String, dynamic>? headers,
  }) {
    AnsiLog.warning('DioClient cleared — token removed', tag: 'DioClient');
    create(baseUrl: baseUrl, headers: headers);
  }

  /// Cancels all in-flight requests and resets the [cancelToken].
  void cancelAll() {
    cancelToken.cancel('DioClient.cancelAll()');
    cancelToken = CancelToken();
    AnsiLog.warning('All requests cancelled', tag: 'DioClient');
  }
}
