.PHONY: build run test coverage

PROJECT ?= RickAndMorty.xcodeproj
SCHEME ?= RickAndMorty
CONFIGURATION ?= Debug
DERIVED_DATA ?= .derivedData
SIMULATOR_NAME ?= iPhone 17 Pro
DESTINATION ?= platform=iOS Simulator,name=$(SIMULATOR_NAME)
APP_NAME ?= RickAndMorty
BUNDLE_ID ?= es.carlosypunto.RickAndMorty

build:
	xcodebuild \
		-project $(PROJECT) \
		-scheme $(SCHEME) \
		-configuration $(CONFIGURATION) \
		-destination "$(DESTINATION)" \
		-derivedDataPath $(DERIVED_DATA) \
		build

run: build
	@xcrun simctl boot "$(SIMULATOR_NAME)" >/dev/null 2>&1 || true
	@xcrun simctl bootstatus "$(SIMULATOR_NAME)" -b
	@APP_PATH=$$(find "$(DERIVED_DATA)/Build/Products" -maxdepth 3 -type d -name "$(APP_NAME).app" | head -1); \
	if [ -z "$$APP_PATH" ]; then \
		echo "App bundle not found. Check APP_NAME or build settings."; \
		exit 1; \
	fi; \
	xcrun simctl install "$(SIMULATOR_NAME)" "$$APP_PATH"; \
	xcrun simctl launch "$(SIMULATOR_NAME)" "$(BUNDLE_ID)"

test:
	xcodebuild \
		-project $(PROJECT) \
		-scheme $(SCHEME) \
		-configuration $(CONFIGURATION) \
		-destination "$(DESTINATION)" \
		-derivedDataPath $(DERIVED_DATA) \
		test

coverage:
	@RESULT=$$(ls -t "$(DERIVED_DATA)/Results.xcresult" 2>/dev/null | head -1); \
	if [ -n "$$RESULT" ]; then \
		rm -r "$(DERIVED_DATA)/Results.xcresult"; \
	fi;
	xcodebuild \
		-project $(PROJECT) \
		-scheme $(SCHEME) \
		-configuration $(CONFIGURATION) \
		-destination "$(DESTINATION)" \
		-derivedDataPath $(DERIVED_DATA) \
		-enableCodeCoverage YES \
		-resultBundlePath "$(DERIVED_DATA)/Results.xcresult" \
		test
	@RESULT=$$(ls -t "$(DERIVED_DATA)/Results.xcresult" 2>/dev/null | head -1); \
	if [ -z "$$RESULT" ]; then \
		echo "No xcresult found for coverage report."; \
		exit 1; \
	fi; \
	echo "$$RESULT"
	xcrun xccov view --report "$(DERIVED_DATA)/Results.xcresult"
