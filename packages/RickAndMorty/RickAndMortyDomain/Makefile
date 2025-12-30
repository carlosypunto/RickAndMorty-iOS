.PHONY: build test coverage

SCHEME ?= RickAndMortyDomain
CONFIGURATION ?= Debug
DERIVED_DATA ?= .derivedData
SIMULATOR_NAME ?= iPhone 17 Pro
DESTINATION ?= platform=iOS Simulator,name=$(SIMULATOR_NAME)
APP_NAME ?= RickAndMorty
BUNDLE_ID ?= es.carlosypunto.RickAndMorty

build:
	xcodebuild \
	  -scheme $(SCHEME) \
	  -destination "$(DESTINATION)" \
	  -configuration $(CONFIGURATION) \
	  -derivedDataPath $(DERIVED_DATA) \
	  build

test:
	xcodebuild \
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
		-scheme $(SCHEME) \
		-configuration $(CONFIGURATION) \
		-destination "$(DESTINATION)" \
		-derivedDataPath $(DERIVED_DATA) \
		-enableCodeCoverage YES \
		-resultBundlePath "$(DERIVED_DATA)/Results.xcresult" \
		test | xcbeautify
	@RESULT=$$(ls -t "$(DERIVED_DATA)/Results.xcresult" 2>/dev/null | head -1); \
	if [ -z "$$RESULT" ]; then \
		echo "No xcresult found for coverage report."; \
		exit 1; \
	fi; \
	echo "$$RESULT"; \
#	xcrun xccov view --report "$(DERIVED_DATA)/Results.xcresult"
