; ModuleID = '/mnt/d/ljd/vibe coding/asm-explain/tests/fixtures/bulk/src/g_return_struct_long.cpp'
source_filename = "/mnt/d/ljd/vibe coding/asm-explain/tests/fixtures/bulk/src/g_return_struct_long.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

%struct.Pair = type { i64, i64 }

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define dso_local { i64, i64 } @_Z1fll(i64 noundef %0, i64 noundef %1) #0 {
  %3 = alloca %struct.Pair, align 8
  %4 = alloca i64, align 8
  %5 = alloca i64, align 8
  store i64 %0, i64* %4, align 8
  store i64 %1, i64* %5, align 8
  %6 = load i64, i64* %4, align 8
  %7 = load i64, i64* %5, align 8
  %8 = icmp slt i64 %6, %7
  br i1 %8, label %9, label %14

9:                                                ; preds = %2
  %10 = getelementptr inbounds %struct.Pair, %struct.Pair* %3, i32 0, i32 0
  %11 = load i64, i64* %4, align 8
  store i64 %11, i64* %10, align 8
  %12 = getelementptr inbounds %struct.Pair, %struct.Pair* %3, i32 0, i32 1
  %13 = load i64, i64* %5, align 8
  store i64 %13, i64* %12, align 8
  br label %19

14:                                               ; preds = %2
  %15 = getelementptr inbounds %struct.Pair, %struct.Pair* %3, i32 0, i32 0
  %16 = load i64, i64* %5, align 8
  store i64 %16, i64* %15, align 8
  %17 = getelementptr inbounds %struct.Pair, %struct.Pair* %3, i32 0, i32 1
  %18 = load i64, i64* %4, align 8
  store i64 %18, i64* %17, align 8
  br label %19

19:                                               ; preds = %14, %9
  %20 = bitcast %struct.Pair* %3 to { i64, i64 }*
  %21 = load { i64, i64 }, { i64, i64 }* %20, align 8
  ret { i64, i64 } %21
}

; Function Attrs: mustprogress noinline norecurse nounwind optnone uwtable
define dso_local noundef i32 @main() #1 {
  %1 = alloca i32, align 4
  %2 = alloca %struct.Pair, align 8
  store i32 0, i32* %1, align 4
  %3 = call { i64, i64 } @_Z1fll(i64 noundef 9, i64 noundef 2)
  %4 = bitcast %struct.Pair* %2 to { i64, i64 }*
  %5 = getelementptr inbounds { i64, i64 }, { i64, i64 }* %4, i32 0, i32 0
  %6 = extractvalue { i64, i64 } %3, 0
  store i64 %6, i64* %5, align 8
  %7 = getelementptr inbounds { i64, i64 }, { i64, i64 }* %4, i32 0, i32 1
  %8 = extractvalue { i64, i64 } %3, 1
  store i64 %8, i64* %7, align 8
  %9 = getelementptr inbounds %struct.Pair, %struct.Pair* %2, i32 0, i32 0
  %10 = load i64, i64* %9, align 8
  %11 = getelementptr inbounds %struct.Pair, %struct.Pair* %2, i32 0, i32 1
  %12 = load i64, i64* %11, align 8
  %13 = add nsw i64 %10, %12
  %14 = trunc i64 %13 to i32
  ret i32 %14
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
