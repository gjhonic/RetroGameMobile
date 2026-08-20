# CLAUDE.md

Базовая информация о проекте для Claude. Дополняется по мере разработки.

## О проекте

RetroGameMobile — мобильное приложение (Flutter) для сайта
[RetroGame](https://github.com/gjhonic/RetroGame) (Symfony-бэкенд), общается
с ним через публичный JSON API (`/api/games...`).

## Язык общения

Отвечай пользователю всегда на русском языке, независимо от языка вопроса.

## Стек

- Flutter / Dart, `flutter_riverpod` — состояние и DI
- `go_router` — навигация
- `dio` — HTTP-клиент
- `freezed` + `json_serializable` — неизменяемые модели и (де)сериализация
- `cached_network_image` — загрузка и кэш картинок с бэкенда
- `flutter_lints` — статический анализ (`analysis_options.yaml`)

## Структура

Feature-first: код группируется по фиче в `lib/features/<фича>/`, а не по
техническому слою на верхнем уровне.

- `lib/core/` — сквозные вещи, не привязанные к одной фиче:
  `network/` (Dio-клиент), `router/` (go_router), `config/` (адрес бэкенда и т.п.)
- `lib/features/<фича>/data/` — обёртки над API (`*_api.dart`) и Riverpod-провайдеры,
  которые их используют (`*_repository.dart`)
- `lib/features/<фича>/domain/` — модели (`freezed` + `json_serializable`),
  один файл — одна модель
- `lib/features/<фича>/presentation/` — экраны и виджеты (`ConsumerWidget`/`ConsumerStatefulWidget`)

## Команды

Все основные команды — через `Makefile`. Полный список: `make help`.

- `make deps-install` — установка зависимостей
- `make generate` — генерация `*.freezed.dart` / `*.g.dart` после изменения
  моделей в `domain/`
- `make run` — запуск на подключённом устройстве/эмуляторе
- `make build-apk` — release-сборка Android APK
- `make test` — все проверки (analyze + format + unit/widget-тесты)
- `make ci` — локально прогнать те же шаги, что в CI-пайплайне
  (`.github/workflows/ci.yml`): deps-install, generate + проверка, что
  сгенерированные файлы закоммичены, test, build-apk
- `make clean` — очистка сборочных артефактов Flutter

Перед тем как считать задачу завершённой, прогоняй `make test` для
затронутых директорий. Перед пушем — `make ci`, чтобы не ловить красный CI.

## Правила и стандарты

Подробные правила разработки — в `.claude/rules/`:

- [`.claude/rules/modules.md`](.claude/rules/modules.md) — как писать фичи/модули
- [`.claude/rules/api.md`](.claude/rules/api.md) — как ходить в бэкенд RetroGame
- [`.claude/rules/tests.md`](.claude/rules/tests.md) — как писать тесты
- [`.claude/rules/git.md`](.claude/rules/git.md) — именование веток, правила PR

Локальные правила разработчика (не коммитятся) — `.claude/rules/local/`.

## Связанный проект

Бэкенд — [gjhonic/RetroGame](https://github.com/gjhonic/RetroGame) (Symfony).
Его правила в `.claude/rules/` (веб-репозиторий) — источник соглашений для
именования веток/коммитов/PR здесь: формат тот же, префикс задачи общий там,
где задача сквозная.

## Примечания

Этот файл и файлы в `.claude/rules/` пока являются заготовками и будут
наполняться по ходу разработки проекта.
