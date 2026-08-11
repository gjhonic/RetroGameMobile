# Правила: как писать фичи/модули

## Структура папки фичи

`lib/features/<фича>/` делится по техническому слою, а не наоборот
(слой не выносится на верхний уровень `lib/`):

- `data/` — `<фича>_api.dart` (тонкая обёртка над Dio, один метод — один
  эндпоинт бэкенда, никакой бизнес-логики), `<фича>_repository.dart`
  (Riverpod-провайдеры, которые дают экрану доступ к API/данным).
  Пример: `games_api.dart` + `games_repository.dart`.
- `domain/` — модели `freezed` + `json_serializable`, один файл — одна
  модель (`game_query.dart`, `game_detail.dart`, ...). Никакой логики
  похода в сеть или UI в этом слое.
- `presentation/` — экраны (`ConsumerWidget`/`ConsumerStatefulWidget`) и
  виджеты, специфичные для этой фичи. Общие переиспользуемые виджеты (не
  привязанные к одной фиче) — в `lib/core/widgets/`, когда появятся.

Если функциональность нужна нескольким фичам — выносить в `lib/core/`, а не
дублировать.

## Riverpod-провайдеры

- Провайдер API-клиента фичи — `Provider<XApi>`, называется `xApiProvider`
  (пример: `gamesApiProvider`).
- Провайдер данных — `FutureProvider`/`FutureProvider.family`, называется
  по сущности (`gamesPageProvider`, `gameDetailProvider`). `.family` — когда
  результат зависит от параметра (slug, query и т.п.), чтобы Riverpod
  кэшировал по значению параметра.
- Provider'ы фичи живут в `data/<фича>_repository.dart`, не разбрасываются
  по экранам.

## Модели (`domain/`)

- `@freezed` + фабрика `fromJson`/`toJson` через `json_serializable`
  (`part '<file>.freezed.dart'; part '<file>.g.dart';`), поля — camelCase,
  как отдаёт бэкенд.
- Enum'ы, специфичные для одной модели, объявляются в том же файле над
  классом (см. `GameSortField`/`SortDirection` в `game_query.dart`).
- Не готовые к отображению значения (форматированные строки и т.п.) в
  моделях не хранить — форматирование остаётся в `presentation/`.

## Работа с сетью (`data/*_api.dart`)

- Один класс `XApi` на ресурс бэкенда, конструктор принимает `Dio` (через
  `apiClientProvider` из `core/network/`), без собственного состояния.
- Каждый метод — один HTTP-запрос, разбор ответа сразу в модель через
  `Model.fromJson(response.data!)`, без промежуточных `Map`/`dynamic` в
  вызывающем коде.
- Ошибки (`DioException`) не глотать в `data/`-слое — пусть всплывают до
  `FutureProvider`, `AsyncValue` в `presentation/` уже умеет их показывать.
