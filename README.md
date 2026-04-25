# flutter_dio_client

A pre-configured Dio HTTP client for Flutter apps. Includes `DioClient` singleton, HTTP helper methods, and `DioNetworkConstants` — the network boilerplate you copy into every project, now in one dependency.

## Installation

```yaml
dependencies:
  flutter_dio_client: ^1.0.0
```

## Setup

### 1. Initialize at app startup

```dart
import 'package:flutter_dio_client/flutter_dio_client.dart';

void main() {
  DioClient.instance.create(
    baseUrl: 'https://api.example.com/v1/',
    headers: {
      DioNetworkConstants.accept: DioNetworkConstants.acceptType,
      'Accept-Language': 'en',
    },
  );
  runApp(const MyApp());
}
```

### 2. After login — inject token

```dart
DioClient.instance.update(
  baseUrl: 'https://api.example.com/v1/',
  token: accessToken,
);
```

### 3. Make API calls

```dart
// GET
final response = await getHttp('users/me');
final response = await getHttp('tours', queryParameters: {'category': 'adventure'});

// POST
final response = await postHttp('auth/login', {'email': '...', 'password': '...'});

// PATCH (auto multipart for FormData)
final response = await patchHttp('users/update-profile', formData);

// DELETE
final response = await deleteHttp('users/delete-account');
```

### 4. On logout

```dart
DioClient.instance.clear(baseUrl: 'https://api.example.com/v1/');
```

### 5. Cancel all requests

```dart
DioClient.instance.cancelAll();
```

## Use with `flutter_rx_base`

```yaml
dependencies:
  flutter_dio_client: ^1.0.0   # network layer
  flutter_rx_base: ^1.0.0      # data layer
  dio_ansi_logger: ^1.0.3      # logging
```

```dart
import 'package:flutter_dio_client/flutter_dio_client.dart';
import 'package:flutter_rx_base/flutter_rx_base.dart';

final class GetProfileApi {
  static final GetProfileApi _singleton = GetProfileApi._internal();
  GetProfileApi._internal();
  static GetProfileApi get instance => _singleton;

  Future<ProfileModel> getProfileApi() async {
    try {
      final response = await getHttp('users/me');
      if (response.statusCode == 200) {
        return ProfileModel.fromJson(response.data);
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      AnsiLog.error('GetProfile failed', error: error, tag: 'GetProfileApi');
      rethrow;
    }
  }
}
```

## What's included

| Class / Method | Description |
|---|---|
| `DioClient` | Singleton Dio client with ANSI logging |
| `DioClient.create()` | Setup at app startup |
| `DioClient.update()` | Inject Bearer token after login |
| `DioClient.clear()` | Reset on logout |
| `DioClient.cancelAll()` | Cancel all in-flight requests |
| `getHttp()` | GET request helper |
| `postHttp()` | POST request helper |
| `putHttp()` | PUT request helper |
| `patchHttp()` | PATCH request helper (auto multipart) |
| `deleteHttp()` | DELETE request helper |
| `DioNetworkConstants` | Common header key/value constants |
