ELC ?= elc
CC  ?= cc

SDL_CFLAGS := $(shell pkg-config --cflags sdl3)
SDL_LIBS   := $(shell pkg-config --libs sdl3)

BUILD_DIR := build
TARGET    := $(BUILD_DIR)/thing

.PHONY: all run
all: $(TARGET)

run: $(TARGET)
	$(TARGET)

$(BUILD_DIR)/sdl.o: sdl.c
	mkdir -p $(BUILD_DIR)
	$(CC) $< -c -o $@

$(BUILD_DIR)/main.o: main.eu
	mkdir -p $(BUILD_DIR)
	$(ELC) compile $< -o $@

$(TARGET): $(BUILD_DIR)/main.o $(BUILD_DIR)/sdl.o
	mkdir -p $(BUILD_DIR)
	$(CC) -no-pie $^ -o $@ $(SDL_LIBS)
