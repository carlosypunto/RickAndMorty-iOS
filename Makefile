.PHONY: help app-build app-run app-test app-coverage packages-build packages-test packages-coverage all-build all-test all-coverage

APP_DIR := app
PACKAGE_DIRS := \
	packages/Core/NetworkClient \
	packages/RickAndMorty/RickAndMortyDomain \
	packages/RickAndMorty/RickAndMortyData \
	packages/Common/UIComponents

help:
	@echo "Targets:"
	@echo "  app-build        Build the iOS app"
	@echo "  app-run          Build and run the app on the simulator"
	@echo "  app-test         Run app tests"
	@echo "  app-coverage     Run app tests with coverage report"
	@echo "  packages-build   Build all Swift packages"
	@echo "  packages-test    Test all Swift packages"
	@echo "  packages-coverage Test all Swift packages with coverage report"
	@echo "  all-build        Build app and packages"
	@echo "  all-test         Test app and packages"
	@echo "  all-coverage     Test app and packages with coverage report"

app-build:
	$(MAKE) -C $(APP_DIR) build

app-run:
	$(MAKE) -C $(APP_DIR) run

app-test:
	$(MAKE) -C $(APP_DIR) test

app-coverage:
	$(MAKE) -C $(APP_DIR) coverage

packages-build:
	@for dir in $(PACKAGE_DIRS); do \
		$(MAKE) -C $$dir build; \
	done

packages-test:
	@for dir in $(PACKAGE_DIRS); \
		do $(MAKE) -C $$dir test; \
	done

packages-coverage:
	@for dir in $(PACKAGE_DIRS); do \
		$(MAKE) -C $$dir coverage; \
	done

all-build: app-build packages-build

all-test: app-test packages-test

all-coverage: app-coverage packages-coverage
