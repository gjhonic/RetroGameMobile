.PHONY: help deps-install generate run build-apk test clean

.DEFAULT_GOAL := help

# .env.local overrides the repository default when it exists.
# $(wildcard) is built into GNU Make and works on Windows, macOS and Linux.
ENV_FILE := $(if $(wildcard .env.local),.env.local,.env)

deps-install:
	flutter pub get

generate:
	dart run build_runner build --delete-conflicting-outputs

run:
	flutter run --dart-define-from-file=$(ENV_FILE)

build-apk:
	flutter build apk --release --dart-define-from-file=$(ENV_FILE)

test:
	flutter analyze
	dart format --output=none --set-exit-if-changed .
	flutter test

clean:
	flutter clean

help:
	@echo ==================================================================
	@echo                         RETROGAME MOBILE
	@echo ==================================================================
	@echo [SETUP]
	@echo   make deps-install   Install Flutter dependencies
	@echo   make generate       Generate Freezed and JSON files
	@echo ------------------------------------------------------------------
	@echo [DEVELOPMENT]
	@echo   make run            Run the application
	@echo   make build-apk      Build a release Android APK
	@echo ------------------------------------------------------------------
	@echo [QUALITY]
	@echo   make test           Analyze, check formatting and run tests
	@echo   make clean          Remove Flutter build artifacts
	@echo ==================================================================
