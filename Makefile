# Makefile for GB2MID (cross-platform)
# Supports macOS, Linux, and potentially Windows with MinGW

# Compiler and flags
CC = clang
CFLAGS = -x c -O2 -Wno-int-conversion -Wno-incompatible-pointer-types -Wno-pointer-sign -I. -IGBMLIB
LDFLAGS = -lz

# Output binary
TARGET = gb2mid

# Source files
MAIN_SRC = GB2MID.C
# Note: XML.C is included in GB2MID.C, don't compile separately
# Top-level SHARED.C, MAKE.C, etc. are not used - only GBMLIB versions

# GBMLIB sources (all .C files in GBMLIB directory)
GBMLIB_SRC = $(wildcard GBMLIB/*.C)

# Object files
MAIN_OBJ = $(MAIN_SRC:.C=.o)
GBMLIB_OBJ = $(GBMLIB_SRC:.C=.o)

ALL_OBJ = $(MAIN_OBJ) $(GBMLIB_OBJ)

# Default target
all: $(TARGET)

# Link all objects into final executable
$(TARGET): $(ALL_OBJ)
	$(CC) -o $@ $^ $(LDFLAGS)
	@echo "Build complete: $(TARGET)"

# Compile .C files to .o files
%.o: %.C
	$(CC) $(CFLAGS) -c $< -o $@

# Clean build artifacts
clean:
	rm -f $(TARGET) $(ALL_OBJ)
	@echo "Clean complete"

# Install (optional - copies to /usr/local/bin)
install: $(TARGET)
	install -m 755 $(TARGET) /usr/local/bin/
	@echo "Installed to /usr/local/bin/$(TARGET)"

# Uninstall
uninstall:
	rm -f /usr/local/bin/$(TARGET)
	@echo "Uninstalled from /usr/local/bin"

.PHONY: all clean install uninstall
