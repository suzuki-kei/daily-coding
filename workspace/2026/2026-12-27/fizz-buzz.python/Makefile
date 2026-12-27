
SRC := $(wildcard *.py)

.DEFAULT_GOAL := all

.PHONY: all
all: typecheck run

.PHONY: typecheck
typecheck: $(SRC)
	@mypy --cache-dir=/dev/null $(SRC)

.PHONY: run
run: typecheck
	@python3 -B main.py

