; ModuleID = 'C:/Users/matt/OneDrive/Dokumente/__Master/Vitis_HLS/hls-esprit/esprit/top/hls/.autopilot/db/a.g.ld.5.gdce.bc'
source_filename = "llvm-link"
target datalayout = "e-m:e-i64:64-i128:128-i256:256-i512:512-i1024:1024-i2048:2048-i4096:4096-n8:16:32:64-S128-v16:16-v24:32-v32:32-v48:64-v96:128-v192:256-v256:256-v512:512-v1024:1024"
target triple = "fpga64-xilinx-none"

%struct.top_axil_args = type { float, float, float, i32, i32, i32 }
%"class.hls::stream<hls::x_complex<float>, 0>" = type { %"class.hls::x_complex<float>" }
%"class.hls::x_complex<float>" = type { float, float }
%"class.hls::stream<float, 0>" = type { float }
%"class.hls::stream<int, 0>" = type { i32 }

; Function Attrs: inaccessiblememonly nounwind willreturn
declare void @llvm.sideeffect() #0

; Function Attrs: noinline
define void @apatb_top_ir(%struct.top_axil_args* noalias nocapture nonnull readonly %args, %"class.hls::stream<hls::x_complex<float>, 0>"* noalias nocapture nonnull dereferenceable(8) %vectorXStrm, %"class.hls::stream<float, 0>"* noalias nocapture nonnull dereferenceable(4) %vectorDoAsStrm, %"class.hls::stream<int, 0>"* noalias nocapture nonnull dereferenceable(4) %NumberSourcesStrm) local_unnamed_addr #1 {
entry:
  %args_copy.0 = alloca float, align 512
  %args_copy.1 = alloca float, align 512
  %args_copy.2 = alloca float, align 512
  %args_copy.3 = alloca i32, align 512
  %args_copy.4 = alloca i32, align 512
  %args_copy.5 = alloca i32, align 512
  %vectorXStrm_copy = alloca i64, align 512
  call void @llvm.sideeffect() #9 [ "stream_interface"(i64* %vectorXStrm_copy, i32 0) ]
  %vectorDoAsStrm_copy = alloca float, align 512
  call void @llvm.sideeffect() #10 [ "stream_interface"(float* %vectorDoAsStrm_copy, i32 0) ]
  %NumberSourcesStrm_copy = alloca i32, align 512
  call void @llvm.sideeffect() #10 [ "stream_interface"(i32* %NumberSourcesStrm_copy, i32 0) ]
  call fastcc void @copy_in(%struct.top_axil_args* nonnull %args, float* nonnull align 512 %args_copy.0, float* nonnull align 512 %args_copy.1, float* nonnull align 512 %args_copy.2, i32* nonnull align 512 %args_copy.3, i32* nonnull align 512 %args_copy.4, i32* nonnull align 512 %args_copy.5, %"class.hls::stream<hls::x_complex<float>, 0>"* nonnull %vectorXStrm, i64* nonnull align 512 %vectorXStrm_copy, %"class.hls::stream<float, 0>"* nonnull %vectorDoAsStrm, float* nonnull align 512 %vectorDoAsStrm_copy, %"class.hls::stream<int, 0>"* nonnull %NumberSourcesStrm, i32* nonnull align 512 %NumberSourcesStrm_copy)
  call void @apatb_top_hw(float* %args_copy.0, float* %args_copy.1, float* %args_copy.2, i32* %args_copy.3, i32* %args_copy.4, i32* %args_copy.5, i64* %vectorXStrm_copy, float* %vectorDoAsStrm_copy, i32* %NumberSourcesStrm_copy)
  call void @copy_back(%struct.top_axil_args* %args, float* %args_copy.0, float* %args_copy.1, float* %args_copy.2, i32* %args_copy.3, i32* %args_copy.4, i32* %args_copy.5, %"class.hls::stream<hls::x_complex<float>, 0>"* %vectorXStrm, i64* %vectorXStrm_copy, %"class.hls::stream<float, 0>"* %vectorDoAsStrm, float* %vectorDoAsStrm_copy, %"class.hls::stream<int, 0>"* %NumberSourcesStrm, i32* %NumberSourcesStrm_copy)
  ret void
}

