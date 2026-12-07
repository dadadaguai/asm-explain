	.file	"float.cpp"             # asm-explain: 记录源文件名（.file）
	.text                           # asm-explain: 切换到代码段（.text）
	.globl	_Z5scaled               # asm-explain: 导出全局符号 _Z5scaled，链接器据此找入口（.globl）
	.type	_Z5scaled, @function    # asm-explain: 声明符号类型（.type）
_Z5scaled:
.LFB0:
	.cfi_startproc                  # asm-explain: 调用帧/调试信息指令（CFI），不影响程序逻辑
	endbr64                         # asm-explain: 间接分支追踪标记（ENDBR64，CET）
	pushq	%rbp                    # asm-explain: 将寄存器 rbp（64 位） 压入栈顶（PUSH）
	.cfi_def_cfa_offset 16          # asm-explain: 调用帧/调试信息指令（CFI），不影响程序逻辑
	.cfi_offset 6, -16              # asm-explain: 调用帧/调试信息指令（CFI），不影响程序逻辑
	movq	%rsp, %rbp              # asm-explain: 函数序言：建立栈帧（寄存器 rsp（64 位） → 寄存器 rbp（64 位））
	.cfi_def_cfa_register 6         # asm-explain: 调用帧/调试信息指令（CFI），不影响程序逻辑
	movsd	%xmm0, -8(%rbp)         # asm-explain: 内存 [rbp - 8] = 寄存器 xmm0（128 位）（MOVSD 双精度浮点传送）
	movsd	-8(%rbp), %xmm1         # asm-explain: 寄存器 xmm1（128 位） = 内存 [rbp - 8]（MOVSD 双精度浮点传送）
	movsd	.LC0(%rip), %xmm0       # asm-explain: 寄存器 xmm0（128 位） = 内存 [rip + .LC0]（MOVSD 双精度浮点传送）
	mulsd	%xmm0, %xmm1            # asm-explain: 寄存器 xmm1（128 位） = 寄存器 xmm1（128 位） × 寄存器 xmm0（128 位）（双精度浮点乘法）
	movsd	.LC1(%rip), %xmm0       # asm-explain: 寄存器 xmm0（128 位） = 内存 [rip + .LC1]（MOVSD 双精度浮点传送）
	addsd	%xmm1, %xmm0            # asm-explain: 寄存器 xmm0（128 位） = 寄存器 xmm0（128 位） + 寄存器 xmm1（128 位）（双精度浮点加法）
	movq	%xmm0, %rax             # asm-explain: 把寄存器 xmm0（128 位） 复制到寄存器 rax（64 位）（MOV）
	movq	%rax, %xmm0             # asm-explain: 把寄存器 rax（64 位） 复制到寄存器 xmm0（128 位）（MOV）
	popq	%rbp                    # asm-explain: 从栈顶弹出到寄存器 rbp（64 位）（POP）
	.cfi_def_cfa 7, 8               # asm-explain: 调用帧/调试信息指令（CFI），不影响程序逻辑
	ret                             # asm-explain: 函数尾声：恢复栈帧并返回
	.cfi_endproc                    # asm-explain: 调用帧/调试信息指令（CFI），不影响程序逻辑
.LFE0:
	.size	_Z5scaled, .-_Z5scaled  # asm-explain: 声明符号大小（.size）
	.globl	main                    # asm-explain: 导出全局符号 main，链接器据此找入口（.globl）
	.type	main, @function         # asm-explain: 声明符号类型（.type）
