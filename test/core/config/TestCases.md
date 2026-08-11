# AppConfig

| Сценарий | Тест |
|---|---|
| URL отсутствует или пустой | `returns null for a missing URL` |
| URL уже абсолютный | `keeps an absolute URL unchanged` |
| URL содержит относительный путь | `adds the API base URL to a relative path` |
