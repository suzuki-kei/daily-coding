
SRC := $(wildcard *.ts)

.PHONY: run
run:
	@tsc --strict --noEmit $(SRC)
	@node $(SRC) || true

