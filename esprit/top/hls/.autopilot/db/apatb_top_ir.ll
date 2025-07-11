; ModuleID = 'C:/Users/matt/OneDrive/Dokumente/__Master/Vitis_HLS/hls-esprit/esprit/top/hls/.autopilot/db/a.g.ld.5.gdce.bc'
source_filename = "llvm-link"
target datalayout = "e-m:e-i64:64-i128:128-i256:256-i512:512-i1024:1024-i2048:2048-i4096:4096-n8:16:32:64-S128-v16:16-v24:32-v32:32-v48:64-v96:128-v192:256-v256:256-v512:512-v1024:1024"
target triple = "fpga64-xilinx-none"

%struct.top_axil_args = type { float, float, float, i32, i32, i32, i32, i8 }
%"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>" = type { %"struct.ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>" }
%"struct.ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>" = type { %"struct.ap_fixed_base<16, 1, true, AP_TRN, AP_WRAP, 0>" }
%"struct.ap_fixed_base<16, 1, true, AP_TRN, AP_WRAP, 0>" = type { %"struct.ssdm_int<16, true>" }
%"struct.ssdm_int<16, true>" = type { i16 }
%"class.hls::stream<hls::axis<int, 0, 0, 0, '\5Cx11', true>, 0>" = type { %"struct.hls::axis<int, 0, 0, 0, '\5Cx11', true>" }
%"struct.hls::axis<int, 0, 0, 0, '\5Cx11', true>" = type { i32, %"struct.hls::axis_disabled_signal", %"struct.hls::axis_disabled_signal", %"struct.hls::axis_disabled_signal", %"struct.ap_uint<1>", %"struct.hls::axis_disabled_signal", %"struct.hls::axis_disabled_signal" }
%"struct.ap_uint<1>" = type { %"struct.ap_int_base<1, false>" }
%"struct.ap_int_base<1, false>" = type { %"struct.ssdm_int<1, false>" }
%"struct.ssdm_int<1, false>" = type { i1 }
%"struct.hls::axis_disabled_signal" = type { i8 }

; Function Attrs: inaccessiblememonly nounwind willreturn
declare void @llvm.sideeffect() #0

; Function Attrs: noinline
define void @apatb_top_ir(%struct.top_axil_args* noalias nocapture nonnull readonly %args, %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* noalias nocapture nonnull dereferenceable(2) %in1_real, %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* noalias nocapture nonnull dereferenceable(2) %in1_imag, %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* noalias nocapture nonnull dereferenceable(2) %in2_real, %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* noalias nocapture nonnull dereferenceable(2) %in2_imag, %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* noalias nocapture nonnull dereferenceable(2) %in3_real, %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* noalias nocapture nonnull dereferenceable(2) %in3_imag, %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* noalias nocapture nonnull dereferenceable(2) %in4_real, %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* noalias nocapture nonnull dereferenceable(2) %in4_imag, %"class.hls::stream<hls::axis<int, 0, 0, 0, '\5Cx11', true>, 0>"* noalias nonnull dereferenceable(12) %outStrm) local_unnamed_addr #1 {
entry:
  %args_copy.0 = alloca float, align 512
  %args_copy.1 = alloca float, align 512
  %args_copy.2 = alloca float, align 512
  %args_copy.3 = alloca i32, align 512
  %args_copy.4 = alloca i32, align 512
  %args_copy.5 = alloca i32, align 512
  %args_copy.6 = alloca i32, align 512
  %args_copy.7 = alloca i8, align 512
  %in1_real_copy = alloca i16, align 512
  call void @llvm.sideeffect() #8 [ "stream_interface"(i16* %in1_real_copy, i32 0) ]
  %in1_imag_copy = alloca i16, align 512
  call void @llvm.sideeffect() #8 [ "stream_interface"(i16* %in1_imag_copy, i32 0) ]
  %in2_real_copy = alloca i16, align 512
  call void @llvm.sideeffect() #8 [ "stream_interface"(i16* %in2_real_copy, i32 0) ]
  %in2_imag_copy = alloca i16, align 512
  call void @llvm.sideeffect() #8 [ "stream_interface"(i16* %in2_imag_copy, i32 0) ]
  %in3_real_copy = alloca i16, align 512
  call void @llvm.sideeffect() #8 [ "stream_interface"(i16* %in3_real_copy, i32 0) ]
  %in3_imag_copy = alloca i16, align 512
  call void @llvm.sideeffect() #8 [ "stream_interface"(i16* %in3_imag_copy, i32 0) ]
  %in4_real_copy = alloca i16, align 512
  call void @llvm.sideeffect() #8 [ "stream_interface"(i16* %in4_real_copy, i32 0) ]
  %in4_imag_copy = alloca i16, align 512
  call void @llvm.sideeffect() #8 [ "stream_interface"(i16* %in4_imag_copy, i32 0) ]
  %outStrm_copy.data = alloca i32, align 512
  %outStrm_copy.last = alloca i1, align 512
  call fastcc void @copy_in(%struct.top_axil_args* nonnull %args, float* nonnull align 512 %args_copy.0, float* nonnull align 512 %args_copy.1, float* nonnull align 512 %args_copy.2, i32* nonnull align 512 %args_copy.3, i32* nonnull align 512 %args_copy.4, i32* nonnull align 512 %args_copy.5, i32* nonnull align 512 %args_copy.6, i8* nonnull align 512 %args_copy.7, %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* nonnull %in1_real, i16* nonnull align 512 %in1_real_copy, %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* nonnull %in1_imag, i16* nonnull align 512 %in1_imag_copy, %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* nonnull %in2_real, i16* nonnull align 512 %in2_real_copy, %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* nonnull %in2_imag, i16* nonnull align 512 %in2_imag_copy, %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* nonnull %in3_real, i16* nonnull align 512 %in3_real_copy, %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* nonnull %in3_imag, i16* nonnull align 512 %in3_imag_copy, %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* nonnull %in4_real, i16* nonnull align 512 %in4_real_copy, %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* nonnull %in4_imag, i16* nonnull align 512 %in4_imag_copy, %"class.hls::stream<hls::axis<int, 0, 0, 0, '\5Cx11', true>, 0>"* nonnull %outStrm, i32* nonnull align 512 %outStrm_copy.data, i1* nonnull align 512 %outStrm_copy.last)
  call void @apatb_top_hw(float* %args_copy.0, float* %args_copy.1, float* %args_copy.2, i32* %args_copy.3, i32* %args_copy.4, i32* %args_copy.5, i32* %args_copy.6, i8* %args_copy.7, i16* %in1_real_copy, i16* %in1_imag_copy, i16* %in2_real_copy, i16* %in2_imag_copy, i16* %in3_real_copy, i16* %in3_imag_copy, i16* %in4_real_copy, i16* %in4_imag_copy, i32* %outStrm_copy.data, i1* %outStrm_copy.last)
  call void @copy_back(%struct.top_axil_args* %args, float* %args_copy.0, float* %args_copy.1, float* %args_copy.2, i32* %args_copy.3, i32* %args_copy.4, i32* %args_copy.5, i32* %args_copy.6, i8* %args_copy.7, %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* %in1_real, i16* %in1_real_copy, %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* %in1_imag, i16* %in1_imag_copy, %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* %in2_real, i16* %in2_real_copy, %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* %in2_imag, i16* %in2_imag_copy, %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* %in3_real, i16* %in3_real_copy, %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* %in3_imag, i16* %in3_imag_copy, %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* %in4_real, i16* %in4_real_copy, %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* %in4_imag, i16* %in4_imag_copy, %"class.hls::stream<hls::axis<int, 0, 0, 0, '\5Cx11', true>, 0>"* %outStrm, i32* %outStrm_copy.data, i1* %outStrm_copy.last)
  ret void
}

