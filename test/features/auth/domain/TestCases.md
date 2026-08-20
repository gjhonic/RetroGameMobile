| Сценарий | Тест |
| --- | --- |
| `nickname` отсутствует в ответе бэкенда | `allows a missing nickname` |
| `displayName`: nickname задан | `returns the nickname when it is set` |
| `displayName`: nickname == null | `falls back to a default label when the nickname is null` |
| `displayName`: nickname == '' | `falls back to a default label when the nickname is empty` |
