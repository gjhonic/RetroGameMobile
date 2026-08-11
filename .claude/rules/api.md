# Правила: как ходить в API RetroGame

Мобильное приложение — клиент публичного JSON API бэкенда
[RetroGame](https://github.com/gjhonic/RetroGame) (см. там
`.claude/rules/frontend.md`, раздел `Api/Public`). Своего бэкенда у
приложения нет.

## Контур доступа

- Приложение использует только `Api/Public` (`/api/games...`, `PUBLIC_ACCESS`,
  без авторизации). `Api/Cabinet` (`ROLE_USER`) и `Api/Admin` — не для
  мобильного приложения; если появится личный кабинет, авторизацию заводить
  отдельно (токен, не сессионные куки веб-логина).
- Актуальная схема ответов — Swagger веб-проекта, `/api/doc` (area `default`
  для Public). Перед добавлением нового запроса сверяться со схемой, а не
  угадывать поля по фронтенду сайта.

## `core/network/`

- Один общий `Dio` через `apiClientProvider` (`core/network/api_client.dart`),
  `baseUrl` — из `AppConfig.apiBaseUrl` (`core/config/app_config.dart`).
  Не создавать `Dio()` напрямую в фичах.
- Адрес бэкенда — `API_BASE_URL` в `.env` (дефолт, коммитится) / `.env.local`
  (личный адрес, например реальный LAN IP для физического устройства — не
  коммитится, см. `.gitignore`); подхватывается `make run`/`make build-*`
  через `--dart-define-from-file`. Для Android-эмулятора — особый адрес
  хоста (`10.0.2.2`), см. `AppConfig`. Не хардкодить IP/хост в фичах.
- Относительные URL картинок с бэкенда (например, обложки) прогонять через
  `AppConfig.resolveMediaUrl()` — не все ссылки в ответах API абсолютные
  (обложки — относительный путь на бэкенде, скриншоты — уже абсолютный Steam
  CDN).

## Формат запросов

- Вложенные фильтры бэкенд (Symfony) ждёт в PHP-нотации:
  `filters[name]=...`, `filters[genre]=...` — Dio такое не сериализует из
  вложенной `Map` автоматически, ключи собирать вручную (см.
  `GamesApi._queryParams`).
- Один метод `XApi` — один эндпоинт, разбор ответа сразу в `freezed`-модель
  (`Model.fromJson(response.data!)`).
