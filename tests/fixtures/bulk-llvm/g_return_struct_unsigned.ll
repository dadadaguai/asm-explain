; ModuleID = '/mnt/d/ljd/vibe coding/asm-explain/tests/fixtures/bulk/src/g_return_struct_unsigned.cpp'
source_filename = "/mnt/d/ljd/vibe coding/asm-explain/tests/fixtures/bulk/src/g_return_struct_unsigned.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

%struct.Pair = type { i32, i32 }

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define dso_local i64 @_Z1fjj(i32 noundef %0, i32 noundef %1) #0 {
  %3 = alloca %struct.Pair, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store i32 %0, i32* %4, align 4
  store i32 %1, i32* %5, align 4
  %6 = load i32, i32* %4, align 4
  %7 = load i32, i32* %5, align 4
  %8 = icmp ult i32 %6, %7
  br i1 %8, label %9, label %14

9:                                                ; preds = %2
  %10 = getelementptr inbounds %struct.Pair, %struct.Pair* %3, i32 0, i32 0
  %11 = load i32, i32* %4, align 4
  store i32 %11, i32* %10, align 4
  %12 = getelementptr inbounds %struct.Pair, %struct.Pair* %3, i32 0, i32 1
  %13 = load i32, i32* %5, align 4
  store i32 %13, i32* %12, align 4
  br label %19

14:                                               ; preds = %2
  %15 = getelementptr inbounds %struct.Pair, %struct.Pair* %3, i32 0, i32 0
  %16 = load i32, i32* %5, align 4
  store i32 %16, i32* %15, align 4
  %17 = getelementptr inbounds %struct.Pair, %struct.Pair* %3, i32 0, i32 1
  %18 = load i32, i32* %4, align 4
  store i32 %18, i32* %17, align 4
  br label %19

19:                                               ; preds = %14, %9
  %20 = bitcast %struct.Pair* %3 to i64*
  %21 = load i64, i64* %20, align 4
  ret i64 %21
}

; Function Attrs: mustprogress noinline norecurse nounwind optnone uwtable
define dso_local noundef i32 @main() #1 {
  %1 = alloca i32, align 4
  %2 = alloca %struct.Pair, align 4
  store i32 0, i32* %1, align 4
  %3 = call i64 @_Z1fjj(i32 noundef 9, i32 noundef 2)
  %4 = bitcast %struct.Pair* %2 to i64*
  store i64 %3, i64* %4, align 4
  %5 = getelementptr inbounds %struct.Pair, %struct.Pair* %2, i32 0, i32 0
  %6 = load i32, i32* %5, align 4
  %7 = getelementptr inbounds %struct.Pair, %struct.Pair* %2, i32 0, i32 1
  %8 = load i32, i32* %7, align 4
  %9 = add i32 %6, %8
  ret i32 %9
}

attributes #0 = { mustprogress noinline nounwind optnone uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { mustprogress noinline norecurse nounwind optnone uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }

!llvm.module.flags = !{!0, !1, !2, !3, !4}
!llvm.ident = !{!5}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 7, !"PIC Level", i32 2}
!2 = !{i32 7, !"PIE Level", i32 2}
!3 = !{i32 7, !"uwtable", i32 1}
!4 = !{i32 7, !"frame-pointer", i32 2}
!5 = !{!"Ubuntu clang version 14.0.0-1ubuntu1.1"}
