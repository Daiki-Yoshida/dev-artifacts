.PHONY: help distribution-test

help:
	@printf '%s\n' 'make distribution-test  Test the installer against local Git snapshots in ./tmp/'

distribution-test:
	bash ./tests/distribution/install.sh
