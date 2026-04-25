import 'package:dio/dio.dart';

import 'dio_singleton.dart';

/// Sends a GET request to [path] with optional [queryParameters].
///
/// ```dart
/// final response = await getHttp('users/me');
/// final response = await getHttp('tours', queryParameters: {'category': 'adventure'});
/// ```
Future<Response<dynamic>> getHttp(
  String path, {
  Map<String, dynamic>? queryParameters,
}) =>
    DioClient.instance.dio.get(
      path,
      queryParameters: queryParameters,
      cancelToken: DioClient.cancelToken,
    );

/// Sends a POST request to [path] with optional [data].
///
/// ```dart
/// final response = await postHttp('auth/login', {'email': '...', 'password': '...'});
/// ```
Future<Response<dynamic>> postHttp(String path, [dynamic data]) =>
    DioClient.instance.dio.post(
      path,
      data: data,
      cancelToken: DioClient.cancelToken,
    );

/// Sends a PUT request to [path] with optional [data].
///
/// ```dart
/// final response = await putHttp('users/update', {'name': 'John'});
/// ```
Future<Response<dynamic>> putHttp(String path, [dynamic data]) =>
    DioClient.instance.dio.put(
      path,
      data: data,
      cancelToken: DioClient.cancelToken,
    );

/// Sends a PATCH request to [path] with optional [data].
///
/// Automatically sets `multipart/form-data` content type if [data] is [FormData].
///
/// ```dart
/// final response = await patchHttp('users/update-profile', formData);
/// ```
Future<Response<dynamic>> patchHttp(String path, [dynamic data]) =>
    DioClient.instance.dio.patch(
      path,
      data: data,
      cancelToken: DioClient.cancelToken,
      options: data is FormData
          ? Options(contentType: 'multipart/form-data')
          : null,
    );

/// Sends a DELETE request to [path] with optional [data].
///
/// ```dart
/// final response = await deleteHttp('users/delete-account');
/// ```
Future<Response<dynamic>> deleteHttp(String path, [dynamic data]) =>
    DioClient.instance.dio.delete(
      path,
      data: data,
      cancelToken: DioClient.cancelToken,
    );
