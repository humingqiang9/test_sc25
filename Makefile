# Makefile for C++ project

# Compiler
CXX = g++

# Compiler flags
CXXFLAGS = -Wall -Wextra -std=c++17

# Target executable name
TARGET = main

# Source files
SOURCES = $(wildcard *.cpp)

# Object files
OBJECTS = $(SOURCES:.cpp=.o)

# Default target
.PHONY: all
all: build

# Build target
.PHONY: build
build: $(TARGET)

$(TARGET): $(OBJECTS)
	$(CXX) $(OBJECTS) -o $(TARGET)

%.o: %.cpp
	$(CXX) $(CXXFLAGS) -c $< -o $@

# Test target
.PHONY: test
test:
	@echo "Running tests..."
	./$(TARGET) # Run the executable to test it

# Clean target
.PHONY: clean
clean:
	rm -f $(OBJECTS) $(TARGET)

# Help target
.PHONY: help
help:
	@echo "Available targets:"
	@echo "  build - Compile the project"
	@echo "  test  - Run the compiled executable"
	@echo "  clean - Remove object files and executable"
	@echo "  all   - Build the project (default)"
	@echo "  help  - Show this help message"