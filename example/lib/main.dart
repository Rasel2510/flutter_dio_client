import 'package:flutter/material.dart';
import 'package:flutter_dio_client/flutter_dio_client.dart';

void main() {
  // Initialize DioClient at app startup
  DioClient.instance.create(
    baseUrl: 'https://api.example.com/v1/',
    headers: {
      DioNetworkConstants.accept: DioNetworkConstants.acceptType,
    },
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'flutter_dio_client Example',
      theme: ThemeData(colorSchemeSeed: Colors.blue),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String _status = 'Press a button to make a request';
  bool _loading = false;

  Future<void> _get() async {
    setState(() { _loading = true; _status = 'Making GET request...'; });
    try {
      final response = await getHttp('users/me');
      setState(() => _status = 'GET ✅ Status: ${response.statusCode}');
    } catch (e) {
      setState(() => _status = 'GET ❌ Error: $e');
    } finally {
      setState(() => _loading = false);
    }
  }

  Future<void> _post() async {
    setState(() { _loading = true; _status = 'Making POST request...'; });
    try {
      final response = await postHttp('auth/login', {
        'email': 'user@example.com',
        'password': 'password123',
      });
      setState(() => _status = 'POST ✅ Status: ${response.statusCode}');
    } catch (e) {
      setState(() => _status = 'POST ❌ Error: $e');
    } finally {
      setState(() => _loading = false);
    }
  }

  void _injectToken() {
    DioClient.instance.update(
      baseUrl: 'https://api.example.com/v1/',
      token: 'your_bearer_token_here',
    );
    setState(() => _status = 'Token injected ✅');
  }

  void _clear() {
    DioClient.instance.clear(baseUrl: 'https://api.example.com/v1/');
    setState(() => _status = 'Client cleared ✅ — token removed');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('flutter_dio_client')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(_status, textAlign: TextAlign.center),
            ),
            const SizedBox(height: 32),
            if (_loading) const Center(child: CircularProgressIndicator()),
            if (!_loading) ...[
              ElevatedButton(onPressed: _get, child: const Text('GET  →  getHttp()')),
              const SizedBox(height: 12),
              ElevatedButton(onPressed: _post, child: const Text('POST  →  postHttp()')),
              const SizedBox(height: 12),
              OutlinedButton(onPressed: _injectToken, child: const Text('Inject Token  →  DioClient.update()')),
              const SizedBox(height: 12),
              OutlinedButton(onPressed: _clear, child: const Text('Clear Token  →  DioClient.clear()')),
            ],
          ],
        ),
      ),
    );
  }
}
