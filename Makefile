# Makefile for C++ project

# Compiler
CXX = g++

# Compiler flags
CXXFLAGS = -Wall -Wextra -std=c++17 -g

# Directories
SRCDIR = src
OBJDIR = obj
BINDIR = bin

# Executable name variable
EXECUTABLE_NAME = my_program
# Source files (adjust these based on your project)
SOURCES = $(wildcard $(SRCDIR)/*.cpp)
OBJECTS = $(SOURCES:$(SRCDIR)/%.cpp=$(OBJDIR)/%.o)
TARGET = $(BINDIR)/$(EXECUTABLE_NAME)

# Test files
TEST_SOURCES = $(wildcard $(SRCDIR)/*_test.cpp)
TEST_TARGET = $(BINDIR)/test

.PHONY: all build test clean

# Default target
all: build

# Build target
build: $(TARGET)

# Create directories if they don't exist
$(OBJDIR):
	mkdir -p $(OBJDIR)

$(BINDIR):
	mkdir -p $(BINDIR)

# Compile source files
$(OBJDIR)/%.o: $(SRCDIR)/%.cpp | $(OBJDIR)
	$(CXX) $(CXXFLAGS) -c $< -o $@

# Link executable
$(TARGET): $(OBJECTS) | $(BINDIR)
	$(CXX) $(CXXFLAGS) $^ -o $@ 

# Build and run tests
test: $(TEST_TARGET)
	@echo "Running tests..."
	./$(TEST_TARGET)

# Build test executable (if test files exist)
$(TEST_TARGET): $(OBJECTS) | $(BINDIR)
	@if [ -n "$(TEST_SOURCES)" ]; then \
		$(CXX) $(CXXFLAGS) $(SOURCES) -o $@; \
	else \
		echo "No test files found"; \
	fi

# Clean build artifacts
clean:
	rm -rf $(OBJDIR) $(BINDIR)
	@echo "Build artifacts cleaned"

# Rebuild everything
rebuild: clean build

# Install dependencies (if any)
install-deps:
	@echo "Installing dependencies (if any)..."
	# Add package manager commands here if needed

# Help target
help:
	@echo "Available targets:"
	@echo "  all     - Build the project (default)"
	@echo "  build   - Build the project"
	@echo "  test    - Run tests"
	@echo "  clean   - Remove build artifacts"
	@echo "  rebuild - Clean and rebuild"
	@echo "  save-random-file - Save executable name to a random-named file"
	@echo "  help    - Show this help message"

# Save executable name to a random-named file
save-random-file:
	@mkdir -p random_files
	@echo "$(EXECUTABLE_NAME)" > random_files/exec_name_$$(date +%s%N).txt
	@echo "Executable name saved to a random-named file in random_files/"