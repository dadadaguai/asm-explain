; ModuleID = 'k_loop.cpp'
source_filename = "k_loop.cpp"
target datalayout = "e-p:64:64-p1:64:64-p2:32:32-p3:32:32-p4:64:64-p5:32:32-p6:32:32-p7:160:256:256:32-p8:128:128:128:48-p9:192:256:256:32-i64:64-v16:16-v24:32-v32:32-v48:64-v96:128-v192:256-v256:256-v512:512-v1024:1024-v2048:2048-n32:64-S32-A5-G1-ni:7:8:9"
target triple = "amdgcn-amd-amdhsa"

@__hip_cuid_2253a4cdef93c625 = addrspace(1) global i8 0
@llvm.compiler.used = appending addrspace(1) global [1 x ptr] [ptr addrspacecast (ptr addrspace(1) @__hip_cuid_2253a4cdef93c625 to ptr)], section "llvm.metadata"

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: write)
define protected amdgpu_kernel void @_Z6k_loopPii(ptr addrspace(1) nocapture writeonly %0, i32 %1) local_unnamed_addr #0 {
  %3 = tail call i32 @llvm.amdgcn.workgroup.id.x()
  %4 = tail call ptr addrspace(4) @llvm.amdgcn.implicitarg.ptr()
  %5 = getelementptr inbounds i16, ptr addrspace(4) %4, i64 6
  %6 = load i16, ptr addrspace(4) %5, align 4, !tbaa !6
  %7 = zext i16 %6 to i32
  %8 = mul i32 %3, %7
  %9 = tail call i32 @llvm.amdgcn.workitem.id.x()
  %10 = add i32 %8, %9
  %11 = icmp sgt i32 %1, 0
  br i1 %11, label %.lr.ph.preheader, label %._crit_edge

.lr.ph.preheader:                                 ; preds = %2
  %min.iters.check = icmp eq i32 %1, 1
  br i1 %min.iters.check, label %.lr.ph.preheader18, label %vector.ph

vector.ph:                                        ; preds = %.lr.ph.preheader
  %n.vec = and i32 %1, -2
  %12 = add i32 %1, -2
  %13 = lshr i32 %12, 1
  %14 = add nuw i32 %13, 1
  %xtraiter = and i32 %14, 7
  %15 = icmp ult i32 %12, 14
  br i1 %15, label %middle.block.unr-lcssa, label %vector.ph.new

vector.ph.new:                                    ; preds = %vector.ph
  %unroll_iter = and i32 %14, -8
  br label %vector.body

