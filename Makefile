IYI ?= $(shell command -v iyi 2>/dev/null || echo $(HOME)/.local/bin/iyi)
DEP_DIR ?= $(HOME)/.local/lib/iytm-deps

.PHONY: build install run test clean

build:
	LIBRARY_PATH="$(DEP_DIR):$$LIBRARY_PATH" $(IYI) build --release iytm.iyi -o iytm_bin

install:
	./install.sh

run:
	./run.sh

test:
	IYTM_WEBM=dev/fixtures/tone.webm $(IYI) run dev/celt_check.iyi
	IYTM_WEBM=dev/fixtures/tone.webm $(IYI) run dev/webm_check.iyi
	LIBRARY_PATH="$(DEP_DIR):$$LIBRARY_PATH" $(IYI) run dev/look_check.iyi
	$(IYI) run dev/tone_check.iyi

clean:
	rm -f iytm_bin