; Function Attrs: argmemonly noinline willreturn
define internal fastcc void @copy_in(%struct.top_axil_args* noalias readonly "unpacked"="0", float* noalias nocapture align 512 "unpacked"="1.0" %.0, float* noalias nocapture align 512 "unpacked"="1.1" %.1, float* noalias nocapture align 512 "unpacked"="1.2" %.2, i32* noalias nocapture align 512 "unpacked"="1.3" %.3, i32* noalias nocapture align 512 "unpacked"="1.4" %.4, i32* noalias nocapture align 512 "unpacked"="1.5" %.5, i32* noalias nocapture align 512 "unpacked"="1.6" %.6, i8* noalias nocapture align 512 "unpacked"="1.7" %.7, %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* noalias "unpacked"="2", i16* noalias nocapture align 512 "unpacked"="3.0", %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* noalias "unpacked"="4", i16* noalias nocapture align 512 "unpacked"="5.0", %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* noalias "unpacked"="6", i16* noalias nocapture align 512 "unpacked"="7.0", %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* noalias "unpacked"="8", i16* noalias nocapture align 512 "unpacked"="9.0", %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* noalias "unpacked"="10", i16* noalias nocapture align 512 "unpacked"="11.0", %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* noalias "unpacked"="12", i16* noalias nocapture align 512 "unpacked"="13.0", %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* noalias "unpacked"="14", i16* noalias nocapture align 512 "unpacked"="15.0", %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* noalias "unpacked"="16", i16* noalias nocapture align 512 "unpacked"="17.0", %"class.hls::stream<hls::axis<int, 0, 0, 0, '\5Cx11', true>, 0>"* noalias "unpacked"="18", i32* noalias align 512 "unpacked"="19.0" %_V_data_V, i1* noalias align 512 "unpacked"="19.1" %_V_last_V) unnamed_addr #2 {
entry:
  call fastcc void @onebyonecpy_hls.p0struct.top_axil_args(float* align 512 %.0, float* align 512 %.1, float* align 512 %.2, i32* align 512 %.3, i32* align 512 %.4, i32* align 512 %.5, i32* align 512 %.6, i8* align 512 %.7, %struct.top_axil_args* %0)
  call fastcc void @"onebyonecpy_hls.p0class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"(i16* align 512 %2, %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* %1)
  call fastcc void @"onebyonecpy_hls.p0class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"(i16* align 512 %4, %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* %3)
  call fastcc void @"onebyonecpy_hls.p0class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"(i16* align 512 %6, %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* %5)
  call fastcc void @"onebyonecpy_hls.p0class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"(i16* align 512 %8, %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* %7)
  call fastcc void @"onebyonecpy_hls.p0class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"(i16* align 512 %10, %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* %9)
  call fastcc void @"onebyonecpy_hls.p0class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"(i16* align 512 %12, %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* %11)
  call fastcc void @"onebyonecpy_hls.p0class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"(i16* align 512 %14, %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* %13)
  call fastcc void @"onebyonecpy_hls.p0class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"(i16* align 512 %16, %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* %15)
  call fastcc void @"onebyonecpy_hls.p0class.hls::stream<hls::axis<int, 0, 0, 0, '\5Cx11', true>, 0>.872"(i32* align 512 %_V_data_V, i1* align 512 %_V_last_V, %"class.hls::stream<hls::axis<int, 0, 0, 0, '\5Cx11', true>, 0>"* %17)
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define internal fastcc void @onebyonecpy_hls.p0struct.top_axil_args(float* noalias nocapture align 512 "unpacked"="0.0" %dst.01, float* noalias nocapture align 512 "unpacked"="0.1" %dst.12, float* noalias nocapture align 512 "unpacked"="0.2" %dst.23, i32* noalias nocapture align 512 "unpacked"="0.3" %dst.34, i32* noalias nocapture align 512 "unpacked"="0.4" %dst.45, i32* noalias nocapture align 512 "unpacked"="0.5" %dst.56, i32* noalias nocapture align 512 "unpacked"="0.6" %dst.67, i8* noalias nocapture align 512 "unpacked"="0.7" %dst.78, %struct.top_axil_args* noalias readonly "unpacked"="1" %src) unnamed_addr #3 {
entry:
  %0 = icmp eq %struct.top_axil_args* %src, null
  br i1 %0, label %ret, label %copy

