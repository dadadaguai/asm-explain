; ModuleID = 'k_reduce.cpp'
source_filename = "k_reduce.cpp"
target datalayout = "e-p:64:64-p1:64:64-p2:32:32-p3:32:32-p4:64:64-p5:32:32-p6:32:32-p7:160:256:256:32-p8:128:128:128:48-p9:192:256:256:32-i64:64-v16:16-v24:32-v32:32-v48:64-v96:128-v192:256-v256:256-v512:512-v1024:1024-v2048:2048-n32:64-S32-A5-G1-ni:7:8:9"
target triple = "amdgcn-amd-amdhsa"

@_ZZ8k_reducePKfPfiE4smem = internal addrspace(3) global [256 x float] undef, align 16
@__hip_cuid_2601b8be9a75396d = addrspace(1) global i8 0
@llvm.used = appending addrspace(1) global [1 x ptr] [ptr addrspacecast (ptr addrspace(3) @_ZZ8k_reducePKfPfiE4smem to ptr)], section "llvm.metadata"
@llvm.compiler.used = appending addrspace(1) global [1 x ptr] [ptr addrspacecast (ptr addrspace(1) @__hip_cuid_2601b8be9a75396d to ptr)], section "llvm.metadata"

; Function Attrs: convergent mustprogress nofree norecurse nounwind willreturn
define protected amdgpu_kernel void @_Z8k_reducePKfPfi(ptr addrspace(1) nocapture readonly %0, ptr addrspace(1) nocapture writeonly %1, i32 %2) local_unnamed_addr #0 {
  %4 = tail call i32 @llvm.amdgcn.workgroup.id.x()
  %5 = tail call ptr addrspace(4) @llvm.amdgcn.implicitarg.ptr()
  %6 = getelementptr inbounds i16, ptr addrspace(4) %5, i64 6
  %7 = load i16, ptr addrspace(4) %6, align 4, !tbaa !6
  %8 = zext i16 %7 to i32
  %9 = mul i32 %4, %8
  %10 = tail call i32 @llvm.amdgcn.workitem.id.x()
  %11 = add i32 %9, %10
  %12 = icmp slt i32 %11, %2
  br i1 %12, label %13, label %17

13:                                               ; preds = %3
  %14 = sext i32 %11 to i64
  %15 = getelementptr inbounds float, ptr addrspace(1) %0, i64 %14
  %16 = load float, ptr addrspace(1) %15, align 4, !tbaa !10
  br label %17

17:                                               ; preds = %3, %13
  %18 = phi contract float [ %16, %13 ], [ 0.000000e+00, %3 ]
  %19 = getelementptr inbounds [256 x float], ptr addrspace(3) @_ZZ8k_reducePKfPfiE4smem, i32 0, i32 %10
  store float %18, ptr addrspace(3) %19, align 4, !tbaa !10
  fence syncscope("workgroup") release
  tail call void @llvm.amdgcn.s.barrier()
  fence syncscope("workgroup") acquire
  %20 = icmp ult i32 %10, 128
  br i1 %20, label %21, label %27

21:                                               ; preds = %17
  %22 = add nuw nsw i32 %10, 128
  %23 = getelementptr inbounds [256 x float], ptr addrspace(3) @_ZZ8k_reducePKfPfiE4smem, i32 0, i32 %22
  %24 = load float, ptr addrspace(3) %23, align 4, !tbaa !10
  %25 = load float, ptr addrspace(3) %19, align 4, !tbaa !10
  %26 = fadd contract float %24, %25
  store float %26, ptr addrspace(3) %19, align 4, !tbaa !10
  br label %27

27:                                               ; preds = %21, %17
  fence syncscope("workgroup") release
  tail call void @llvm.amdgcn.s.barrier()
  fence syncscope("workgroup") acquire
  %28 = icmp ult i32 %10, 64
  br i1 %28, label %29, label %35

