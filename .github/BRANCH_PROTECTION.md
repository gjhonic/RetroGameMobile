# Защита ветки `main`

Настройки применяются в GitHub через **Settings → Rules → Rulesets** после
создания ветки `main` и первого успешного запуска CI.

## Ruleset

- Name: `Protect main`
- Enforcement status: `Active`
- Target: `Default branch`
- Bypass list: пустой, включая администраторов

Включить правила:

- Restrict deletions
- Block force pushes
- Require a pull request before merging
  - Required approvals: `1`
  - Dismiss stale pull request approvals when new commits are pushed
  - Require conversation resolution before merging
- Require status checks to pass
  - Required check: `Build & test`
  - Require branches to be up to date before merging

Итог: прямой push и force-push в `main` запрещены всем, изменения попадают в
ветку только через Pull Request после одного апрува и успешного CI.
