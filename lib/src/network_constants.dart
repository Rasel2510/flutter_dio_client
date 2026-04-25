/// Common HTTP header key constants used when configuring [DioSingleton].
///
/// Pass these into your [BaseOptions.headers] map:
/// ```dart
/// DioClient.create(
///   baseUrl: 'https://api.example.com/v1/',
///   headers: {
///     DioNetworkConstants.accept: DioNetworkConstants.acceptType,
///   },
/// );
/// ```
final class DioNetworkConstants {
  DioNetworkConstants._();

  /// `Accept` header key.
  static const String accept = 'Accept';

  /// `Accept-Language` header key.
  static const String acceptLanguage = 'Accept-Language';

  /// `Authorization` header key.
  static const String authorization = 'Authorization';

  /// `content-Type` header key.
  static const String contentType = 'content-Type';

  /// Standard JSON accept type value — `application/json`.
  static const String acceptType = 'application/json';

  /// Builds a Bearer authorization header value.
  ///
  /// ```dart
  /// DioNetworkConstants.bearer(token) // → "Bearer abc123"
  /// ```
  static String bearer(String token) => 'Bearer $token';
}
