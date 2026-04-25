# Changelog

## 1.0.1

- Fixed pubspec.yaml description length (was too long for pub.dev)
- Added `example/` folder — fixes pub.dev documentation score

## 1.0.0

- Initial release 🎉
- `DioClient` — singleton Dio HTTP client with built-in `DioLogger` from `dio_ansi_logger`
  - `create()` — setup at app startup with base URL and headers
  - `update()` — inject Bearer token after login
  - `clear()` — reset to unauthenticated state on logout
  - `cancelAll()` — cancel all in-flight requests
- Top-level HTTP helpers with shared `CancelToken`:
  - `getHttp()` — GET with optional query parameters
  - `postHttp()` — POST with optional body
  - `putHttp()` — PUT with optional body
  - `patchHttp()` — PATCH, auto sets `multipart/form-data` for `FormData`
  - `deleteHttp()` — DELETE with optional body
- `DioNetworkConstants` — common header key/value constants
- Uses `AnsiLog` from `dio_ansi_logger` for colored lifecycle logging