; Function Attrs: argmemonly noinline willreturn
define internal fastcc void @copy_in(%struct.top_axil_args* noalias readonly "unpacked"="0", float* noalias nocapture align 512 "unpacked"="1.0" %.0, float* noalias nocapture align 512 "unpacked"="1.1" %.1, float* noalias nocapture align 512 "unpacked"="1.2" %.2, i32* noalias nocapture align 512 "unpacked"="1.3" %.3, i32* noalias nocapture align 512 "unpacked"="1.4" %.4, i32* noalias nocapture align 512 "unpacked"="1.5" %.5, %"class.hls::stream<hls::x_complex<float>, 0>"* noalias "unpacked"="2", i64* noalias align 512 "unpacked"="3", %"class.hls::stream<float, 0>"* noalias "unpacked"="4", float* noalias nocapture align 512 "unpacked"="5.0", %"class.hls::stream<int, 0>"* noalias "unpacked"="6", i32* noalias nocapture align 512 "unpacked"="7.0") unnamed_addr #2 {
entry:
  call fastcc void @onebyonecpy_hls.p0struct.top_axil_args(float* align 512 %.0, float* align 512 %.1, float* align 512 %.2, i32* align 512 %.3, i32* align 512 %.4, i32* align 512 %.5, %struct.top_axil_args* %0)
  call fastcc void @"onebyonecpy_hls.p0class.hls::stream<hls::x_complex<float>, 0>.841"(i64* align 512 %2, %"class.hls::stream<hls::x_complex<float>, 0>"* %1)
  call fastcc void @"onebyonecpy_hls.p0class.hls::stream<float, 0>"(float* align 512 %4, %"class.hls::stream<float, 0>"* %3)
  call fastcc void @"onebyonecpy_hls.p0class.hls::stream<int, 0>.729"(i32* align 512 %6, %"class.hls::stream<int, 0>"* %5)
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define internal fastcc void @onebyonecpy_hls.p0struct.top_axil_args(float* noalias nocapture align 512 "unpacked"="0.0" %dst.01, float* noalias nocapture align 512 "unpacked"="0.1" %dst.12, float* noalias nocapture align 512 "unpacked"="0.2" %dst.23, i32* noalias nocapture align 512 "unpacked"="0.3" %dst.34, i32* noalias nocapture align 512 "unpacked"="0.4" %dst.45, i32* noalias nocapture align 512 "unpacked"="0.5" %dst.56, %struct.top_axil_args* noalias readonly "unpacked"="1" %src) unnamed_addr #3 {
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
  br label %ret

ret:                                              ; preds = %copy, %entry
  ret void
}

; Function Attrs: argmemonly noinline willreturn
define internal fastcc void @"onebyonecpy_hls.p0class.hls::stream<hls::x_complex<float>, 0>"(%"class.hls::stream<hls::x_complex<float>, 0>"* noalias %dst, i64* noalias align 512 %src) unnamed_addr #4 {
entry:
  %0 = icmp eq %"class.hls::stream<hls::x_complex<float>, 0>"* %dst, null
  %1 = icmp eq i64* %src, null
  %2 = or i1 %0, %1
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  call fastcc void @"streamcpy_hls.p0class.hls::stream<hls::x_complex<float>, 0>"(%"class.hls::stream<hls::x_complex<float>, 0>"* nonnull %dst, i64* nonnull align 512 %src)
  br label %ret

ret:                                              ; preds = %copy, %entry
  ret void
}

; Function Attrs: argmemonly noinline willreturn
define internal fastcc void @"streamcpy_hls.p0class.hls::stream<hls::x_complex<float>, 0>"(%"class.hls::stream<hls::x_complex<float>, 0>"* noalias nocapture, i64* noalias nocapture align 512) unnamed_addr #5 {
entry:
  %2 = alloca i64
  %3 = alloca %"class.hls::stream<hls::x_complex<float>, 0>"
  br label %empty

empty:                                            ; preds = %push, %entry
  %4 = bitcast i64* %1 to i8*
  %5 = call i1 @fpga_fifo_not_empty_8(i8* %4)
  br i1 %5, label %push, label %ret

