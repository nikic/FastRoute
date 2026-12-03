PARALLELISM := $(shell nproc)

vendor/composer/installed.json: composer.json composer.lock
	@composer install $(INSTALL_FLAGS)
	@touch -c composer.json composer.lock vendor/composer/installed.json

.PHONY: phpunit
phpunit: vendor/composer/installed.json
	@vendor/bin/phpunit

