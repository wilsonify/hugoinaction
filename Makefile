SHELL := sh

.PHONY: all build check clean help

all: build

build: clean
	bash build-all.sh

check:
	bash test-all.sh

clean:
	@dirs=$$(find . -type f -name makefile -exec dirname {} \; | sort -u); \
	printf '%s\n' "$$dirs" | while IFS= read -r d; do \
		rm -rf "$$d/public" "$$d/.hugo_build.lock"; \
	done

help:
	@echo "make all    - clean and build all Hugo checkpoints"
	@echo "make build  - clean and build all Hugo checkpoints"
	@echo "make check  - run the checkpoint test suite"
	@echo "make clean  - remove public/ and .hugo_build.lock from all checkpoints"