29:                                               ; preds = %27
  %30 = add nuw nsw i32 %10, 64
  %31 = getelementptr inbounds [256 x float], ptr addrspace(3) @_ZZ8k_reducePKfPfiE4smem, i32 0, i32 %30
  %32 = load float, ptr addrspace(3) %31, align 4, !tbaa !10
  %33 = load float, ptr addrspace(3) %19, align 4, !tbaa !10
  %34 = fadd contract float %32, %33
  store float %34, ptr addrspace(3) %19, align 4, !tbaa !10
  br label %35

35:                                               ; preds = %29, %27
  fence syncscope("workgroup") release
  tail call void @llvm.amdgcn.s.barrier()
  fence syncscope("workgroup") acquire
  %36 = icmp ult i32 %10, 32
  br i1 %36, label %37, label %43

37:                                               ; preds = %35
  %38 = add nuw nsw i32 %10, 32
  %39 = getelementptr inbounds [256 x float], ptr addrspace(3) @_ZZ8k_reducePKfPfiE4smem, i32 0, i32 %38
  %40 = load float, ptr addrspace(3) %39, align 4, !tbaa !10
  %41 = load float, ptr addrspace(3) %19, align 4, !tbaa !10
  %42 = fadd contract float %40, %41
  store float %42, ptr addrspace(3) %19, align 4, !tbaa !10
  br label %43

43:                                               ; preds = %37, %35
  fence syncscope("workgroup") release
  tail call void @llvm.amdgcn.s.barrier()
  fence syncscope("workgroup") acquire
  %44 = icmp ult i32 %10, 16
  br i1 %44, label %45, label %51

45:                                               ; preds = %43
  %46 = add nuw nsw i32 %10, 16
  %47 = getelementptr inbounds [256 x float], ptr addrspace(3) @_ZZ8k_reducePKfPfiE4smem, i32 0, i32 %46
  %48 = load float, ptr addrspace(3) %47, align 4, !tbaa !10
  %49 = load float, ptr addrspace(3) %19, align 4, !tbaa !10
  %50 = fadd contract float %48, %49
  store float %50, ptr addrspace(3) %19, align 4, !tbaa !10
  br label %51

51:                                               ; preds = %45, %43
  fence syncscope("workgroup") release
  tail call void @llvm.amdgcn.s.barrier()
  fence syncscope("workgroup") acquire
  %52 = icmp ult i32 %10, 8
  br i1 %52, label %53, label %59

53:                                               ; preds = %51
  %54 = add nuw nsw i32 %10, 8
  %55 = getelementptr inbounds [256 x float], ptr addrspace(3) @_ZZ8k_reducePKfPfiE4smem, i32 0, i32 %54
  %56 = load float, ptr addrspace(3) %55, align 4, !tbaa !10
  %57 = load float, ptr addrspace(3) %19, align 4, !tbaa !10
  %58 = fadd contract float %56, %57
  store float %58, ptr addrspace(3) %19, align 4, !tbaa !10
  br label %59

59:                                               ; preds = %53, %51
  fence syncscope("workgroup") release
  tail call void @llvm.amdgcn.s.barrier()
  fence syncscope("workgroup") acquire
  %60 = icmp ult i32 %10, 4
  br i1 %60, label %61, label %67

61:                                               ; preds = %59
  %62 = add nuw nsw i32 %10, 4
  %63 = getelementptr inbounds [256 x float], ptr addrspace(3) @_ZZ8k_reducePKfPfiE4smem, i32 0, i32 %62
  %64 = load float, ptr addrspace(3) %63, align 4, !tbaa !10
  %65 = load float, ptr addrspace(3) %19, align 4, !tbaa !10
  %66 = fadd contract float %64, %65
  store float %66, ptr addrspace(3) %19, align 4, !tbaa !10
  br label %67

