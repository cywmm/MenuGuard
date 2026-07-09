APP_NAME := MenuGuard
BUILD_DIR := .build/release
APP_DIR := $(BUILD_DIR)/$(APP_NAME).app
CONTENTS_DIR := $(APP_DIR)/Contents
MACOS_DIR := $(CONTENTS_DIR)/MacOS
RESOURCES_DIR := $(CONTENTS_DIR)/Resources

.PHONY: all build app run test clean

all: app

build:
	swift build -c release

app: build
	rm -rf "$(APP_DIR)"
	mkdir -p "$(MACOS_DIR)"
	mkdir -p "$(RESOURCES_DIR)"
	cp "$(BUILD_DIR)/$(APP_NAME)" "$(MACOS_DIR)/$(APP_NAME)"
	cp "Resources/Info.plist" "$(CONTENTS_DIR)/Info.plist"
	cp "Resources/menuguard-toggle.png" "$(RESOURCES_DIR)/menuguard-toggle.png"
	cp "Resources/menuguard-separator.png" "$(RESOURCES_DIR)/menuguard-separator.png"

run: app
	open "$(APP_DIR)"

test:
	swift test

clean:
	rm -rf .build
