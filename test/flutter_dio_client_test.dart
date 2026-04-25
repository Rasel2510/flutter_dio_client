import 'package:flutter_dio_client/flutter_dio_client.dart';
import 'package:test/test.dart';

void main() {
  group('DioNetworkConstants', () {
    test('accept is correct', () {
      expect(DioNetworkConstants.accept, equals('Accept'));
    });

    test('authorization is correct', () {
      expect(DioNetworkConstants.authorization, equals('Authorization'));
    });

    test('acceptType is correct', () {
      expect(DioNetworkConstants.acceptType, equals('application/json'));
    });

    test('bearer builds correct value', () {
      expect(DioNetworkConstants.bearer('abc123'), equals('Bearer abc123'));
    });
  });

  group('DioClient', () {
    test('instance is singleton', () {
      expect(DioClient.instance, same(DioClient.instance));
    });

    test('create sets up dio instance', () {
      DioClient.instance.create(
        baseUrl: 'https://api.example.com/v1/',
        headers: {
          DioNetworkConstants.accept: DioNetworkConstants.acceptType,
        },
      );
      expect(DioClient.instance.dio, isNotNull);
      expect(DioClient.instance.dio.options.baseUrl,
          equals('https://api.example.com/v1/'));
    });

    test('update sets base url and auth header', () {
      DioClient.instance.update(
        baseUrl: 'https://api.example.com/v1/',
        token: 'test_token_123',
      );
      expect(
        DioClient.instance.dio.options.headers[DioNetworkConstants.authorization],
        equals('Bearer test_token_123'),
      );
    });

    test('clear resets to unauthenticated state', () {
      DioClient.instance.update(
        baseUrl: 'https://api.example.com/v1/',
        token: 'test_token',
      );
      DioClient.instance.clear(baseUrl: 'https://api.example.com/v1/');
      expect(
        DioClient.instance.dio.options.headers[DioNetworkConstants.authorization],
        isNull,
      );
    });

    test('cancelAll resets cancel token', () {
      final oldToken = DioClient.cancelToken;
      DioClient.instance.cancelAll();
      expect(DioClient.cancelToken, isNot(same(oldToken)));
    });
  });
}
