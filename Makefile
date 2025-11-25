CC = clang
SRC = main.c
OUT = /tmp/main

PKGFLAGS = $(shell pkg-config --cflags --libs sdl2)

all: $(OUT)

$(OUT): $(SRC)
	$(CC) $(SRC) -o $(OUT) $(PKGFLAGS)

clean:
	rm -f $(OUT)

.PHONY: all clean
