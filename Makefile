STORE_ID := zodiac

.PHONY: run build clean test

run:
	flutter pub get && flutter run

build:
	flutter pub get && flutter build apk --release --target-platform android-arm64

test:
	flutter analyze && flutter test

clean:
	flutter clean
	rm -rf dist

# deploy, release, bump, store-check, store-meta, version
EXTRA_ASSETS := dist/kundli.apk
RELEASE_DEPS := legacy-asset

legacy-asset:
	@mkdir -p dist && cp "$(APK)" dist/kundli.apk

include store.mk
