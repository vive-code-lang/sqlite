VIVE ?= deps/vive
OUT ?= .vive-build
VIVE_BENCH_LAKE ?= lake
CORE := $(VIVE)/core
BIN := $(CORE)/.lake/build/bin
EXAMPLE := $(OUT)/example

.PHONY: test test-native test-proof example layout compiler

test: test-native test-proof

compiler:
	"$(VIVE)/dev" build vive nativeC

example: compiler
	mkdir -p "$(EXAMPLE)"
	"$(BIN)/nativeC" export-many --interface "$(EXAMPLE)/api.json" client.vive \
		"$(EXAMPLE)" recover vive_recover --trust-foreign-module database.vive
	$(CC) -std=c11 -O2 -I"$(EXAMPLE)" -I"$(CORE)/runtime" \
		examples/recover.c "$(EXAMPLE)/vive_recover.c" sqlite.c -lsqlite3 -o "$(EXAMPLE)/recover"
	"$(EXAMPLE)/recover"

test-native: compiler
	python3 check.py --vive "$(BIN)/vive" --native "$(BIN)/nativeC" \
		--runtime "$(CORE)/runtime" --out "$(OUT)"

test-proof:
	cd "$(CORE)" && "$(VIVE_BENCH_LAKE)" env lean "$(CURDIR)/Statements.lean"

layout: test-native
	python3 layout.py "$(OUT)" "$(CORE)/runtime"