vector.body:                                      ; preds = %vector.body, %vector.ph.new
  %vec.ind = phi <2 x i32> [ <i32 0, i32 1>, %vector.ph.new ], [ %vec.ind.next.7, %vector.body ]
  %vec.phi = phi <2 x i32> [ zeroinitializer, %vector.ph.new ], [ %55, %vector.body ]
  %niter = phi i32 [ 0, %vector.ph.new ], [ %niter.next.7, %vector.body ]
  %16 = and <2 x i32> %vec.ind, <i32 1, i32 1>
  %17 = icmp eq <2 x i32> %16, zeroinitializer
  %18 = sub nsw <2 x i32> zeroinitializer, %vec.ind
  %19 = select <2 x i1> %17, <2 x i32> %vec.ind, <2 x i32> %18
  %20 = add <2 x i32> %19, %vec.phi
  %vec.ind.next = add <2 x i32> %vec.ind, <i32 2, i32 2>
  %21 = and <2 x i32> %vec.ind, <i32 1, i32 1>
  %22 = icmp eq <2 x i32> %21, zeroinitializer
  %23 = sub <2 x i32> <i32 -2, i32 -2>, %vec.ind
  %24 = select <2 x i1> %22, <2 x i32> %vec.ind.next, <2 x i32> %23
  %25 = add <2 x i32> %24, %20
  %vec.ind.next.1 = add <2 x i32> %vec.ind, <i32 4, i32 4>
  %26 = and <2 x i32> %vec.ind, <i32 1, i32 1>
  %27 = icmp eq <2 x i32> %26, zeroinitializer
  %28 = sub <2 x i32> <i32 -4, i32 -4>, %vec.ind
  %29 = select <2 x i1> %27, <2 x i32> %vec.ind.next.1, <2 x i32> %28
  %30 = add <2 x i32> %29, %25
  %vec.ind.next.2 = add <2 x i32> %vec.ind, <i32 6, i32 6>
  %31 = and <2 x i32> %vec.ind, <i32 1, i32 1>
  %32 = icmp eq <2 x i32> %31, zeroinitializer
  %33 = sub <2 x i32> <i32 -6, i32 -6>, %vec.ind
  %34 = select <2 x i1> %32, <2 x i32> %vec.ind.next.2, <2 x i32> %33
  %35 = add <2 x i32> %34, %30
  %vec.ind.next.3 = add <2 x i32> %vec.ind, <i32 8, i32 8>
  %36 = and <2 x i32> %vec.ind, <i32 1, i32 1>
  %37 = icmp eq <2 x i32> %36, zeroinitializer
  %38 = sub <2 x i32> <i32 -8, i32 -8>, %vec.ind
  %39 = select <2 x i1> %37, <2 x i32> %vec.ind.next.3, <2 x i32> %38
  %40 = add <2 x i32> %39, %35
  %vec.ind.next.4 = add <2 x i32> %vec.ind, <i32 10, i32 10>
  %41 = and <2 x i32> %vec.ind, <i32 1, i32 1>
  %42 = icmp eq <2 x i32> %41, zeroinitializer
  %43 = sub <2 x i32> <i32 -10, i32 -10>, %vec.ind
  %44 = select <2 x i1> %42, <2 x i32> %vec.ind.next.4, <2 x i32> %43
  %45 = add <2 x i32> %44, %40
  %vec.ind.next.5 = add <2 x i32> %vec.ind, <i32 12, i32 12>
  %46 = and <2 x i32> %vec.ind, <i32 1, i32 1>
  %47 = icmp eq <2 x i32> %46, zeroinitializer
  %48 = sub <2 x i32> <i32 -12, i32 -12>, %vec.ind
  %49 = select <2 x i1> %47, <2 x i32> %vec.ind.next.5, <2 x i32> %48
  %50 = add <2 x i32> %49, %45
  %vec.ind.next.6 = add <2 x i32> %vec.ind, <i32 14, i32 14>
  %51 = and <2 x i32> %vec.ind, <i32 1, i32 1>
  %52 = icmp eq <2 x i32> %51, zeroinitializer
  %53 = sub <2 x i32> <i32 -14, i32 -14>, %vec.ind
  %54 = select <2 x i1> %52, <2 x i32> %vec.ind.next.6, <2 x i32> %53
  %55 = add <2 x i32> %54, %50
  %vec.ind.next.7 = add <2 x i32> %vec.ind, <i32 16, i32 16>
  %niter.next.7 = add i32 %niter, 8
  %niter.ncmp.7 = icmp eq i32 %niter.next.7, %unroll_iter
  br i1 %niter.ncmp.7, label %middle.block.unr-lcssa, label %vector.body, !llvm.loop !10

middle.block.unr-lcssa:                           ; preds = %vector.body, %vector.ph
  %.lcssa.ph = phi <2 x i32> [ undef, %vector.ph ], [ %55, %vector.body ]
  %vec.ind.unr = phi <2 x i32> [ <i32 0, i32 1>, %vector.ph ], [ %vec.ind.next.7, %vector.body ]
  %vec.phi.unr = phi <2 x i32> [ zeroinitializer, %vector.ph ], [ %55, %vector.body ]
  %lcmp.mod.not = icmp eq i32 %xtraiter, 0
  br i1 %lcmp.mod.not, label %middle.block, label %vector.body.epil

vector.body.epil:                                 ; preds = %middle.block.unr-lcssa, %vector.body.epil
  %vec.ind.epil = phi <2 x i32> [ %vec.ind.next.epil, %vector.body.epil ], [ %vec.ind.unr, %middle.block.unr-lcssa ]
  %vec.phi.epil = phi <2 x i32> [ %60, %vector.body.epil ], [ %vec.phi.unr, %middle.block.unr-lcssa ]
  %epil.iter = phi i32 [ %epil.iter.next, %vector.body.epil ], [ 0, %middle.block.unr-lcssa ]
  %56 = and <2 x i32> %vec.ind.epil, <i32 1, i32 1>
  %57 = icmp eq <2 x i32> %56, zeroinitializer
  %58 = sub nsw <2 x i32> zeroinitializer, %vec.ind.epil
  %59 = select <2 x i1> %57, <2 x i32> %vec.ind.epil, <2 x i32> %58
  %60 = add <2 x i32> %59, %vec.phi.epil
  %vec.ind.next.epil = add <2 x i32> %vec.ind.epil, <i32 2, i32 2>
  %epil.iter.next = add i32 %epil.iter, 1
  %epil.iter.cmp.not = icmp eq i32 %epil.iter.next, %xtraiter
  br i1 %epil.iter.cmp.not, label %middle.block, label %vector.body.epil, !llvm.loop !13

middle.block:                                     ; preds = %vector.body.epil, %middle.block.unr-lcssa
  %.lcssa = phi <2 x i32> [ %.lcssa.ph, %middle.block.unr-lcssa ], [ %60, %vector.body.epil ]
  %61 = tail call i32 @llvm.vector.reduce.add.v2i32(<2 x i32> %.lcssa)
  %cmp.n = icmp eq i32 %n.vec, %1
  br i1 %cmp.n, label %._crit_edge, label %.lr.ph.preheader18