copy:                                             ; preds = %entry
  %src.0 = getelementptr %struct.top_axil_args, %struct.top_axil_args* %src, i64 0, i32 0
  %1 = load float, float* %src.0, align 4
  store float %1, float* %dst.01, align 512
  %src.1 = getelementptr %struct.top_axil_args, %struct.top_axil_args* %src, i64 0, i32 1
  %2 = load float, float* %src.1, align 4
  store float %2, float* %dst.12, align 512
  %src.2 = getelementptr %struct.top_axil_args, %struct.top_axil_args* %src, i64 0, i32 2
  %3 = load float, float* %src.2, align 4
  store float %3, float* %dst.23, align 512
  %src.3 = getelementptr %struct.top_axil_args, %struct.top_axil_args* %src, i64 0, i32 3
  %4 = load i32, i32* %src.3, align 4
  store i32 %4, i32* %dst.34, align 512
  %src.4 = getelementptr %struct.top_axil_args, %struct.top_axil_args* %src, i64 0, i32 4
  %5 = load i32, i32* %src.4, align 4
  store i32 %5, i32* %dst.45, align 512
  %src.5 = getelementptr %struct.top_axil_args, %struct.top_axil_args* %src, i64 0, i32 5
  %6 = load i32, i32* %src.5, align 4
  store i32 %6, i32* %dst.56, align 512
  %src.6 = getelementptr %struct.top_axil_args, %struct.top_axil_args* %src, i64 0, i32 6
  %7 = load i32, i32* %src.6, align 4
  store i32 %7, i32* %dst.67, align 512
  %src.7 = getelementptr %struct.top_axil_args, %struct.top_axil_args* %src, i64 0, i32 7
  %8 = load i8, i8* %src.7, align 1
  store i8 %8, i8* %dst.78, align 512
  br label %ret

ret:                                              ; preds = %copy, %entry
  ret void
}

; Function Attrs: argmemonly noinline willreturn
define internal fastcc void @"onebyonecpy_hls.p0class.hls::stream<hls::axis<int, 0, 0, 0, '\5Cx11', true>, 0>"(%"class.hls::stream<hls::axis<int, 0, 0, 0, '\5Cx11', true>, 0>"* noalias %dst, i32* noalias align 512 "unpacked"="1.0" %src_V_data_V, i1* noalias align 512 "unpacked"="1.1" %src_V_last_V) unnamed_addr #4 {
entry:
  %0 = icmp eq %"class.hls::stream<hls::axis<int, 0, 0, 0, '\5Cx11', true>, 0>"* %dst, null
  br i1 %0, label %ret, label %copy

copy:                                             ; preds = %entry
  call fastcc void @"streamcpy_hls.p0class.hls::stream<hls::axis<int, 0, 0, 0, '\5Cx11', true>, 0>"(%"class.hls::stream<hls::axis<int, 0, 0, 0, '\5Cx11', true>, 0>"* nonnull %dst, i32* align 512 %src_V_data_V, i1* align 512 %src_V_last_V)
  br label %ret

