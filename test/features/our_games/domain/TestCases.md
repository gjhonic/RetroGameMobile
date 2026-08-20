| Сценарий | Тест |
| --- | --- |
| `OurGameListItem`: полный ответ с жанрами | `parses a full response item` |
| `OurGameListItem`: опциональные поля отсутствуют | `defaults optional fields when missing` |
| `OurGameDetail`: полный ответ (баннер, скриншоты, жанры) | `parses a full response` |
| `OurGameDetail`: опциональные и списочные поля отсутствуют | `defaults optional and list fields when missing` |
| `OurGamePostAuthor`: id + nickname | `parses id and nickname` |
| `OurGamePostAuthor`: nickname отсутствует | `allows a missing nickname` |
| `OurGamePost`: пост с автором | `parses a post with an author` |
| `OurGamePost`: type/imageUrl/author отсутствуют | `allows missing type, imageUrl and author` |
| `OurGamePostDetail`: fullDescription в дополнение к полям списка | `parses fullDescription in addition to the list fields` |
| `OurGamePostPage`: items + пагинация | `parses items together with pagination fields` |
| `OurGamePostPage`: пустой список items | `parses an empty items list` |
