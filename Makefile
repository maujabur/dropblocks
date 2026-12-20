# Build do DropBlocks no Linux (precisa de: g++, make, libsdl2-dev).
#   make          compila ./dropblocks
#   make run      compila e executa com generic.cfg e default.pieces
#   make clean    remove build/ e o binario
CXX      ?= g++
CXXFLAGS ?= -O2 -std=c++17 -Wall
CPPFLAGS += -Iinclude $(shell sdl2-config --cflags)
LDLIBS   += $(shell sdl2-config --libs)

SRCS := dropblocks.cpp $(shell find src -name '*.cpp')
OBJS := $(SRCS:%.cpp=build/%.o)

dropblocks: $(OBJS)
	$(CXX) $(OBJS) -o $@ $(LDLIBS)

build/%.o: %.cpp
	@mkdir -p $(dir $@)
	$(CXX) $(CPPFLAGS) $(CXXFLAGS) -MMD -MP -c $< -o $@

run: dropblocks
	DROPBLOCKS_CFG=generic.cfg DROPBLOCKS_PIECES=default.pieces ./dropblocks

clean:
	rm -rf build dropblocks

-include $(OBJS:.o=.d)
.PHONY: run clean
