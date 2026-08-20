import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http_mock_adapter/http_mock_adapter.dart';
import 'package:retrogame_mobile/core/network/auth_interceptor.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  late Dio dio;
  late DioAdapter adapter;

  late RequestOptions capturedOptions;

  setUp(() {
    dio = Dio(BaseOptions(baseUrl: 'https://retrogame.test'));
    adapter = DioAdapter(dio: dio);
    dio.httpClientAdapter = adapter;
    dio.interceptors.add(AuthInterceptor());
    // Captures the request as it leaves AuthInterceptor, so tests can check
    // which headers it added without relying on adapter internals.
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          capturedOptions = options;
          handler.next(options);
        },
      ),
    );
    AuthInterceptor.onTokenExpired = null;
  });

  group('AuthInterceptor.onRequest', () {
    test('adds Authorization header when a token is stored', () async {
      SharedPreferences.setMockInitialValues({authTokenPrefsKey: 'my-token'});
      adapter.onGet('/api/cabinet/profile', (server) => server.reply(200, {}));

      await dio.get<void>('/api/cabinet/profile');

      expect(capturedOptions.headers['Authorization'], 'Bearer my-token');
    });

    test(
      'sends no Authorization header when there is no stored token',
      () async {
        SharedPreferences.setMockInitialValues({});
        adapter.onGet(
          '/api/our-games',
          (server) => server.reply(200, {'items': []}),
        );

        await dio.get<void>('/api/our-games');

        expect(capturedOptions.headers.containsKey('Authorization'), isFalse);
      },
    );
  });

  group('AuthInterceptor.onError', () {
    test('clears the stored token and notifies on a 401 for an '
        'authorized request', () async {
      SharedPreferences.setMockInitialValues({authTokenPrefsKey: 'stale'});
      var notified = false;
      AuthInterceptor.onTokenExpired = () => notified = true;
      adapter.onGet(
        '/api/our-games',
        (server) => server.reply(401, {'message': 'Expired JWT Token'}),
      );

      await expectLater(
        () => dio.get<void>('/api/our-games'),
        throwsA(isA<DioException>()),
      );

      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getString(authTokenPrefsKey), isNull);
      expect(notified, isTrue);
    });

    test(
      'does not touch the token on a 401 for an anonymous request',
      () async {
        SharedPreferences.setMockInitialValues({});
        var notified = false;
        AuthInterceptor.onTokenExpired = () => notified = true;
        adapter.onGet(
          '/api/our-games',
          (server) => server.reply(401, {'message': 'Unauthorized'}),
        );

        await expectLater(
          () => dio.get<void>('/api/our-games'),
          throwsA(isA<DioException>()),
        );

        expect(notified, isFalse);
      },
    );
  });
}