67:                                               ; preds = %61, %59
  fence syncscope("workgroup") release
  tail call void @llvm.amdgcn.s.barrier()
  fence syncscope("workgroup") acquire
  %68 = icmp ult i32 %10, 2
  br i1 %68, label %69, label %75

69:                                               ; preds = %67
  %70 = add nuw nsw i32 %10, 2
  %71 = getelementptr inbounds [256 x float], ptr addrspace(3) @_ZZ8k_reducePKfPfiE4smem, i32 0, i32 %70
  %72 = load float, ptr addrspace(3) %71, align 4, !tbaa !10
  %73 = load float, ptr addrspace(3) %19, align 4, !tbaa !10
  %74 = fadd contract float %72, %73
  store float %74, ptr addrspace(3) %19, align 4, !tbaa !10
  br label %75

75:                                               ; preds = %69, %67
  fence syncscope("workgroup") release
  tail call void @llvm.amdgcn.s.barrier()
  fence syncscope("workgroup") acquire
  %76 = icmp eq i32 %10, 0
  br i1 %76, label %77, label %81

77:                                               ; preds = %75
  %78 = load <2 x float>, ptr addrspace(3) %19, align 4, !tbaa !10
  %shift = shufflevector <2 x float> %78, <2 x float> poison, <2 x i32> <i32 1, i32 undef>
  %79 = fadd contract <2 x float> %shift, %78
  %80 = extractelement <2 x float> %79, i64 0
  store float %80, ptr addrspace(3) %19, align 4, !tbaa !10
  br label %81

81:                                               ; preds = %77, %75
  fence syncscope("workgroup") release
  tail call void @llvm.amdgcn.s.barrier()
  fence syncscope("workgroup") acquire
  %82 = icmp eq i32 %10, 0
  br i1 %82, label %83, label %87

83:                                               ; preds = %81
  %84 = load float, ptr addrspace(3) @_ZZ8k_reducePKfPfiE4smem, align 16, !tbaa !10
  %85 = zext i32 %4 to i64, !hcu.uniform !14
  %86 = getelementptr inbounds float, ptr addrspace(1) %1, i64 %85, !hcu.uniform !14
  store float %84, ptr addrspace(1) %86, align 4, !tbaa !10
  br label %87

87:                                               ; preds = %83, %81
  ret void
}

; Function Attrs: convergent mustprogress nocallback nofree nounwind willreturn
declare void @llvm.amdgcn.s.barrier() #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.amdgcn.workitem.id.x() #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef align 4 ptr addrspace(4) @llvm.amdgcn.implicitarg.ptr() #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef i32 @llvm.amdgcn.workgroup.id.x() #2

attributes #0 = { convergent mustprogress nofree norecurse nounwind willreturn "amdgpu-flat-work-group-size"="1,256" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="gfx936" "target-features"="+16-bit-insts,+atomic-fadd-rtn-insts,+atomic-fadd64-rtn-insts,+bowen-buffer-atomic-insts,+bowen-global-atomic-insts,+bowen-mls-insts,+ci-insts,+dl-insts,+dot1-insts,+dot10-insts,+dot2-insts,+dot7-insts,+dpp,+flat-address-space,+gfx8-insts,+gfx9-insts,+gfx936-insts,+hcu-ds-matrix-v1-insts,+hcu-packed-fp32-ops,+hcu-v-mov-b64-inst,+image-insts-soft,+kongming-ds-add-f64-insts,+mmop-16X16X8f32-insts,+mmop-insts,+mmop2-insts,+mmop3-insts,+mmop64-insts,+s-memrealtime,+s-memtime-inst,+sramecc,+wavefrontsize64" "uniform-work-group-size"="true" }
attributes #1 = { convergent mustprogress nocallback nofree nounwind willreturn }
attributes #2 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }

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
!10 = !{!11, !11, i64 0}
!11 = !{!"float", !12, i64 0}
!12 = !{!"omnipotent char", !13, i64 0}
!13 = !{!"Simple C++ TBAA"}
!14 = !{}