push:                                             ; preds = %empty
  %6 = bitcast i64* %2 to i8*
  %7 = bitcast i64* %1 to i8*
  call void @fpga_fifo_pop_8(i8* %6, i8* %7)
  %8 = load volatile i64, i64* %2
  %9 = call { float, float } @"_llvm.fpga.unpack.bits.s_class.hls::stream<hls::x_complex<float>, 0>s.i64"(i64 %8)
  %newret = extractvalue { float, float } %9, 0
  %oldret1 = insertvalue %"class.hls::x_complex<float>" undef, float %newret, 0
  %newret2 = extractvalue { float, float } %9, 1
  %oldret3 = insertvalue %"class.hls::x_complex<float>" %oldret1, float %newret2, 1
  %oldret = insertvalue %"class.hls::stream<hls::x_complex<float>, 0>" undef, %"class.hls::x_complex<float>" %oldret3, 0
  store %"class.hls::stream<hls::x_complex<float>, 0>" %oldret, %"class.hls::stream<hls::x_complex<float>, 0>"* %3
  %10 = bitcast %"class.hls::stream<hls::x_complex<float>, 0>"* %3 to i8*
  %11 = bitcast %"class.hls::stream<hls::x_complex<float>, 0>"* %0 to i8*
  call void @fpga_fifo_push_8(i8* %10, i8* %11)
  br label %empty, !llvm.loop !5

ret:                                              ; preds = %empty
  ret void
}

; Function Attrs: argmemonly noinline willreturn
define internal fastcc void @"onebyonecpy_hls.p0class.hls::stream<float, 0>"(float* noalias nocapture align 512 "unpacked"="0.0" %dst, %"class.hls::stream<float, 0>"* noalias "unpacked"="1" %src) unnamed_addr #4 {
entry:
  %0 = icmp eq %"class.hls::stream<float, 0>"* %src, null
  br i1 %0, label %ret, label %copy

copy:                                             ; preds = %entry
  call fastcc void @"streamcpy_hls.p0class.hls::stream<float, 0>"(float* align 512 %dst, %"class.hls::stream<float, 0>"* nonnull %src)
  br label %ret

ret:                                              ; preds = %copy, %entry
  ret void
}

; Function Attrs: argmemonly noinline willreturn
define internal fastcc void @"streamcpy_hls.p0class.hls::stream<float, 0>"(float* noalias nocapture align 512 "unpacked"="0.0", %"class.hls::stream<float, 0>"* noalias nocapture "unpacked"="1") unnamed_addr #5 {
entry:
  %2 = alloca %"class.hls::stream<float, 0>"
  %3 = alloca float
  br label %empty

empty:                                            ; preds = %push, %entry
  %4 = bitcast %"class.hls::stream<float, 0>"* %1 to i8*
  %5 = call i1 @fpga_fifo_not_empty_4(i8* %4)
  br i1 %5, label %push, label %ret

push:                                             ; preds = %empty
  %6 = bitcast %"class.hls::stream<float, 0>"* %2 to i8*
  %7 = bitcast %"class.hls::stream<float, 0>"* %1 to i8*
  call void @fpga_fifo_pop_4(i8* %6, i8* %7)
  %8 = load volatile %"class.hls::stream<float, 0>", %"class.hls::stream<float, 0>"* %2
  %.evi = extractvalue %"class.hls::stream<float, 0>" %8, 0
  store float %.evi, float* %3
  %9 = bitcast float* %3 to i8*
  %10 = bitcast float* %0 to i8*
  call void @fpga_fifo_push_4(i8* %9, i8* %10)
  br label %empty, !llvm.loop !7

ret:                                              ; preds = %empty
  ret void
}

; Function Attrs: argmemonly noinline willreturn
define internal fastcc void @"onebyonecpy_hls.p0class.hls::stream<int, 0>"(%"class.hls::stream<int, 0>"* noalias "unpacked"="0" %dst, i32* noalias nocapture align 512 "unpacked"="1.0" %src) unnamed_addr #4 {
entry:
  %0 = icmp eq %"class.hls::stream<int, 0>"* %dst, null
  br i1 %0, label %ret, label %copy

copy:                                             ; preds = %entry
  call fastcc void @"streamcpy_hls.p0class.hls::stream<int, 0>"(%"class.hls::stream<int, 0>"* nonnull %dst, i32* align 512 %src)
  br label %ret

ret:                                              ; preds = %copy, %entry
  ret void
}

; Function Attrs: argmemonly noinline willreturn
define internal fastcc void @"streamcpy_hls.p0class.hls::stream<int, 0>"(%"class.hls::stream<int, 0>"* noalias nocapture "unpacked"="0", i32* noalias nocapture align 512 "unpacked"="1.0") unnamed_addr #5 {
entry:
  %2 = alloca i32
  %3 = alloca %"class.hls::stream<int, 0>"
  br label %empty

