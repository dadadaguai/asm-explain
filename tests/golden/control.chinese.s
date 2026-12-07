	.file	"control.cpp"           # asm-explain: 记录源文件名（.file）
	.text                           # asm-explain: 切换到代码段（.text）
	.globl	_Z8classifyi            # asm-explain: 导出全局符号 _Z8classifyi，链接器据此找入口（.globl）
	.type	_Z8classifyi, @function # asm-explain: 声明符号类型（.type）
_Z8classifyi:
.LFB0:
	.cfi_startproc                  # asm-explain: 调用帧/调试信息指令（CFI），不影响程序逻辑
	endbr64                         # asm-explain: 间接分支追踪标记（ENDBR64，CET）
	pushq	%rbp                    # asm-explain: 将寄存器 rbp（64 位） 压入栈顶（PUSH）
	.cfi_def_cfa_offset 16          # asm-explain: 调用帧/调试信息指令（CFI），不影响程序逻辑
	.cfi_offset 6, -16              # asm-explain: 调用帧/调试信息指令（CFI），不影响程序逻辑
	movq	%rsp, %rbp              # asm-explain: 函数序言：建立栈帧（寄存器 rsp（64 位） → 寄存器 rbp（64 位））
	.cfi_def_cfa_register 6         # asm-explain: 调用帧/调试信息指令（CFI），不影响程序逻辑
	movl	%edi, -4(%rbp)          # asm-explain: 把寄存器 edi（32 位） 复制到内存 [rbp - 4]（MOV）
	cmpl	$0, -4(%rbp)            # asm-explain: 比较内存 [rbp - 4]与立即数 0（计算内存 [rbp - 4]-立即数 0），仅影响标志位（CMP）
	jle	.L2                     # asm-explain: 有符号小于等于则跳转（JLE）：.L2
	movl	$1, %eax                # asm-explain: 把立即数 1 复制到寄存器 eax（32 位）（MOV）
	jmp	.L3                     # asm-explain: 无条件跳转到 .L3（JMP）
.L2:
	cmpl	$0, -4(%rbp)            # asm-explain: 比较内存 [rbp - 4]与立即数 0（计算内存 [rbp - 4]-立即数 0），仅影响标志位（CMP）
	jns	.L4                     # asm-explain: 符号位为 0（非负）则跳转（JNS）：.L4
	movl	$-1, %eax               # asm-explain: 把立即数 -1 复制到寄存器 eax（32 位）（MOV）
	jmp	.L3                     # asm-explain: 无条件跳转到 .L3（JMP）
.L4:
	movl	$0, %eax                # asm-explain: 把立即数 0 复制到寄存器 eax（32 位）（MOV）
.L3:
	popq	%rbp                    # asm-explain: 从栈顶弹出到寄存器 rbp（64 位）（POP）
	.cfi_def_cfa 7, 8               # asm-explain: 调用帧/调试信息指令（CFI），不影响程序逻辑
	ret                             # asm-explain: 函数尾声：恢复栈帧并返回
	.cfi_endproc                    # asm-explain: 调用帧/调试信息指令（CFI），不影响程序逻辑
.LFE0:
	.size	_Z8classifyi, .-_Z8classifyi  # asm-explain: 声明符号大小（.size）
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
	movl	$0, -8(%rbp)            # asm-explain: 把立即数 0 复制到内存 [rbp - 8]（MOV）
	movl	$0, -4(%rbp)            # asm-explain: 把立即数 0 复制到内存 [rbp - 4]（MOV）
	jmp	.L6                     # asm-explain: 无条件跳转到 .L6（JMP）
.L8:
	movl	-4(%rbp), %eax          # asm-explain: 把内存 [rbp - 4] 复制到寄存器 eax（32 位）（MOV）
	andl	$1, %eax                # asm-explain: 寄存器 eax（32 位） = 寄存器 eax（32 位） & 立即数 1（按位与）
	testl	%eax, %eax              # asm-explain: 计算寄存器 eax（32 位）与寄存器 eax（32 位）的按位与，仅影响标志位（TEST）
	jne	.L7                     # asm-explain: 不相等则跳转（JNE，ZF=0）：.L7
	movl	-4(%rbp), %eax          # asm-explain: 把内存 [rbp - 4] 复制到寄存器 eax（32 位）（MOV）
	addl	%eax, -8(%rbp)          # asm-explain: 内存 [rbp - 8] = 内存 [rbp - 8] + 寄存器 eax（32 位）（加法）
.L7:
	addl	$1, -4(%rbp)            # asm-explain: 内存 [rbp - 4] = 内存 [rbp - 4] + 立即数 1（加法）
.L6:
	cmpl	$9, -4(%rbp)            # asm-explain: 比较内存 [rbp - 4]与立即数 9（计算内存 [rbp - 4]-立即数 9），仅影响标志位（CMP）
	jle	.L8                     # asm-explain: 有符号小于等于则跳转（JLE）：.L8
	movl	-8(%rbp), %eax          # asm-explain: 把内存 [rbp - 8] 复制到寄存器 eax（32 位）（MOV）
	movl	%eax, %edi              # asm-explain: 把寄存器 eax（32 位） 复制到寄存器 edi（32 位）（MOV）
	call	_Z8classifyi            # asm-explain: 调用函数 _Z8classifyi（CALL）
	nop                             # asm-explain: 空操作（NOP）
	leave                           # asm-explain: 恢复栈帧（LEAVE：RSP 指向 RBP，再弹出 RBP）
	.cfi_def_cfa 7, 8               # asm-explain: 调用帧/调试信息指令（CFI），不影响程序逻辑
	ret                             # asm-explain: 函数尾声：恢复栈帧并返回
	.cfi_endproc                    # asm-explain: 调用帧/调试信息指令（CFI），不影响程序逻辑
.LFE1:
	.size	main, .-main            # asm-explain: 声明符号大小（.size）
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