.lr.ph.preheader18:                               ; preds = %.lr.ph.preheader, %middle.block
  %.017.ph = phi i32 [ 0, %.lr.ph.preheader ], [ %n.vec, %middle.block ]
  %.01316.ph = phi i32 [ 0, %.lr.ph.preheader ], [ %61, %middle.block ]
  br label %.lr.ph

._crit_edge:                                      ; preds = %.lr.ph, %middle.block, %2
  %.013.lcssa = phi i32 [ 0, %2 ], [ %61, %middle.block ], [ %.1, %.lr.ph ]
  %62 = icmp slt i32 %10, %1
  br i1 %62, label %67, label %70

.lr.ph:                                           ; preds = %.lr.ph.preheader18, %.lr.ph
  %.017 = phi i32 [ %66, %.lr.ph ], [ %.017.ph, %.lr.ph.preheader18 ]
  %.01316 = phi i32 [ %.1, %.lr.ph ], [ %.01316.ph, %.lr.ph.preheader18 ]
  %63 = and i32 %.017, 1
  %64 = icmp eq i32 %63, 0
  %65 = sub nsw i32 0, %.017
  %.1.p = select i1 %64, i32 %.017, i32 %65
  %.1 = add i32 %.1.p, %.01316
  %66 = add nuw nsw i32 %.017, 1
  %exitcond.not = icmp eq i32 %66, %1
  br i1 %exitcond.not, label %._crit_edge, label %.lr.ph, !llvm.loop !15

67:                                               ; preds = %._crit_edge
  %68 = sext i32 %10 to i64
  %69 = getelementptr inbounds i32, ptr addrspace(1) %0, i64 %68
  store i32 %.013.lcssa, ptr addrspace(1) %69, align 4, !tbaa !17
  br label %70

70:                                               ; preds = %67, %._crit_edge
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.amdgcn.workitem.id.x() #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef align 4 ptr addrspace(4) @llvm.amdgcn.implicitarg.ptr() #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef i32 @llvm.amdgcn.workgroup.id.x() #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.vector.reduce.add.v2i32(<2 x i32>) #2

attributes #0 = { mustprogress nofree norecurse nosync nounwind memory(argmem: write) "amdgpu-flat-work-group-size"="1,256" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="gfx936" "target-features"="+16-bit-insts,+atomic-fadd-rtn-insts,+atomic-fadd64-rtn-insts,+bowen-buffer-atomic-insts,+bowen-global-atomic-insts,+bowen-mls-insts,+ci-insts,+dl-insts,+dot1-insts,+dot10-insts,+dot2-insts,+dot7-insts,+dpp,+flat-address-space,+gfx8-insts,+gfx9-insts,+gfx936-insts,+hcu-ds-matrix-v1-insts,+hcu-packed-fp32-ops,+hcu-v-mov-b64-inst,+image-insts-soft,+kongming-ds-add-f64-insts,+mmop-16X16X8f32-insts,+mmop-insts,+mmop2-insts,+mmop3-insts,+mmop64-insts,+s-memrealtime,+s-memtime-inst,+sramecc,+wavefrontsize64" "uniform-work-group-size"="true" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }

!llvm.module.flags = !{!0, !1, !2, !3}
!llvm.ident = !{!4}
!opencl.ocl.version = !{!5}

!0 = !{i32 1, !"amdhsa_code_object_version", i32 500}
!1 = !{i32 1, !"amdgpu_printf_kind", !"hostcall"}
!2 = !{i32 1, !"wchar_size", i32 4}
!3 = !{i32 8, !"PIC Level", i32 2}
!4 = !{!"clang version 22.0.0git (http://10.16.1.181/dcutoolkit/driverruntime/llvm-project.git e27c9e8a4a4fb18afc9739a409c9dae4cc386cf4)"}
!5 = !{i32 2, i32 0}
!6 = !{!7, !7, i64 0}
!7 = !{!"short", !8, i64 0}
!8 = !{!"omnipotent char", !9, i64 0}
!9 = !{!"Simple C/C++ TBAA"}
!10 = distinct !{!10, !11, !12}
!11 = !{!"llvm.loop.mustprogress"}
!12 = !{!"llvm.loop.isvectorized", i32 1}
!13 = distinct !{!13, !14}
!14 = !{!"llvm.loop.unroll.disable"}
!15 = distinct !{!15, !11, !16, !12}
!16 = !{!"llvm.loop.unroll.runtime.disable"}
!17 = !{!18, !18, i64 0}
!18 = !{!"int", !19, i64 0}
!19 = !{!"omnipotent char", !20, i64 0}
!20 = !{!"Simple C++ TBAA"}