empty:                                            ; preds = %push, %entry
  %4 = bitcast i32* %1 to i8*
  %5 = call i1 @fpga_fifo_not_empty_4(i8* %4)
  br i1 %5, label %push, label %ret

push:                                             ; preds = %empty
  %6 = bitcast i32* %2 to i8*
  %7 = bitcast i32* %1 to i8*
  call void @fpga_fifo_pop_4(i8* %6, i8* %7)
  %8 = load volatile i32, i32* %2
  %.ivi = insertvalue %"class.hls::stream<int, 0>" undef, i32 %8, 0
  store %"class.hls::stream<int, 0>" %.ivi, %"class.hls::stream<int, 0>"* %3
  %9 = bitcast %"class.hls::stream<int, 0>"* %3 to i8*
  %10 = bitcast %"class.hls::stream<int, 0>"* %0 to i8*
  call void @fpga_fifo_push_4(i8* %9, i8* %10)
  br label %empty, !llvm.loop !8

ret:                                              ; preds = %empty
  ret void
}

; Function Attrs: argmemonly noinline willreturn
define internal fastcc void @copy_out(%struct.top_axil_args* noalias "unpacked"="0", float* noalias nocapture readonly align 512 "unpacked"="1.0" %.0, float* noalias nocapture readonly align 512 "unpacked"="1.1" %.1, float* noalias nocapture readonly align 512 "unpacked"="1.2" %.2, i32* noalias nocapture readonly align 512 "unpacked"="1.3" %.3, i32* noalias nocapture readonly align 512 "unpacked"="1.4" %.4, i32* noalias nocapture readonly align 512 "unpacked"="1.5" %.5, %"class.hls::stream<hls::x_complex<float>, 0>"* noalias "unpacked"="2", i64* noalias align 512 "unpacked"="3", %"class.hls::stream<float, 0>"* noalias "unpacked"="4", float* noalias nocapture align 512 "unpacked"="5.0", %"class.hls::stream<int, 0>"* noalias "unpacked"="6", i32* noalias nocapture align 512 "unpacked"="7.0") unnamed_addr #6 {
entry:
  call fastcc void @onebyonecpy_hls.p0struct.top_axil_args.722(%struct.top_axil_args* %0, float* align 512 %.0, float* align 512 %.1, float* align 512 %.2, i32* align 512 %.3, i32* align 512 %.4, i32* align 512 %.5)
  call fastcc void @"onebyonecpy_hls.p0class.hls::stream<hls::x_complex<float>, 0>"(%"class.hls::stream<hls::x_complex<float>, 0>"* %1, i64* align 512 %2)
  call fastcc void @"onebyonecpy_hls.p0class.hls::stream<float, 0>.740"(%"class.hls::stream<float, 0>"* %3, float* align 512 %4)
  call fastcc void @"onebyonecpy_hls.p0class.hls::stream<int, 0>"(%"class.hls::stream<int, 0>"* %5, i32* align 512 %6)
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define internal fastcc void @onebyonecpy_hls.p0struct.top_axil_args.722(%struct.top_axil_args* noalias "unpacked"="0" %dst, float* noalias nocapture readonly align 512 "unpacked"="1.0" %src.01, float* noalias nocapture readonly align 512 "unpacked"="1.1" %src.12, float* noalias nocapture readonly align 512 "unpacked"="1.2" %src.23, i32* noalias nocapture readonly align 512 "unpacked"="1.3" %src.34, i32* noalias nocapture readonly align 512 "unpacked"="1.4" %src.45, i32* noalias nocapture readonly align 512 "unpacked"="1.5" %src.56) unnamed_addr #3 {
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
  br label %ret

ret:                                              ; preds = %copy, %entry
  ret void
}

; Function Attrs: argmemonly noinline willreturn
define internal fastcc void @"onebyonecpy_hls.p0class.hls::stream<int, 0>.729"(i32* noalias nocapture align 512 "unpacked"="0.0" %dst, %"class.hls::stream<int, 0>"* noalias "unpacked"="1" %src) unnamed_addr #4 {
entry:
  %0 = icmp eq %"class.hls::stream<int, 0>"* %src, null
  br i1 %0, label %ret, label %copy

copy:                                             ; preds = %entry
  call fastcc void @"streamcpy_hls.p0class.hls::stream<int, 0>.732"(i32* align 512 %dst, %"class.hls::stream<int, 0>"* nonnull %src)
  br label %ret

