| Сценарий | Тест |
| --- | --- |
| Есть сохранённый токен — добавляется заголовок Authorization | `adds Authorization header when a token is stored` |
| Токена нет — заголовок Authorization не добавляется | `sends no Authorization header when there is no stored token` |
| 401 на запрос с Authorization — токен стирается, вызывается onTokenExpired | `clears the stored token and notifies on a 401 for an authorized request` |
| 401 на анонимный запрос (без Authorization) — токен и колбэк не трогаются | `does not touch the token on a 401 for an anonymous request` |
