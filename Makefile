CXX ?= g++
CXXFLAGS := -std=c++11 -Wall -Wextra -Werror -Ilib/core
CORE := lib/core/crash_detector.cpp lib/core/alert_manager.cpp

.PHONY: test sim clean

test:
	@mkdir -p build
	$(CXX) $(CXXFLAGS) $(CORE) test/test_core.cpp -o build/tests
	./build/tests

sim:
	@mkdir -p build
	python3 sim/generate.py
	$(CXX) $(CXXFLAGS) lib/core/crash_detector.cpp sim/replay.cpp -o build/replay
	@for f in sim/data/*.csv; do echo "== $$f"; ./build/replay $$f; done

clean:
	rm -rf build
