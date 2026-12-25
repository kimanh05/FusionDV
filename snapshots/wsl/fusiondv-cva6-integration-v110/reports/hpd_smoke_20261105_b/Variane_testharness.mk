# Verilated -*- Makefile -*-
# DESCRIPTION: Verilator output: Makefile for building Verilated archive or executable
#
# Execute this makefile from the object directory:
#    make -f Variane_testharness.mk

default: Variane_testharness

### Constants...
# Perl executable (from $PERL, defaults to 'perl' if not set)
PERL = perl
# Python3 executable (from $PYTHON3, defaults to 'python3' if not set)
PYTHON3 = python3
# Path to Verilator kit (from $VERILATOR_ROOT)
VERILATOR_ROOT = /home/kiman/riscv-tools/tools/verilator-v5.052/share/verilator
# SystemC include directory with systemc.h (from $SYSTEMC_INCLUDE)
SYSTEMC_INCLUDE ?=
# SystemC library directory with libsystemc.a (from $SYSTEMC_LIBDIR)
SYSTEMC_LIBDIR ?=

### Switches...
# C++ code coverage  0/1 (from --prof-c)
VM_PROFC = 0
# SystemC output mode?  0/1 (from --sc)
VM_SC = 0
# Legacy or SystemC output mode?  0/1 (from --sc)
VM_SP_OR_SC = $(VM_SC)
# Deprecated
VM_PCLI = 1
# Deprecated: SystemC architecture to find link library path (from $SYSTEMC_ARCH)
VM_SC_TARGET_ARCH = linux

### Vars...
# Design prefix (from --prefix)
VM_PREFIX = Variane_testharness
# Module prefix (from --prefix)
VM_MODPREFIX = Variane_testharness
# User CFLAGS (from -CFLAGS on Verilator command line)
VM_USER_CFLAGS = \
  -I/include -I/include -I/home/kiman/riscv-tools/tools/verilator-v5.052/share/verilator/include/vltstd -I/usr/include -I/home/kiman/riscv-tools/cva6-pulp-v2/tools/spike/include -std=c++17 -I/home/kiman/riscv-tools/cva6-pulp-v1.0.0/corev_apu/tb/dpi -O3 -DVL_DEBUG -I/home/kiman/riscv-tools/cva6-pulp-v2/tools/spike \

# User LDLIBS (from -LDFLAGS on Verilator command line)
VM_USER_LDLIBS = \
  -L/usr/lib -L/home/kiman/riscv-tools/cva6-pulp-v2/tools/spike/lib -Wl,-rpath,/usr/lib -Wl,-rpath,/home/kiman/riscv-tools/cva6-pulp-v2/tools/spike/lib -lfesvr -lriscv -lpthread \

# User .cpp files (from .cpp's on Verilator command line)
VM_USER_CLASSES = \
  SimDTM \
  SimJTAG \
  msim_helper \
  remote_bitbang \
  ariane_tb_cov \

# User .cpp directories (from .cpp's on Verilator command line)
VM_USER_DIR = \
  ../../../riscv-tools/cva6-pulp-v1.0.0 \
  ../../../riscv-tools/cva6-pulp-v1.0.0/corev_apu/tb/dpi \
  ../../../riscv-tools/cva6-pulp-v1.0.0/tests/round1 \

### Default rules...
# Include list of all generated classes
include Variane_testharness_classes.mk
# Include global rules
include $(VERILATOR_ROOT)/include/verilated.mk

### Executable rules... (from --exe)
VPATH += $(VM_USER_DIR)

# Runtime VPI library loading (+verilator+vpi+) link requirements
LDFLAGS += $(CFG_LDFLAGS_DYNAMIC)
LDLIBS += $(CFG_LDLIBS_DYNAMIC)

SimDTM.o: /home/kiman/riscv-tools/cva6-pulp-v1.0.0/corev_apu/tb/dpi/SimDTM.cc 
	$(OBJCACHE) $(CXX) $(CXXFLAGS) $(CPPFLAGS) $(OPT_FAST)  -c -o $@ $<
SimJTAG.o: /home/kiman/riscv-tools/cva6-pulp-v1.0.0/corev_apu/tb/dpi/SimJTAG.cc 
	$(OBJCACHE) $(CXX) $(CXXFLAGS) $(CPPFLAGS) $(OPT_FAST)  -c -o $@ $<
msim_helper.o: /home/kiman/riscv-tools/cva6-pulp-v1.0.0/corev_apu/tb/dpi/msim_helper.cc 
	$(OBJCACHE) $(CXX) $(CXXFLAGS) $(CPPFLAGS) $(OPT_FAST)  -c -o $@ $<
remote_bitbang.o: /home/kiman/riscv-tools/cva6-pulp-v1.0.0/corev_apu/tb/dpi/remote_bitbang.cc 
	$(OBJCACHE) $(CXX) $(CXXFLAGS) $(CPPFLAGS) $(OPT_FAST)  -c -o $@ $<
ariane_tb_cov.o: /home/kiman/riscv-tools/cva6-pulp-v1.0.0/tests/round1/ariane_tb_cov.cpp 
	$(OBJCACHE) $(CXX) $(CXXFLAGS) $(CPPFLAGS) $(OPT_FAST)  -c -o $@ $<

### Link rules... (from --exe)
Variane_testharness: $(VK_USER_OBJS) $(VK_GLOBAL_OBJS) $(VM_PREFIX)__ALL.a
	$(LINK) $(LDFLAGS) $^ $(LOADLIBES) $(LDLIBS) $(LIBS) $(SC_LIBS) -o $@

# Verilated -*- Makefile -*-