ret:                                              ; preds = %copy, %entry
  ret void
}

; Function Attrs: argmemonly noinline willreturn
define internal fastcc void @"streamcpy_hls.p0class.hls::stream<int, 0>.732"(i32* noalias nocapture align 512 "unpacked"="0.0", %"class.hls::stream<int, 0>"* noalias nocapture "unpacked"="1") unnamed_addr #5 {
entry:
  %2 = alloca %"class.hls::stream<int, 0>"
  %3 = alloca i32
  br label %empty

empty:                                            ; preds = %push, %entry
  %4 = bitcast %"class.hls::stream<int, 0>"* %1 to i8*
  %5 = call i1 @fpga_fifo_not_empty_4(i8* %4)
  br i1 %5, label %push, label %ret

push:                                             ; preds = %empty
  %6 = bitcast %"class.hls::stream<int, 0>"* %2 to i8*
  %7 = bitcast %"class.hls::stream<int, 0>"* %1 to i8*
  call void @fpga_fifo_pop_4(i8* %6, i8* %7)
  %8 = load volatile %"class.hls::stream<int, 0>", %"class.hls::stream<int, 0>"* %2
  %.evi = extractvalue %"class.hls::stream<int, 0>" %8, 0
  store i32 %.evi, i32* %3
  %9 = bitcast i32* %3 to i8*
  %10 = bitcast i32* %0 to i8*
  call void @fpga_fifo_push_4(i8* %9, i8* %10)
  br label %empty, !llvm.loop !9

ret:                                              ; preds = %empty
  ret void
}

; Function Attrs: argmemonly noinline willreturn
define internal fastcc void @"onebyonecpy_hls.p0class.hls::stream<float, 0>.740"(%"class.hls::stream<float, 0>"* noalias "unpacked"="0" %dst, float* noalias nocapture align 512 "unpacked"="1.0" %src) unnamed_addr #4 {
entry:
  %0 = icmp eq %"class.hls::stream<float, 0>"* %dst, null
  br i1 %0, label %ret, label %copy

copy:                                             ; preds = %entry
  call fastcc void @"streamcpy_hls.p0class.hls::stream<float, 0>.743"(%"class.hls::stream<float, 0>"* nonnull %dst, float* align 512 %src)
  br label %ret

ret:                                              ; preds = %copy, %entry
  ret void
}

; Function Attrs: argmemonly noinline willreturn
define internal fastcc void @"streamcpy_hls.p0class.hls::stream<float, 0>.743"(%"class.hls::stream<float, 0>"* noalias nocapture "unpacked"="0", float* noalias nocapture align 512 "unpacked"="1.0") unnamed_addr #5 {
entry:
  %2 = alloca float
  %3 = alloca %"class.hls::stream<float, 0>"
  br label %empty

empty:                                            ; preds = %push, %entry
  %4 = bitcast float* %1 to i8*
  %5 = call i1 @fpga_fifo_not_empty_4(i8* %4)
  br i1 %5, label %push, label %ret

push:                                             ; preds = %empty
  %6 = bitcast float* %2 to i8*
  %7 = bitcast float* %1 to i8*
  call void @fpga_fifo_pop_4(i8* %6, i8* %7)
  %8 = load volatile float, float* %2
  %.ivi = insertvalue %"class.hls::stream<float, 0>" undef, float %8, 0
  store %"class.hls::stream<float, 0>" %.ivi, %"class.hls::stream<float, 0>"* %3
  %9 = bitcast %"class.hls::stream<float, 0>"* %3 to i8*
  %10 = bitcast %"class.hls::stream<float, 0>"* %0 to i8*
  call void @fpga_fifo_push_4(i8* %9, i8* %10)
  br label %empty, !llvm.loop !10

ret:                                              ; preds = %empty
  ret void
}

; Function Attrs: argmemonly noinline willreturn
define internal fastcc void @"onebyonecpy_hls.p0class.hls::stream<hls::x_complex<float>, 0>.841"(i64* noalias align 512 %dst, %"class.hls::stream<hls::x_complex<float>, 0>"* noalias %src) unnamed_addr #4 {
entry:
  %0 = icmp eq i64* %dst, null
  %1 = icmp eq %"class.hls::stream<hls::x_complex<float>, 0>"* %src, null
  %2 = or i1 %0, %1
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  call fastcc void @"streamcpy_hls.p0class.hls::stream<hls::x_complex<float>, 0>.844"(i64* nonnull align 512 %dst, %"class.hls::stream<hls::x_complex<float>, 0>"* nonnull %src)
  br label %ret

