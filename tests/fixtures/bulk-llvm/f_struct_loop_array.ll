; ModuleID = '/mnt/d/ljd/vibe coding/asm-explain/tests/fixtures/bulk/src/f_struct_loop_array.cpp'
source_filename = "/mnt/d/ljd/vibe coding/asm-explain/tests/fixtures/bulk/src/f_struct_loop_array.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

%struct.Item = type { i32, double }

@__const.main.items = private unnamed_addr constant [4 x %struct.Item] [%struct.Item { i32 1, double 2.000000e-01 }, %struct.Item { i32 2, double 9.000000e-01 }, %struct.Item { i32 3, double 0x3FE6666666666666 }, %struct.Item { i32 4, double 1.000000e-01 }], align 16

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define dso_local noundef double @_Z1fP4Itemi(%struct.Item* noundef %0, i32 noundef %1) #0 {
  %3 = alloca %struct.Item*, align 8
  %4 = alloca i32, align 4
  %5 = alloca double, align 8
  %6 = alloca i32, align 4
  store %struct.Item* %0, %struct.Item** %3, align 8
  store i32 %1, i32* %4, align 4
  store double 0.000000e+00, double* %5, align 8
  store i32 0, i32* %6, align 4
  br label %7

7:                                                ; preds = %29, %2
  %8 = load i32, i32* %6, align 4
  %9 = load i32, i32* %4, align 4
  %10 = icmp slt i32 %8, %9
  br i1 %10, label %11, label %32

11:                                               ; preds = %7
  %12 = load %struct.Item*, %struct.Item** %3, align 8
  %13 = load i32, i32* %6, align 4
  %14 = sext i32 %13 to i64
  %15 = getelementptr inbounds %struct.Item, %struct.Item* %12, i64 %14
  %16 = getelementptr inbounds %struct.Item, %struct.Item* %15, i32 0, i32 1
  %17 = load double, double* %16, align 8
  %18 = fcmp ogt double %17, 5.000000e-01
  br i1 %18, label %19, label %28

19:                                               ; preds = %11
  %20 = load %struct.Item*, %struct.Item** %3, align 8
  %21 = load i32, i32* %6, align 4
  %22 = sext i32 %21 to i64
  %23 = getelementptr inbounds %struct.Item, %struct.Item* %20, i64 %22
  %24 = getelementptr inbounds %struct.Item, %struct.Item* %23, i32 0, i32 1
  %25 = load double, double* %24, align 8
  %26 = load double, double* %5, align 8
  %27 = fadd double %26, %25
  store double %27, double* %5, align 8
  br label %28

28:                                               ; preds = %19, %11
  br label %29

29:                                               ; preds = %28
  %30 = load i32, i32* %6, align 4
  %31 = add nsw i32 %30, 1
  store i32 %31, i32* %6, align 4
  br label %7, !llvm.loop !6

32:                                               ; preds = %7
  %33 = load double, double* %5, align 8
  ret double %33
}

; Function Attrs: mustprogress noinline norecurse nounwind optnone uwtable
define dso_local noundef i32 @main() #1 {
  %1 = alloca i32, align 4
  %2 = alloca [4 x %struct.Item], align 16
  store i32 0, i32* %1, align 4
  %3 = bitcast [4 x %struct.Item]* %2 to i8*
  call void @llvm.memcpy.p0i8.p0i8.i64(i8* align 16 %3, i8* align 16 bitcast ([4 x %struct.Item]* @__const.main.items to i8*), i64 64, i1 false)
  %4 = getelementptr inbounds [4 x %struct.Item], [4 x %struct.Item]* %2, i64 0, i64 0
  %5 = call noundef double @_Z1fP4Itemi(%struct.Item* noundef %4, i32 noundef 4)
  %6 = fmul double %5, 1.000000e+01
  %7 = fptosi double %6 to i32
  ret i32 %7
}

; Function Attrs: argmemonly nofree nounwind willreturn
declare void @llvm.memcpy.p0i8.p0i8.i64(i8* noalias nocapture writeonly, i8* noalias nocapture readonly, i64, i1 immarg) #2

attributes #0 = { mustprogress noinline nounwind optnone uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { mustprogress noinline norecurse nounwind optnone uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #2 = { argmemonly nofree nounwind willreturn }

!llvm.module.flags = !{!0, !1, !2, !3, !4}
!llvm.ident = !{!5}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 7, !"PIC Level", i32 2}
!2 = !{i32 7, !"PIE Level", i32 2}
!3 = !{i32 7, !"uwtable", i32 1}
!4 = !{i32 7, !"frame-pointer", i32 2}
!5 = !{!"Ubuntu clang version 14.0.0-1ubuntu1.1"}
!6 = distinct !{!6, !7}
!7 = !{!"llvm.loop.mustprogress"}
