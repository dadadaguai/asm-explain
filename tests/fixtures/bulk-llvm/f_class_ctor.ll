; ModuleID = '/mnt/d/ljd/vibe coding/asm-explain/tests/fixtures/bulk/src/f_class_ctor.cpp'
source_filename = "/mnt/d/ljd/vibe coding/asm-explain/tests/fixtures/bulk/src/f_class_ctor.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

%class.Counter = type { i32 }

$_ZN7CounterC2Ei = comdat any

$_ZN7Counter3addEi = comdat any

$_ZNK7Counter3getEv = comdat any

; Function Attrs: mustprogress noinline norecurse optnone uwtable
define dso_local noundef i32 @main() #0 {
  %1 = alloca i32, align 4
  %2 = alloca %class.Counter, align 4
  store i32 0, i32* %1, align 4
  call void @_ZN7CounterC2Ei(%class.Counter* noundef nonnull align 4 dereferenceable(4) %2, i32 noundef 0)
  %3 = call noundef nonnull align 4 dereferenceable(4) %class.Counter* @_ZN7Counter3addEi(%class.Counter* noundef nonnull align 4 dereferenceable(4) %2, i32 noundef 1)
  %4 = call noundef nonnull align 4 dereferenceable(4) %class.Counter* @_ZN7Counter3addEi(%class.Counter* noundef nonnull align 4 dereferenceable(4) %3, i32 noundef 2)
  %5 = call noundef nonnull align 4 dereferenceable(4) %class.Counter* @_ZN7Counter3addEi(%class.Counter* noundef nonnull align 4 dereferenceable(4) %4, i32 noundef 3)
  %6 = call noundef i32 @_ZNK7Counter3getEv(%class.Counter* noundef nonnull align 4 dereferenceable(4) %2)
  ret i32 %6
}

; Function Attrs: noinline nounwind optnone uwtable
define linkonce_odr dso_local void @_ZN7CounterC2Ei(%class.Counter* noundef nonnull align 4 dereferenceable(4) %0, i32 noundef %1) unnamed_addr #1 comdat align 2 {
  %3 = alloca %class.Counter*, align 8
  %4 = alloca i32, align 4
  store %class.Counter* %0, %class.Counter** %3, align 8
  store i32 %1, i32* %4, align 4
  %5 = load %class.Counter*, %class.Counter** %3, align 8
  %6 = getelementptr inbounds %class.Counter, %class.Counter* %5, i32 0, i32 0
  %7 = load i32, i32* %4, align 4
  store i32 %7, i32* %6, align 4
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr dso_local noundef nonnull align 4 dereferenceable(4) %class.Counter* @_ZN7Counter3addEi(%class.Counter* noundef nonnull align 4 dereferenceable(4) %0, i32 noundef %1) #2 comdat align 2 {
  %3 = alloca %class.Counter*, align 8
  %4 = alloca i32, align 4
  store %class.Counter* %0, %class.Counter** %3, align 8
  store i32 %1, i32* %4, align 4
  %5 = load %class.Counter*, %class.Counter** %3, align 8
  %6 = load i32, i32* %4, align 4
  %7 = getelementptr inbounds %class.Counter, %class.Counter* %5, i32 0, i32 0
  %8 = load i32, i32* %7, align 4
  %9 = add nsw i32 %8, %6
  store i32 %9, i32* %7, align 4
  ret %class.Counter* %5
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr dso_local noundef i32 @_ZNK7Counter3getEv(%class.Counter* noundef nonnull align 4 dereferenceable(4) %0) #2 comdat align 2 {
  %2 = alloca %class.Counter*, align 8
  store %class.Counter* %0, %class.Counter** %2, align 8
  %3 = load %class.Counter*, %class.Counter** %2, align 8
  %4 = getelementptr inbounds %class.Counter, %class.Counter* %3, i32 0, i32 0
  %5 = load i32, i32* %4, align 4
  ret i32 %5
}

attributes #0 = { mustprogress noinline norecurse optnone uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { noinline nounwind optnone uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #2 = { mustprogress noinline nounwind optnone uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }

!llvm.module.flags = !{!0, !1, !2, !3, !4}
!llvm.ident = !{!5}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 7, !"PIC Level", i32 2}
!2 = !{i32 7, !"PIE Level", i32 2}
!3 = !{i32 7, !"uwtable", i32 1}
!4 = !{i32 7, !"frame-pointer", i32 2}
!5 = !{!"Ubuntu clang version 14.0.0-1ubuntu1.1"}
