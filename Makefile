CXX ?= c++
VIX_DISKLIB_ROOT ?=
INCLUDEDIR ?= $(VIX_DISKLIB_ROOT)/include
LIBDIR ?= $(VIX_DISKLIB_ROOT)/lib64

CPPFLAGS += -I$(INCLUDEDIR)
LDFLAGS += -L$(LIBDIR)
LDLIBS += -lvixDiskLib

.PHONY: all clean check-sdk

all: check-sdk vix-disklib-sample

check-sdk:
	@test -n "$(VIX_DISKLIB_ROOT)" || (echo "VIX_DISKLIB_ROOT is not set; run make VIX_DISKLIB_ROOT=/path/to/vmware-vix-disklib-distrib" >&2; exit 2)
	@test -f "$(INCLUDEDIR)/vixDiskLib.h" || (echo "Missing $(INCLUDEDIR)/vixDiskLib.h" >&2; exit 2)
	@test -d "$(LIBDIR)" || (echo "Missing VDDK library directory $(LIBDIR)" >&2; exit 2)

clean:
	$(RM) -f vix-disklib-sample

vix-disklib-sample: vixDiskLibSample.cpp
	$(CXX) $(CPPFLAGS) $(CXXFLAGS) $(LDFLAGS) -o $@ $< $(LDLIBS)
