; ModuleID = 'h_misc.c'
source_filename = "h_misc.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

define float @neg(float %0) {
entry:
  %1 = fneg float %0
  ret float %1
}

define i32 @frz(i32 %0) {
entry:
  %1 = freeze i32 %0
  ret i32 %1
}

define i32 @va(i8** %0) {
entry:
  %1 = va_arg i8** %0, i32
  ret i32 %1
}
