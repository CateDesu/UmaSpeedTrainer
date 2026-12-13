CFLAGS  := -O2 -fPIC -Wall -Wextra
LDFLAGS := -shared -ldl -lpthread -lrt

# Resolve the repo root even when run with make -C.
REPO_DIR    := $(patsubst %/,%,$(dir $(abspath $(lastword $(MAKEFILE_LIST)))))
DESKTOP_DIR := $(HOME)/.local/share/applications

# Build the 64-bit Proton hook by default. make all32 adds the optional
# 32-bit companion for Wine helpers, and ld.so skips the wrong ELF class.

all: lib64/libuma_hook.so

lib64/libuma_hook.so: libuma_hook.c runtime_paths.h
	@mkdir -p lib64
	gcc $(CFLAGS) -o $@ $< $(LDFLAGS)

lib/libuma_hook.so: libuma_hook.c runtime_paths.h
	@mkdir -p lib
	gcc -m32 $(CFLAGS) -o $@ $< $(LDFLAGS)

all32: lib64/libuma_hook.so lib/libuma_hook.so

install: all
	@mkdir -p "$(DESKTOP_DIR)"
	@sed "s|@EXEC@|$(REPO_DIR)/umagui|" uma-hook.desktop.in > "$(DESKTOP_DIR)/uma-hook.desktop"
	@echo ""
	@echo "Built the 64-bit hook and installed the app-menu launcher:"
	@echo "  $(DESKTOP_DIR)/uma-hook.desktop"
	@echo ""
	@echo "Final step -- paste this into Steam (right click Umamusume:"
	@echo "Pretty Derby -> Properties -> Launch Options):"
	@echo ""
	@echo "    $(REPO_DIR)/launch.sh %command%"
	@echo ""

clean:
	rm -f lib64/libuma_hook.so lib/libuma_hook.so

test: all
	python3 -m unittest discover -s tests -v

.PHONY: all all32 install clean test
