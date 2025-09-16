# Minimal Makefile for Flutter automation

FLUTTER := flutter
PUB := $(FLUTTER) pub
RUNNER := $(PUB) run build_runner
LOCALE := dart run easy_localization:generate -f keys -o locale_keys.g.dart --source-dir assets/translations
SPLASH := $(PUB) run flutter_native_splash:create
SPLASH_REMOVE := $(PUB) run flutter_native_splash:remove

.PHONY: all get clean gen locale splash splash-remove setup help

all: get gen locale splash

get:
  @echo "➡️  Getting dependencies..."
  $(PUB) get

clean:
  @echo "🧹 Cleaning..."
  $(FLUTTER) clean
  rm -rf build/

gen:
  @echo "⚙️  Generating code..."
  $(RUNNER) build --delete-conflicting-outputs

locale:
  @echo "🌍 Generating localization keys..."
  $(LOCALE)

splash:
  @echo "🖼  Generating native splash screen..."
  $(SPLASH)

splash-remove:
  @echo "❌ Removing native splash screen..."
  $(SPLASH_REMOVE)

setup: clean get gen locale splash

help:
  @echo ""
  @echo "🚀 Flutter Makefile Commands:"
  @echo "  make get            – flutter pub get"
  @echo "  make clean          – flutter clean + clear build/"
  @echo "  make gen            – run build_runner"
  @echo "  make locale         – generate EasyLocalization keys"
  @echo "  make splash         – generate native splash screen"
  @echo "  make splash-remove  – remove native splash screen"
  @echo "  make setup          – full clean/build/setup including splash"
  @echo "  make all            – get + gen + locale + splash (default)"