ret:                                              ; preds = %copy, %entry
  ret void
}

; Function Attrs: argmemonly noinline willreturn
define internal fastcc void @"streamcpy_hls.p0class.hls::stream<hls::axis<int, 0, 0, 0, '\5Cx11', true>, 0>"(%"class.hls::stream<hls::axis<int, 0, 0, 0, '\5Cx11', true>, 0>"* noalias nocapture, i32* noalias nocapture align 512 "unpacked"="1.0" %_V_data_V, i1* noalias nocapture align 512 "unpacked"="1.1" %_V_last_V) unnamed_addr #5 {
entry:
  %1 = alloca i32
  %2 = alloca i1
  %3 = alloca %"class.hls::stream<hls::axis<int, 0, 0, 0, '\5Cx11', true>, 0>"
  br label %empty

empty:                                            ; preds = %push, %entry
  %4 = bitcast i32* %_V_data_V to i8*
  %5 = call i1 @fpga_fifo_not_empty_4(i8* %4)
  br i1 %5, label %push, label %ret

push:                                             ; preds = %empty
  %6 = bitcast i32* %1 to i8*
  %7 = bitcast i32* %_V_data_V to i8*
  call void @fpga_fifo_pop_4(i8* %6, i8* %7)
  %8 = load volatile i32, i32* %1
  %9 = bitcast i1* %2 to i8*
  %10 = bitcast i1* %_V_last_V to i8*
  call void @fpga_fifo_pop_1(i8* %9, i8* %10)
  %11 = bitcast i1* %2 to i8*
  %12 = load i8, i8* %11
  %13 = trunc i8 %12 to i1
  %.fca.0.0.insert = insertvalue %"class.hls::stream<hls::axis<int, 0, 0, 0, '\5Cx11', true>, 0>" undef, i32 %8, 0, 0
  %.fca.0.4.0.0.0.insert = insertvalue %"class.hls::stream<hls::axis<int, 0, 0, 0, '\5Cx11', true>, 0>" %.fca.0.0.insert, i1 %13, 0, 4, 0, 0, 0
  store %"class.hls::stream<hls::axis<int, 0, 0, 0, '\5Cx11', true>, 0>" %.fca.0.4.0.0.0.insert, %"class.hls::stream<hls::axis<int, 0, 0, 0, '\5Cx11', true>, 0>"* %3
  %14 = bitcast %"class.hls::stream<hls::axis<int, 0, 0, 0, '\5Cx11', true>, 0>"* %3 to i8*
  %15 = bitcast %"class.hls::stream<hls::axis<int, 0, 0, 0, '\5Cx11', true>, 0>"* %0 to i8*
  call void @fpga_fifo_push_12(i8* %14, i8* %15)
  br label %empty, !llvm.loop !5

ret:                                              ; preds = %empty
  ret void
}