ret:                                              ; preds = %copy, %entry
  ret void
}

; Function Attrs: argmemonly noinline willreturn
define internal fastcc void @"streamcpy_hls.p0class.hls::stream<hls::x_complex<float>, 0>.844"(i64* noalias nocapture align 512, %"class.hls::stream<hls::x_complex<float>, 0>"* noalias nocapture) unnamed_addr #5 {
entry:
  %2 = alloca %"class.hls::stream<hls::x_complex<float>, 0>"
  %3 = alloca i64
  br label %empty

empty:                                            ; preds = %push, %entry
  %4 = bitcast %"class.hls::stream<hls::x_complex<float>, 0>"* %1 to i8*
  %5 = call i1 @fpga_fifo_not_empty_8(i8* %4)
  br i1 %5, label %push, label %ret

push:                                             ; preds = %empty
  %6 = bitcast %"class.hls::stream<hls::x_complex<float>, 0>"* %2 to i8*
  %7 = bitcast %"class.hls::stream<hls::x_complex<float>, 0>"* %1 to i8*
  call void @fpga_fifo_pop_8(i8* %6, i8* %7)
  %8 = load volatile %"class.hls::stream<hls::x_complex<float>, 0>", %"class.hls::stream<hls::x_complex<float>, 0>"* %2
  %9 = call i64 @"_llvm.fpga.pack.bits.i64.s_class.hls::stream<hls::x_complex<float>, 0>s"(%"class.hls::stream<hls::x_complex<float>, 0>" %8)
  store i64 %9, i64* %3
  %10 = bitcast i64* %3 to i8*
  %11 = bitcast i64* %0 to i8*
  call void @fpga_fifo_push_8(i8* %10, i8* %11)
  br label %empty, !llvm.loop !5

ret:                                              ; preds = %empty
  ret void
}

; Function Attrs: alwaysinline nounwind readnone willreturn
define internal i64 @"_llvm.fpga.pack.bits.i64.s_class.hls::stream<hls::x_complex<float>, 0>s"(%"class.hls::stream<hls::x_complex<float>, 0>" %A) #7 {
  %A.0 = extractvalue %"class.hls::stream<hls::x_complex<float>, 0>" %A, 0
  %A.0.0 = extractvalue %"class.hls::x_complex<float>" %A.0, 0
  %A.0.0.cast = bitcast float %A.0.0 to i32
  %1 = zext i32 %A.0.0.cast to i64
  %A.0.1 = extractvalue %"class.hls::x_complex<float>" %A.0, 1
  %A.0.1.cast = bitcast float %A.0.1 to i32
  %2 = zext i32 %A.0.1.cast to i64
  %3 = shl nuw i64 %2, 32
  %4 = or i64 %3, %1
  ret i64 %4
}

; Function Attrs: alwaysinline nounwind readnone willreturn
define internal { float, float } @"_llvm.fpga.unpack.bits.s_class.hls::stream<hls::x_complex<float>, 0>s.i64"(i64 %A) #7 {
  %1 = trunc i64 %A to i32
  %.0.cast = bitcast i32 %1 to float
  %2 = lshr i64 %A, 32
  %3 = trunc i64 %2 to i32
  %.1.cast = bitcast i32 %3 to float
  %newret = insertvalue { float, float } undef, float %.0.cast, 0
  %newret2 = insertvalue { float, float } %newret, float %.1.cast, 1
  ret { float, float } %newret2
}

declare void @apatb_top_hw(float*, float*, float*, i32*, i32*, i32*, i64*, float*, i32*)

