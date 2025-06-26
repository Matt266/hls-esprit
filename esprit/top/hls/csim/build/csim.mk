# ==============================================================
# Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2024.1 (64-bit)
# Tool Version Limit: 2024.05
# Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
# Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
# 
# ==============================================================
CSIM_DESIGN = 1

__SIM_FPO__ = 1

__SIM_MATHHLS__ = 1

__SIM_FFT__ = 1

__SIM_FIR__ = 1

__SIM_DDS__ = 1

__USE_CLANG__ = 1

__USE_VCXX_CLANG__ = 1

ObjDir = obj

HLS_SOURCES = ../../../../test_covariance.cpp ../../../../test_evd.cpp ../../../../main.cpp ../../../../welford_covariance.cpp ../../../../qr_iteration.cpp ../../../../top.cpp

override TARGET := csim.exe

AUTOPILOT_ROOT := C:/Xilinx/Vitis_HLS/2024.1
AUTOPILOT_MACH := win64
ifdef AP_GCC_M32
  AUTOPILOT_MACH := Linux_x86
  IFLAG += -m32
endif
ifndef AP_GCC_PATH
  AP_GCC_PATH := C:/Xilinx/Vitis_HLS/2024.1/tps/win64/msys64/mingw64/bin
endif
AUTOPILOT_TOOL := ${AUTOPILOT_ROOT}/${AUTOPILOT_MACH}/tools
AP_CLANG_PATH := ${XILINX_VCXX}/libexec
AUTOPILOT_TECH := ${AUTOPILOT_ROOT}/common/technology


IFLAG += -I "${AUTOPILOT_ROOT}/include"
IFLAG += -I "${AUTOPILOT_ROOT}/include/ap_sysc"
IFLAG += -I "${AUTOPILOT_TECH}/generic/SystemC"
IFLAG += -I "${AUTOPILOT_TECH}/generic/SystemC/AESL_FP_comp"
IFLAG += -I "${AUTOPILOT_TECH}/generic/SystemC/AESL_comp"
IFLAG += -I "${AUTOPILOT_TOOL}/auto_cc/include"
IFLAG += -D__HLS_COSIM__

IFLAG += -D__HLS_CSIM__

IFLAG += -D__VITIS_HLS__

IFLAG += -D__SIM_FPO__

IFLAG += -D__SIM_FFT__

IFLAG += -D__SIM_FIR__

IFLAG += -D__SIM_DDS__

IFLAG += -D__DSP48E2__
LFLAG += -Wl,--stack,0x40000000
IFLAG += -g
IFLAG += -DNT
LFLAG += -Wl,--enable-auto-import 
DFLAG += -D__xilinx_ip_top= -DAESL_TB
CCFLAG += -Werror=return-type
CCFLAG += -Wno-abi
CCFLAG += -fdebug-default-version=4
CCFLAG += --sysroot=C:/Xilinx/Vitis_HLS/2024.1/tps/mingw/10.0.0/win64.o/nt
CCFLAG += -Werror=uninitialized
CCFLAG += -Wno-c++11-narrowing
CCFLAG += -Wno-error=sometimes-uninitialized
LFLAG += --sysroot=C:/Xilinx/Vitis_HLS/2024.1/tps/mingw/10.0.0/win64.o/nt



include ./Makefile.rules

all: $(TARGET)



$(ObjDir)/test_covariance.o: ../../../../test_covariance.cpp $(ObjDir)/.dir
	$(Echo) "   Compiling ../../../../test_covariance.cpp in $(BuildMode) mode" $(AVE_DIR_DLOG)
	$(Verb)  $(CXX) -std=gnu++14 ${CCFLAG} -c -MMD -IC:/Users/matt/OneDrive/Dokumente/__Master/Vitis_HLS/hls-esprit/esprit/Vitis_Libraries/solver/L1/include/hw -Wno-unknown-pragmas -Wno-unknown-pragmas  $(IFLAG) $(DFLAG) $< -o $@ ; \

-include $(ObjDir)/test_covariance.d

$(ObjDir)/test_evd.o: ../../../../test_evd.cpp $(ObjDir)/.dir
	$(Echo) "   Compiling ../../../../test_evd.cpp in $(BuildMode) mode" $(AVE_DIR_DLOG)
	$(Verb)  $(CXX) -std=gnu++14 ${CCFLAG} -c -MMD -IC:/Users/matt/OneDrive/Dokumente/__Master/Vitis_HLS/hls-esprit/esprit/Vitis_Libraries/solver/L1/include/hw -Wno-unknown-pragmas -Wno-unknown-pragmas  $(IFLAG) $(DFLAG) $< -o $@ ; \

-include $(ObjDir)/test_evd.d

$(ObjDir)/main.o: ../../../../main.cpp $(ObjDir)/.dir
	$(Echo) "   Compiling ../../../../main.cpp in $(BuildMode) mode" $(AVE_DIR_DLOG)
	$(Verb)  $(CXX) -std=gnu++14 ${CCFLAG} -c -MMD -IC:/Users/matt/OneDrive/Dokumente/__Master/Vitis_HLS/hls-esprit/esprit/Vitis_Libraries/solver/L1/include/hw -Wno-unknown-pragmas -Wno-unknown-pragmas  $(IFLAG) $(DFLAG) $< -o $@ ; \

-include $(ObjDir)/main.d

$(ObjDir)/welford_covariance.o: ../../../../welford_covariance.cpp $(ObjDir)/.dir
	$(Echo) "   Compiling ../../../../welford_covariance.cpp in $(BuildMode) mode" $(AVE_DIR_DLOG)
	$(Verb)  $(CXX) -std=gnu++14 ${CCFLAG} -c -MMD -IC:/Users/matt/OneDrive/Dokumente/__Master/Vitis_HLS/hls-esprit/esprit/Vitis_Libraries/solver/L1/include/hw  $(IFLAG) $(DFLAG) $< -o $@ ; \

-include $(ObjDir)/welford_covariance.d

$(ObjDir)/qr_iteration.o: ../../../../qr_iteration.cpp $(ObjDir)/.dir
	$(Echo) "   Compiling ../../../../qr_iteration.cpp in $(BuildMode) mode" $(AVE_DIR_DLOG)
	$(Verb)  $(CXX) -std=gnu++14 ${CCFLAG} -c -MMD -IC:/Users/matt/OneDrive/Dokumente/__Master/Vitis_HLS/hls-esprit/esprit/Vitis_Libraries/solver/L1/include/hw  $(IFLAG) $(DFLAG) $< -o $@ ; \

-include $(ObjDir)/qr_iteration.d

$(ObjDir)/top.o: ../../../../top.cpp $(ObjDir)/.dir
	$(Echo) "   Compiling ../../../../top.cpp in $(BuildMode) mode" $(AVE_DIR_DLOG)
	$(Verb)  $(CXX) -std=gnu++14 ${CCFLAG} -c -MMD -IC:/Users/matt/OneDrive/Dokumente/__Master/Vitis_HLS/hls-esprit/esprit/Vitis_Libraries/solver/L1/include/hw  $(IFLAG) $(DFLAG) $< -o $@ ; \

-include $(ObjDir)/top.d