; Function Attrs: argmemonly noinline willreturn
define internal fastcc void @copy_out(%struct.top_axil_args* noalias "unpacked"="0", float* noalias nocapture readonly align 512 "unpacked"="1.0" %.0, float* noalias nocapture readonly align 512 "unpacked"="1.1" %.1, float* noalias nocapture readonly align 512 "unpacked"="1.2" %.2, i32* noalias nocapture readonly align 512 "unpacked"="1.3" %.3, i32* noalias nocapture readonly align 512 "unpacked"="1.4" %.4, i32* noalias nocapture readonly align 512 "unpacked"="1.5" %.5, i32* noalias nocapture readonly align 512 "unpacked"="1.6" %.6, i8* noalias nocapture readonly align 512 "unpacked"="1.7" %.7, %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* noalias "unpacked"="2", i16* noalias nocapture align 512 "unpacked"="3.0", %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* noalias "unpacked"="4", i16* noalias nocapture align 512 "unpacked"="5.0", %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* noalias "unpacked"="6", i16* noalias nocapture align 512 "unpacked"="7.0", %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* noalias "unpacked"="8", i16* noalias nocapture align 512 "unpacked"="9.0", %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* noalias "unpacked"="10", i16* noalias nocapture align 512 "unpacked"="11.0", %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* noalias "unpacked"="12", i16* noalias nocapture align 512 "unpacked"="13.0", %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* noalias "unpacked"="14", i16* noalias nocapture align 512 "unpacked"="15.0", %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* noalias "unpacked"="16", i16* noalias nocapture align 512 "unpacked"="17.0", %"class.hls::stream<hls::axis<int, 0, 0, 0, '\5Cx11', true>, 0>"* noalias "unpacked"="18", i32* noalias align 512 "unpacked"="19.0" %_V_data_V, i1* noalias align 512 "unpacked"="19.1" %_V_last_V) unnamed_addr #6 {
entry:
  call fastcc void @onebyonecpy_hls.p0struct.top_axil_args.725(%struct.top_axil_args* %0, float* align 512 %.0, float* align 512 %.1, float* align 512 %.2, i32* align 512 %.3, i32* align 512 %.4, i32* align 512 %.5, i32* align 512 %.6, i8* align 512 %.7)
  call fastcc void @"onebyonecpy_hls.p0class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>.741"(%"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* %1, i16* align 512 %2)
  call fastcc void @"onebyonecpy_hls.p0class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>.741"(%"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* %3, i16* align 512 %4)
  call fastcc void @"onebyonecpy_hls.p0class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>.741"(%"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* %5, i16* align 512 %6)
  call fastcc void @"onebyonecpy_hls.p0class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>.741"(%"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* %7, i16* align 512 %8)
  call fastcc void @"onebyonecpy_hls.p0class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>.741"(%"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* %9, i16* align 512 %10)
  call fastcc void @"onebyonecpy_hls.p0class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>.741"(%"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* %11, i16* align 512 %12)
  call fastcc void @"onebyonecpy_hls.p0class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>.741"(%"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* %13, i16* align 512 %14)
  call fastcc void @"onebyonecpy_hls.p0class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>.741"(%"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* %15, i16* align 512 %16)
  call fastcc void @"onebyonecpy_hls.p0class.hls::stream<hls::axis<int, 0, 0, 0, '\5Cx11', true>, 0>"(%"class.hls::stream<hls::axis<int, 0, 0, 0, '\5Cx11', true>, 0>"* %17, i32* align 512 %_V_data_V, i1* align 512 %_V_last_V)
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define internal fastcc void @onebyonecpy_hls.p0struct.top_axil_args.725(%struct.top_axil_args* noalias "unpacked"="0" %dst, float* noalias nocapture readonly align 512 "unpacked"="1.0" %src.01, float* noalias nocapture readonly align 512 "unpacked"="1.1" %src.12, float* noalias nocapture readonly align 512 "unpacked"="1.2" %src.23, i32* noalias nocapture readonly align 512 "unpacked"="1.3" %src.34, i32* noalias nocapture readonly align 512 "unpacked"="1.4" %src.45, i32* noalias nocapture readonly align 512 "unpacked"="1.5" %src.56, i32* noalias nocapture readonly align 512 "unpacked"="1.6" %src.67, i8* noalias nocapture readonly align 512 "unpacked"="1.7" %src.78) unnamed_addr #3 {
entry:
  %0 = icmp eq %struct.top_axil_args* %dst, null
  br i1 %0, label %ret, label %copy

copy:                                             ; preds = %entry
  %dst.0 = getelementptr %struct.top_axil_args, %struct.top_axil_args* %dst, i64 0, i32 0
  %1 = load float, float* %src.01, align 512
  store float %1, float* %dst.0, align 4
  %dst.1 = getelementptr %struct.top_axil_args, %struct.top_axil_args* %dst, i64 0, i32 1
  %2 = load float, float* %src.12, align 512
  store float %2, float* %dst.1, align 4
  %dst.2 = getelementptr %struct.top_axil_args, %struct.top_axil_args* %dst, i64 0, i32 2
  %3 = load float, float* %src.23, align 512
  store float %3, float* %dst.2, align 4
  %dst.3 = getelementptr %struct.top_axil_args, %struct.top_axil_args* %dst, i64 0, i32 3
  %4 = load i32, i32* %src.34, align 512
  store i32 %4, i32* %dst.3, align 4
  %dst.4 = getelementptr %struct.top_axil_args, %struct.top_axil_args* %dst, i64 0, i32 4
  %5 = load i32, i32* %src.45, align 512
  store i32 %5, i32* %dst.4, align 4
  %dst.5 = getelementptr %struct.top_axil_args, %struct.top_axil_args* %dst, i64 0, i32 5
  %6 = load i32, i32* %src.56, align 512
  store i32 %6, i32* %dst.5, align 4
  %dst.6 = getelementptr %struct.top_axil_args, %struct.top_axil_args* %dst, i64 0, i32 6
  %7 = load i32, i32* %src.67, align 512
  store i32 %7, i32* %dst.6, align 4
  %dst.7 = getelementptr %struct.top_axil_args, %struct.top_axil_args* %dst, i64 0, i32 7
  %8 = load i8, i8* %src.78, align 512
  store i8 %8, i8* %dst.7, align 1
  br label %ret

ret:                                              ; preds = %copy, %entry
  ret void
}

; Function Attrs: argmemonly noinline willreturn
define internal fastcc void @"onebyonecpy_hls.p0class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"(i16* noalias nocapture align 512 "unpacked"="0.0" %dst, %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* noalias "unpacked"="1" %src) unnamed_addr #4 {
entry:
  %0 = icmp eq %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* %src, null
  br i1 %0, label %ret, label %copy

copy:                                             ; preds = %entry
  call fastcc void @"streamcpy_hls.p0class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>.735"(i16* align 512 %dst, %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* nonnull %src)
  br label %ret

ret:                                              ; preds = %copy, %entry
  ret void
}

; Function Attrs: argmemonly noinline willreturn
define internal fastcc void @"streamcpy_hls.p0class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>.735"(i16* noalias nocapture align 512 "unpacked"="0.0", %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* noalias nocapture "unpacked"="1") unnamed_addr #5 {
entry:
  %2 = alloca %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"
  %3 = alloca i16
  br label %empty

empty:                                            ; preds = %push, %entry
  %4 = bitcast %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* %1 to i8*
  %5 = call i1 @fpga_fifo_not_empty_2(i8* %4)
  br i1 %5, label %push, label %ret

push:                                             ; preds = %empty
  %6 = bitcast %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* %2 to i8*
  %7 = bitcast %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* %1 to i8*
  call void @fpga_fifo_pop_2(i8* %6, i8* %7)
  %8 = load volatile %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>", %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* %2
  %.evi = extractvalue %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>" %8, 0, 0, 0, 0
  store i16 %.evi, i16* %3
  %9 = bitcast i16* %3 to i8*
  %10 = bitcast i16* %0 to i8*
  call void @fpga_fifo_push_2(i8* %9, i8* %10)
  br label %empty, !llvm.loop !7

ret:                                              ; preds = %empty
  ret void
}

; Function Attrs: argmemonly noinline willreturn
define internal fastcc void @"onebyonecpy_hls.p0class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>.741"(%"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* noalias "unpacked"="0" %dst, i16* noalias nocapture align 512 "unpacked"="1.0" %src) unnamed_addr #4 {
entry:
  %0 = icmp eq %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* %dst, null
  br i1 %0, label %ret, label %copy

copy:                                             ; preds = %entry
  call fastcc void @"streamcpy_hls.p0class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>.744"(%"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* nonnull %dst, i16* align 512 %src)
  br label %ret

ret:                                              ; preds = %copy, %entry
  ret void
}

; Function Attrs: argmemonly noinline willreturn
define internal fastcc void @"streamcpy_hls.p0class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>.744"(%"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* noalias nocapture "unpacked"="0", i16* noalias nocapture align 512 "unpacked"="1.0") unnamed_addr #5 {
entry:
  %2 = alloca i16
  %3 = alloca %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"
  br label %empty

empty:                                            ; preds = %push, %entry
  %4 = bitcast i16* %1 to i8*
  %5 = call i1 @fpga_fifo_not_empty_2(i8* %4)
  br i1 %5, label %push, label %ret

push:                                             ; preds = %empty
  %6 = bitcast i16* %2 to i8*
  %7 = bitcast i16* %1 to i8*
  call void @fpga_fifo_pop_2(i8* %6, i8* %7)
  %8 = load volatile i16, i16* %2
  %.ivi = insertvalue %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>" undef, i16 %8, 0, 0, 0, 0
  store %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>" %.ivi, %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* %3
  %9 = bitcast %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* %3 to i8*
  %10 = bitcast %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* %0 to i8*
  call void @fpga_fifo_push_2(i8* %9, i8* %10)
  br label %empty, !llvm.loop !8

ret:                                              ; preds = %empty
  ret void
}

; Function Attrs: argmemonly noinline willreturn
define internal fastcc void @"onebyonecpy_hls.p0class.hls::stream<hls::axis<int, 0, 0, 0, '\5Cx11', true>, 0>.872"(i32* noalias align 512 "unpacked"="0.0" %dst_V_data_V, i1* noalias align 512 "unpacked"="0.1" %dst_V_last_V, %"class.hls::stream<hls::axis<int, 0, 0, 0, '\5Cx11', true>, 0>"* noalias %src) unnamed_addr #4 {
entry:
  %0 = icmp eq %"class.hls::stream<hls::axis<int, 0, 0, 0, '\5Cx11', true>, 0>"* %src, null
  br i1 %0, label %ret, label %copy

copy:                                             ; preds = %entry
  call fastcc void @"streamcpy_hls.p0class.hls::stream<hls::axis<int, 0, 0, 0, '\5Cx11', true>, 0>.875"(i32* align 512 %dst_V_data_V, i1* align 512 %dst_V_last_V, %"class.hls::stream<hls::axis<int, 0, 0, 0, '\5Cx11', true>, 0>"* nonnull %src)
  br label %ret

ret:                                              ; preds = %copy, %entry
  ret void
}

; Function Attrs: argmemonly noinline willreturn
define internal fastcc void @"streamcpy_hls.p0class.hls::stream<hls::axis<int, 0, 0, 0, '\5Cx11', true>, 0>.875"(i32* noalias nocapture align 512 "unpacked"="0.0" %_V_data_V, i1* noalias nocapture align 512 "unpacked"="0.1" %_V_last_V, %"class.hls::stream<hls::axis<int, 0, 0, 0, '\5Cx11', true>, 0>"* noalias nocapture) unnamed_addr #5 {
entry:
  %1 = alloca %"class.hls::stream<hls::axis<int, 0, 0, 0, '\5Cx11', true>, 0>"
  %2 = alloca i32
  %3 = alloca i1
  br label %empty

empty:                                            ; preds = %push, %entry
  %4 = bitcast %"class.hls::stream<hls::axis<int, 0, 0, 0, '\5Cx11', true>, 0>"* %0 to i8*
  %5 = call i1 @fpga_fifo_not_empty_12(i8* %4)
  br i1 %5, label %push, label %ret

push:                                             ; preds = %empty
  %6 = bitcast %"class.hls::stream<hls::axis<int, 0, 0, 0, '\5Cx11', true>, 0>"* %1 to i8*
  %7 = bitcast %"class.hls::stream<hls::axis<int, 0, 0, 0, '\5Cx11', true>, 0>"* %0 to i8*
  call void @fpga_fifo_pop_12(i8* %6, i8* %7)
  %8 = load volatile %"class.hls::stream<hls::axis<int, 0, 0, 0, '\5Cx11', true>, 0>", %"class.hls::stream<hls::axis<int, 0, 0, 0, '\5Cx11', true>, 0>"* %1
  %.fca.0.0.extract = extractvalue %"class.hls::stream<hls::axis<int, 0, 0, 0, '\5Cx11', true>, 0>" %8, 0, 0
  %.fca.0.4.0.0.0.extract = extractvalue %"class.hls::stream<hls::axis<int, 0, 0, 0, '\5Cx11', true>, 0>" %8, 0, 4, 0, 0, 0
  store i32 %.fca.0.0.extract, i32* %2
  %9 = bitcast i32* %2 to i8*
  %10 = bitcast i32* %_V_data_V to i8*
  call void @fpga_fifo_push_4(i8* %9, i8* %10)
  store i1 %.fca.0.4.0.0.0.extract, i1* %3
  %11 = bitcast i1* %3 to i8*
  %12 = bitcast i1* %_V_last_V to i8*
  call void @fpga_fifo_push_1(i8* %11, i8* %12)
  br label %empty, !llvm.loop !5

ret:                                              ; preds = %empty
  ret void
}

declare void @apatb_top_hw(float*, float*, float*, i32*, i32*, i32*, i32*, i8*, i16*, i16*, i16*, i16*, i16*, i16*, i16*, i16*, i32*, i1*)

; Function Attrs: argmemonly noinline willreturn
define internal fastcc void @copy_back(%struct.top_axil_args* noalias "unpacked"="0", float* noalias nocapture readonly align 512 "unpacked"="1.0" %.0, float* noalias nocapture readonly align 512 "unpacked"="1.1" %.1, float* noalias nocapture readonly align 512 "unpacked"="1.2" %.2, i32* noalias nocapture readonly align 512 "unpacked"="1.3" %.3, i32* noalias nocapture readonly align 512 "unpacked"="1.4" %.4, i32* noalias nocapture readonly align 512 "unpacked"="1.5" %.5, i32* noalias nocapture readonly align 512 "unpacked"="1.6" %.6, i8* noalias nocapture readonly align 512 "unpacked"="1.7" %.7, %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* noalias "unpacked"="2", i16* noalias nocapture align 512 "unpacked"="3.0", %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* noalias "unpacked"="4", i16* noalias nocapture align 512 "unpacked"="5.0", %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* noalias "unpacked"="6", i16* noalias nocapture align 512 "unpacked"="7.0", %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* noalias "unpacked"="8", i16* noalias nocapture align 512 "unpacked"="9.0", %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* noalias "unpacked"="10", i16* noalias nocapture align 512 "unpacked"="11.0", %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* noalias "unpacked"="12", i16* noalias nocapture align 512 "unpacked"="13.0", %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* noalias "unpacked"="14", i16* noalias nocapture align 512 "unpacked"="15.0", %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* noalias "unpacked"="16", i16* noalias nocapture align 512 "unpacked"="17.0", %"class.hls::stream<hls::axis<int, 0, 0, 0, '\5Cx11', true>, 0>"* noalias "unpacked"="18", i32* noalias align 512 "unpacked"="19.0" %_V_data_V, i1* noalias align 512 "unpacked"="19.1" %_V_last_V) unnamed_addr #6 {
entry:
  call fastcc void @"onebyonecpy_hls.p0class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>.741"(%"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* %1, i16* align 512 %2)
  call fastcc void @"onebyonecpy_hls.p0class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>.741"(%"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* %3, i16* align 512 %4)
  call fastcc void @"onebyonecpy_hls.p0class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>.741"(%"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* %5, i16* align 512 %6)
  call fastcc void @"onebyonecpy_hls.p0class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>.741"(%"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* %7, i16* align 512 %8)
  call fastcc void @"onebyonecpy_hls.p0class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>.741"(%"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* %9, i16* align 512 %10)
  call fastcc void @"onebyonecpy_hls.p0class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>.741"(%"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* %11, i16* align 512 %12)
  call fastcc void @"onebyonecpy_hls.p0class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>.741"(%"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* %13, i16* align 512 %14)
  call fastcc void @"onebyonecpy_hls.p0class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>.741"(%"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* %15, i16* align 512 %16)
  call fastcc void @"onebyonecpy_hls.p0class.hls::stream<hls::axis<int, 0, 0, 0, '\5Cx11', true>, 0>"(%"class.hls::stream<hls::axis<int, 0, 0, 0, '\5Cx11', true>, 0>"* %17, i32* align 512 %_V_data_V, i1* align 512 %_V_last_V)
  ret void
}

define void @top_hw_stub_wrapper(float*, float*, float*, i32*, i32*, i32*, i32*, i8*, i16*, i16*, i16*, i16*, i16*, i16*, i16*, i16*, i32*, i1*) #7 {
entry:
  %18 = alloca %struct.top_axil_args
  %19 = alloca %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"
  %20 = alloca %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"
  %21 = alloca %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"
  %22 = alloca %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"
  %23 = alloca %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"
  %24 = alloca %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"
  %25 = alloca %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"
  %26 = alloca %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"
  %27 = alloca %"class.hls::stream<hls::axis<int, 0, 0, 0, '\5Cx11', true>, 0>"
  call void @copy_out(%struct.top_axil_args* %18, float* %0, float* %1, float* %2, i32* %3, i32* %4, i32* %5, i32* %6, i8* %7, %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* %19, i16* %8, %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* %20, i16* %9, %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* %21, i16* %10, %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* %22, i16* %11, %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* %23, i16* %12, %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* %24, i16* %13, %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* %25, i16* %14, %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* %26, i16* %15, %"class.hls::stream<hls::axis<int, 0, 0, 0, '\5Cx11', true>, 0>"* %27, i32* %16, i1* %17)
  call void @top_hw_stub(%struct.top_axil_args* %18, %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* %19, %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* %20, %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* %21, %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* %22, %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* %23, %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* %24, %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* %25, %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* %26, %"class.hls::stream<hls::axis<int, 0, 0, 0, '\5Cx11', true>, 0>"* %27)
  call void @copy_in(%struct.top_axil_args* %18, float* %0, float* %1, float* %2, i32* %3, i32* %4, i32* %5, i32* %6, i8* %7, %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* %19, i16* %8, %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* %20, i16* %9, %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* %21, i16* %10, %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* %22, i16* %11, %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* %23, i16* %12, %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* %24, i16* %13, %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* %25, i16* %14, %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* %26, i16* %15, %"class.hls::stream<hls::axis<int, 0, 0, 0, '\5Cx11', true>, 0>"* %27, i32* %16, i1* %17)
  ret void
}

declare void @top_hw_stub(%struct.top_axil_args* noalias nocapture nonnull readonly, %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* noalias nocapture nonnull, %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* noalias nocapture nonnull, %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* noalias nocapture nonnull, %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* noalias nocapture nonnull, %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* noalias nocapture nonnull, %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* noalias nocapture nonnull, %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* noalias nocapture nonnull, %"class.hls::stream<ap_fixed<16, 1, AP_TRN, AP_WRAP, 0>, 0>"* noalias nocapture nonnull, %"class.hls::stream<hls::axis<int, 0, 0, 0, '\5Cx11', true>, 0>"* noalias nonnull)

declare i1 @fpga_fifo_not_empty_2(i8*)

declare i1 @fpga_fifo_not_empty_12(i8*)

declare i1 @fpga_fifo_not_empty_4(i8*)

declare void @fpga_fifo_pop_4(i8*, i8*)

declare void @fpga_fifo_pop_2(i8*, i8*)

declare void @fpga_fifo_pop_12(i8*, i8*)

declare void @fpga_fifo_pop_1(i8*, i8*)

declare void @fpga_fifo_push_4(i8*, i8*)

declare void @fpga_fifo_push_2(i8*, i8*)

declare void @fpga_fifo_push_12(i8*, i8*)

declare void @fpga_fifo_push_1(i8*, i8*)

attributes #0 = { inaccessiblememonly nounwind willreturn }
attributes #1 = { noinline "fpga.wrapper.func"="wrapper" }
attributes #2 = { argmemonly noinline willreturn "fpga.wrapper.func"="copyin" }
attributes #3 = { argmemonly noinline norecurse willreturn "fpga.wrapper.func"="onebyonecpy_hls" }
attributes #4 = { argmemonly noinline willreturn "fpga.wrapper.func"="onebyonecpy_hls" }
attributes #5 = { argmemonly noinline willreturn "fpga.wrapper.func"="streamcpy_hls" }
attributes #6 = { argmemonly noinline willreturn "fpga.wrapper.func"="copyout" }
attributes #7 = { "fpga.wrapper.func"="stub" }
attributes #8 = { inaccessiblememonly nounwind willreturn "xlx.port.bitwidth"="16" "xlx.source"="user" }

!llvm.dbg.cu = !{}
!llvm.ident = !{!0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0}
!llvm.module.flags = !{!1, !2, !3}
!blackbox_cfg = !{!4}

!0 = !{!"clang version 7.0.0 "}
!1 = !{i32 2, !"Dwarf Version", i32 4}
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{}
!5 = distinct !{!5, !6}
!6 = !{!"llvm.loop.rotate.disable"}
!7 = distinct !{!7, !6}
!8 = distinct !{!8, !6}
