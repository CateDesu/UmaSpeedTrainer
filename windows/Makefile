# Override CC and WINDRES on MSYS2 where gcc is already the MinGW compiler.
CC      ?= x86_64-w64-mingw32-gcc
WINDRES ?= x86_64-w64-mingw32-windres

CFLAGS      := -O2 -Wall -Wextra
LDFLAGS_DLL := -shared -static-libgcc -lpsapi
LDFLAGS_EXE := -static-libgcc -mwindows -lpsapi -lcomctl32 -lm

all: uma_speed_trainer.exe uma_hook.dll

uma_hook.dll: uma_hook_win.c
	$(CC) $(CFLAGS) -o $@ $< $(LDFLAGS_DLL)

resources.o: resources.rc uma_hook.dll
	$(WINDRES) resources.rc -o resources.o

uma_speed_trainer.exe: uma_speed_trainer.c resources.o
	$(CC) $(CFLAGS) -o $@ uma_speed_trainer.c resources.o $(LDFLAGS_EXE)

clean:
	rm -f *.dll *.lib *.exe *.o

.PHONY: all clean