; Function Attrs: argmemonly noinline willreturn
define internal fastcc void @copy_back(%struct.top_axil_args* noalias "unpacked"="0", float* noalias nocapture readonly align 512 "unpacked"="1.0" %.0, float* noalias nocapture readonly align 512 "unpacked"="1.1" %.1, float* noalias nocapture readonly align 512 "unpacked"="1.2" %.2, i32* noalias nocapture readonly align 512 "unpacked"="1.3" %.3, i32* noalias nocapture readonly align 512 "unpacked"="1.4" %.4, i32* noalias nocapture readonly align 512 "unpacked"="1.5" %.5, %"class.hls::stream<hls::x_complex<float>, 0>"* noalias "unpacked"="2", i64* noalias align 512 "unpacked"="3", %"class.hls::stream<float, 0>"* noalias "unpacked"="4", float* noalias nocapture align 512 "unpacked"="5.0", %"class.hls::stream<int, 0>"* noalias "unpacked"="6", i32* noalias nocapture align 512 "unpacked"="7.0") unnamed_addr #6 {
entry:
  call fastcc void @"onebyonecpy_hls.p0class.hls::stream<hls::x_complex<float>, 0>"(%"class.hls::stream<hls::x_complex<float>, 0>"* %1, i64* align 512 %2)
  call fastcc void @"onebyonecpy_hls.p0class.hls::stream<float, 0>.740"(%"class.hls::stream<float, 0>"* %3, float* align 512 %4)
  call fastcc void @"onebyonecpy_hls.p0class.hls::stream<int, 0>"(%"class.hls::stream<int, 0>"* %5, i32* align 512 %6)
  ret void
}

define void @top_hw_stub_wrapper(float*, float*, float*, i32*, i32*, i32*, i64*, float*, i32*) #8 {
entry:
  %9 = alloca %struct.top_axil_args
  %10 = alloca %"class.hls::stream<hls::x_complex<float>, 0>"
  %11 = alloca %"class.hls::stream<float, 0>"
  %12 = alloca %"class.hls::stream<int, 0>"
  call void @copy_out(%struct.top_axil_args* %9, float* %0, float* %1, float* %2, i32* %3, i32* %4, i32* %5, %"class.hls::stream<hls::x_complex<float>, 0>"* %10, i64* %6, %"class.hls::stream<float, 0>"* %11, float* %7, %"class.hls::stream<int, 0>"* %12, i32* %8)
  call void @top_hw_stub(%struct.top_axil_args* %9, %"class.hls::stream<hls::x_complex<float>, 0>"* %10, %"class.hls::stream<float, 0>"* %11, %"class.hls::stream<int, 0>"* %12)
  call void @copy_in(%struct.top_axil_args* %9, float* %0, float* %1, float* %2, i32* %3, i32* %4, i32* %5, %"class.hls::stream<hls::x_complex<float>, 0>"* %10, i64* %6, %"class.hls::stream<float, 0>"* %11, float* %7, %"class.hls::stream<int, 0>"* %12, i32* %8)
  ret void
}

declare void @top_hw_stub(%struct.top_axil_args* noalias nocapture nonnull readonly, %"class.hls::stream<hls::x_complex<float>, 0>"* noalias nocapture nonnull, %"class.hls::stream<float, 0>"* noalias nocapture nonnull, %"class.hls::stream<int, 0>"* noalias nocapture nonnull)

declare i1 @fpga_fifo_not_empty_8(i8*)

declare i1 @fpga_fifo_not_empty_4(i8*)

declare void @fpga_fifo_pop_4(i8*, i8*)

declare void @fpga_fifo_pop_8(i8*, i8*)

declare void @fpga_fifo_push_4(i8*, i8*)

declare void @fpga_fifo_push_8(i8*, i8*)

attributes #0 = { inaccessiblememonly nounwind willreturn }
attributes #1 = { noinline "fpga.wrapper.func"="wrapper" }
attributes #2 = { argmemonly noinline willreturn "fpga.wrapper.func"="copyin" }
attributes #3 = { argmemonly noinline norecurse willreturn "fpga.wrapper.func"="onebyonecpy_hls" }
attributes #4 = { argmemonly noinline willreturn "fpga.wrapper.func"="onebyonecpy_hls" }
attributes #5 = { argmemonly noinline willreturn "fpga.wrapper.func"="streamcpy_hls" }
attributes #6 = { argmemonly noinline willreturn "fpga.wrapper.func"="copyout" }
attributes #7 = { alwaysinline nounwind readnone willreturn }
attributes #8 = { "fpga.wrapper.func"="stub" }
attributes #9 = { inaccessiblememonly nounwind willreturn "xlx.port.bitwidth"="64" "xlx.source"="user" }
attributes #10 = { inaccessiblememonly nounwind willreturn "xlx.port.bitwidth"="32" "xlx.source"="user" }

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
!9 = distinct !{!9, !6}
!10 = distinct !{!10, !6}
