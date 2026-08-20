| Сценарий | Тест |
| --- | --- |
| `OurGamesApi.fetchOurGames`: GET /api/our-games, разбор items[] | `requests GET /api/our-games and parses the items list` |
| `OurGamesApi.fetchOurGameDetail`: GET /api/our-games/{slug} | `requests GET /api/our-games/{slug} and parses the response` |
| `OurGamePostsApi.fetchPosts`: page + filters[game] в query | `sends game id and page as filters[game]/page query params` |
| `OurGamePostsApi.fetchPosts`: page по умолчанию = 1 | `defaults to page 1 when not specified` |
| `OurGamePostsApi.fetchPost`: GET /api/our-game-posts/{id}, есть fullDescription | `requests GET /api/our-game-posts/{id} and parses fullDescription` |
