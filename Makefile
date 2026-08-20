# RetroGameMobile — Flutter-клиент сайта RetroGame.
# make help — список всех команд.

#: ╭────────────────────────────────╮
#: │      🎮  RetroGameMobile        │
#: ╰────────────────────────────────╯

.DEFAULT_GOAL := help

# .env.local переопределяет .env, если существует (личный адрес бэкенда,
# не коммитится — см. .claude/rules/local).
ENV_FILE := $(if $(wildcard .env.local),.env.local,.env)

.PHONY: help deps-install generate run build-apk test ci clean

# ------------------------------------------------------------ 📦 Настройка

deps-install: ## Установить зависимости проекта
	flutter pub get

generate: ## Сгенерировать *.freezed.dart / *.g.dart (после правки domain/)
	dart run build_runner build --delete-conflicting-outputs

# ----------------------------------------------------------- 🚀 Разработка

run: ## Запустить приложение на подключённом устройстве/эмуляторе
	flutter run --dart-define-from-file=$(ENV_FILE)

build-apk: ## Собрать release APK (.env / .env.local)
	flutter build apk --release --dart-define-from-file=$(ENV_FILE)

# -------------------------------------------------------------- ✅ Качество

test: ## analyze + проверка форматирования + unit/widget-тесты
	flutter analyze
	dart format --output=none --set-exit-if-changed .
	flutter test

ci: ## Прогнать локально те же шаги, что в CI (.github/workflows/ci.yml)
	$(MAKE) deps-install
	$(MAKE) generate
	git diff --exit-code -- lib
	$(MAKE) test
	$(MAKE) build-apk

clean: ## Удалить артефакты сборки Flutter
	flutter clean

# ---------------------------------------------------------------------------

# ВАЖНО: символы (рамка, эмодзи) ниже awk читает как ДАННЫЕ из самого файла
# ($(MAKEFILE_LIST)) — GNU Make для Windows портит не-ASCII байты, если они
# идут через текст рецепта (argv дочернего процесса), поэтому вся не-ASCII
# графика вынесена в комментарии (#:, # ----) и здесь только собирается.
help: ## Показать список команд
	@awk 'BEGIN { \
			FS = ":.*?## "; \
			cyan = "\033[36m"; bold = "\033[1m"; dim = "\033[2m"; reset = "\033[0m"; \
			print ""; \
		} \
		/^#: / { \
			sub(/^#: /, ""); \
			printf "%s%s%s\n", dim, $$0, reset \
		} \
		/^[a-zA-Z_-]+:.*?## / { \
			printf "  %smake%s %s%-14s%s %s\n", dim, reset, cyan, $$1, reset, $$2 \
		} \
		/^# -+ / { \
			sub(/^# -+ /, ""); \
			printf "\n%s%s%s\n", bold, $$0, reset \
		} \
	' $(MAKEFILE_LIST)
	@echo ""