main:
.LFB1:
	.cfi_startproc                  # asm-explain: 调用帧/调试信息指令（CFI），不影响程序逻辑
	endbr64                         # asm-explain: 间接分支追踪标记（ENDBR64，CET）
	pushq	%rbp                    # asm-explain: 将寄存器 rbp（64 位） 压入栈顶（PUSH）
	.cfi_def_cfa_offset 16          # asm-explain: 调用帧/调试信息指令（CFI），不影响程序逻辑
	.cfi_offset 6, -16              # asm-explain: 调用帧/调试信息指令（CFI），不影响程序逻辑
	movq	%rsp, %rbp              # asm-explain: 函数序言：建立栈帧（寄存器 rsp（64 位） → 寄存器 rbp（64 位））
	.cfi_def_cfa_register 6         # asm-explain: 调用帧/调试信息指令（CFI），不影响程序逻辑
	subq	$16, %rsp               # asm-explain: 寄存器 rsp（64 位） = 寄存器 rsp（64 位） - 立即数 16（减法）
	movsd	.LC2(%rip), %xmm0       # asm-explain: 寄存器 xmm0（128 位） = 内存 [rip + .LC2]（MOVSD 双精度浮点传送）
	movsd	%xmm0, -8(%rbp)         # asm-explain: 内存 [rbp - 8] = 寄存器 xmm0（128 位）（MOVSD 双精度浮点传送）
	movq	-8(%rbp), %rax          # asm-explain: 把内存 [rbp - 8] 复制到寄存器 rax（64 位）（MOV）
	movq	%rax, %xmm0             # asm-explain: 把寄存器 rax（64 位） 复制到寄存器 xmm0（128 位）（MOV）
	call	_Z5scaled               # asm-explain: 调用函数 _Z5scaled（CALL）
	cvttsd2sil	%xmm0, %eax     # asm-explain: 寄存器 eax（32 位） = 双精度截断转整数(寄存器 xmm0（128 位）)（CVTTSD2SI）
	leave                           # asm-explain: 恢复栈帧（LEAVE：RSP 指向 RBP，再弹出 RBP）
	.cfi_def_cfa 7, 8               # asm-explain: 调用帧/调试信息指令（CFI），不影响程序逻辑
	ret                             # asm-explain: 函数尾声：恢复栈帧并返回
	.cfi_endproc                    # asm-explain: 调用帧/调试信息指令（CFI），不影响程序逻辑
.LFE1:
	.size	main, .-main            # asm-explain: 声明符号大小（.size）
	.section	.rodata         # asm-explain: 切换到只读数据段
	.align 8                        # asm-explain: 对齐到指定字节边界（.align）
.LC0:
	.long	0                       # asm-explain: 定义 32 位整数数据（.long）
	.long	1073217536              # asm-explain: 定义 32 位整数数据（.long）
	.align 8                        # asm-explain: 对齐到指定字节边界（.align）
.LC1:
	.long	0                       # asm-explain: 定义 32 位整数数据（.long）
	.long	1071644672              # asm-explain: 定义 32 位整数数据（.long）
	.align 8                        # asm-explain: 对齐到指定字节边界（.align）
.LC2:
	.long	0                       # asm-explain: 定义 32 位整数数据（.long）
	.long	1074003968              # asm-explain: 定义 32 位整数数据（.long）
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"  # asm-explain: 记录编译器版本标识（.ident）
	.section	.note.GNU-stack,"",@progbits  # asm-explain: 切换到指定段（.note.GNU-stack）
	.section	.note.gnu.property,"a"  # asm-explain: 切换到指定段（.note.gnu.property）
	.align 8                        # asm-explain: 对齐到指定字节边界（.align）
	.long	1f - 0f                 # asm-explain: 定义 32 位整数数据（.long）
	.long	4f - 1f                 # asm-explain: 定义 32 位整数数据（.long）
	.long	5                       # asm-explain: 定义 32 位整数数据（.long）
0:
	.string	"GNU"                   # asm-explain: 定义字符串字节序列（.string）
1:
	.align 8                        # asm-explain: 对齐到指定字节边界（.align）
	.long	0xc0000002              # asm-explain: 定义 32 位整数数据（.long）
	.long	3f - 2f                 # asm-explain: 定义 32 位整数数据（.long）
2:
	.long	0x3                     # asm-explain: 定义 32 位整数数据（.long）
3:
	.align 8                        # asm-explain: 对齐到指定字节边界（.align）
4:
