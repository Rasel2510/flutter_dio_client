/// A pre-configured Dio HTTP client for Flutter apps.
///
/// Includes [DioClient] singleton, HTTP helper methods, and
/// [DioNetworkConstants] — the network boilerplate you copy into
/// every project, now in one dependency.
///
/// ## Quick Start
///
/// ### 1. Setup at app start
/// ```dart
/// import 'package:flutter_dio_client/flutter_dio_client.dart';
///
/// void main() {
///   DioClient.instance.create(
///     baseUrl: 'https://api.example.com/v1/',
///     headers: {
///       DioNetworkConstants.accept: DioNetworkConstants.acceptType,
///     },
///   );
///   runApp(const MyApp());
/// }
/// ```
///
/// ### 2. After login — inject token
/// ```dart
/// DioClient.instance.update(
///   baseUrl: 'https://api.example.com/v1/',
///   token: accessToken,
/// );
/// ```
///
/// ### 3. Make API calls
/// ```dart
/// final response = await getHttp('users/me');
/// final response = await postHttp('auth/login', data);
/// final response = await patchHttp('users/update-profile', formData);
/// final response = await deleteHttp('users/delete-account');
/// ```
///
/// ### 4. On logout
/// ```dart
/// DioClient.instance.clear(baseUrl: 'https://api.example.com/v1/');
/// ```
library flutter_dio_client;

export 'src/dio_singleton.dart';
export 'src/http_helpers.dart';
export 'src/network_constants.dart';
