; ModuleID = '/mnt/d/ljd/vibe coding/asm-explain/tests/fixtures/bulk/src/i_bitfield_long.cpp'
source_filename = "/mnt/d/ljd/vibe coding/asm-explain/tests/fixtures/bulk/src/i_bitfield_long.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

%struct.Flags = type { i16, [2 x i8] }

@__const.main.fl = private unnamed_addr constant { i8, i8, [2 x i8] } { i8 77, i8 17, [2 x i8] undef }, align 4

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define dso_local noundef i64 @_Z1f5Flags(i32 %0) #0 {
  %2 = alloca %struct.Flags, align 4
  %3 = bitcast %struct.Flags* %2 to i32*
  store i32 %0, i32* %3, align 4
  %4 = bitcast %struct.Flags* %2 to i16*
  %5 = load i16, i16* %4, align 4
  %6 = and i16 %5, 7
  %7 = zext i16 %6 to i32
  %8 = shl i32 %7, 8
  %9 = bitcast %struct.Flags* %2 to i16*
  %10 = load i16, i16* %9, align 4
  %11 = lshr i16 %10, 3
  %12 = and i16 %11, 31
  %13 = zext i16 %12 to i32
  %14 = shl i32 %13, 3
  %15 = add nsw i32 %8, %14
  %16 = bitcast %struct.Flags* %2 to i16*
  %17 = load i16, i16* %16, align 4
  %18 = lshr i16 %17, 8
  %19 = zext i16 %18 to i32
  %20 = add nsw i32 %15, %19
  %21 = sext i32 %20 to i64
  ret i64 %21
}

; Function Attrs: mustprogress noinline norecurse nounwind optnone uwtable
define dso_local noundef i32 @main() #1 {
  %1 = alloca i32, align 4
  %2 = alloca %struct.Flags, align 4
  %3 = alloca %struct.Flags, align 4
  store i32 0, i32* %1, align 4
  %4 = bitcast %struct.Flags* %2 to i8*
  call void @llvm.memcpy.p0i8.p0i8.i64(i8* align 4 %4, i8* align 4 getelementptr inbounds ({ i8, i8, [2 x i8] }, { i8, i8, [2 x i8] }* @__const.main.fl, i32 0, i32 0), i64 4, i1 false)
  %5 = bitcast %struct.Flags* %3 to i8*
  %6 = bitcast %struct.Flags* %2 to i8*
  call void @llvm.memcpy.p0i8.p0i8.i64(i8* align 4 %5, i8* align 4 %6, i64 4, i1 false)
  %7 = bitcast %struct.Flags* %3 to i32*
  %8 = load i32, i32* %7, align 4
  %9 = call noundef i64 @_Z1f5Flags(i32 %8)
  %10 = trunc i64 %9 to i32
  ret i32 %10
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
