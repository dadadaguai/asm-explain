	.file	"control.cpp"           # asm-explain: 记录源文件名（.file）
	.text                           # 切换到代码段（.text）
	.globl	_Z8classifyi            # 声明全局符号 _Z8classifyi，使其对链接器可见（.globl）
	.type	_Z8classifyi, @function # 声明符号类型（.type）
_Z8classifyi:
.LFB0:
	.cfi_startproc                  # 调用帧/调试信息指令（CFI），不影响程序逻辑
	endbr64                         # 间接分支追踪标记（ENDBR64，CET）
	pushq	%rbp                    # 将寄存器 rbp（64 位） 压入栈顶（PUSH）
	.cfi_def_cfa_offset 16          # 调用帧/调试信息指令（CFI），不影响程序逻辑
	.cfi_offset 6, -16              # 调用帧/调试信息指令（CFI），不影响程序逻辑
	movq	%rsp, %rbp              # 函数序言：建立栈帧（寄存器 rsp（64 位） → 寄存器 rbp（64 位））
	.cfi_def_cfa_register 6         # 调用帧/调试信息指令（CFI），不影响程序逻辑
	movl	%edi, -4(%rbp)          # 把寄存器 edi（32 位） 存储到地址 [rbp - 4]（MOV，存储）
	cmpl	$0, -4(%rbp)            # 比较内存 [rbp - 4]与立即数 0（计算内存 [rbp - 4]-立即数 0），仅影响标志位（CMP）
	jle	.L2                     # 有符号小于等于则跳转（JLE）：.L2
	movl	$1, %eax                # 把立即数 1 复制到寄存器 eax（32 位）（MOV）
	jmp	.L3                     # 无条件跳转到 .L3（JMP）
.L2:
	cmpl	$0, -4(%rbp)            # 比较内存 [rbp - 4]与立即数 0（计算内存 [rbp - 4]-立即数 0），仅影响标志位（CMP）
	jns	.L4                     # 符号位为 0（非负）则跳转（JNS）：.L4
	movl	$-1, %eax               # 把立即数 -1 复制到寄存器 eax（32 位）（MOV）
	jmp	.L3                     # 无条件跳转到 .L3（JMP）
.L4:
	movl	$0, %eax                # 把立即数 0 复制到寄存器 eax（32 位）（MOV）
.L3:
	popq	%rbp                    # 从栈顶弹出到寄存器 rbp（64 位）（POP）
	.cfi_def_cfa 7, 8               # 调用帧/调试信息指令（CFI），不影响程序逻辑
	ret                             # 函数尾声：恢复栈帧并返回
	.cfi_endproc                    # 调用帧/调试信息指令（CFI），不影响程序逻辑
.LFE0:
	.size	_Z8classifyi, .-_Z8classifyi  # 声明符号大小（.size）
	.globl	main                    # 声明全局符号 main，使其对链接器可见（.globl）
	.type	main, @function         # 声明符号类型（.type）
main:
.LFB1:
	.cfi_startproc                  # 调用帧/调试信息指令（CFI），不影响程序逻辑
	endbr64                         # 间接分支追踪标记（ENDBR64，CET）
	pushq	%rbp                    # 将寄存器 rbp（64 位） 压入栈顶（PUSH）
	.cfi_def_cfa_offset 16          # 调用帧/调试信息指令（CFI），不影响程序逻辑
	.cfi_offset 6, -16              # 调用帧/调试信息指令（CFI），不影响程序逻辑
	movq	%rsp, %rbp              # 函数序言：建立栈帧（寄存器 rsp（64 位） → 寄存器 rbp（64 位））
	.cfi_def_cfa_register 6         # 调用帧/调试信息指令（CFI），不影响程序逻辑
	subq	$16, %rsp               # 寄存器 rsp（64 位） = 寄存器 rsp（64 位） - 立即数 16（减法）
	movl	$0, -8(%rbp)            # 把立即数 0 存储到地址 [rbp - 8]（MOV，存储）
	movl	$0, -4(%rbp)            # 把立即数 0 存储到地址 [rbp - 4]（MOV，存储）
	jmp	.L6                     # 无条件跳转到 .L6（JMP）
.L8:
	movl	-4(%rbp), %eax          # 从地址 [rbp - 4] 读取值，存入寄存器 eax（32 位）（MOV，加载）
	andl	$1, %eax                # 寄存器 eax（32 位） = 寄存器 eax（32 位） & 立即数 1（按位与）
	testl	%eax, %eax              # 计算寄存器 eax（32 位）与寄存器 eax（32 位）的按位与，仅影响标志位（TEST）
	jne	.L7                     # 不相等则跳转（JNE，ZF=0）：.L7
	movl	-4(%rbp), %eax          # 从地址 [rbp - 4] 读取值，存入寄存器 eax（32 位）（MOV，加载）
	addl	%eax, -8(%rbp)          # 内存 [rbp - 8] = 内存 [rbp - 8] + 寄存器 eax（32 位）（加法）
.L7:
	addl	$1, -4(%rbp)            # 内存 [rbp - 4] = 内存 [rbp - 4] + 立即数 1（加法）
.L6:
	cmpl	$9, -4(%rbp)            # 比较内存 [rbp - 4]与立即数 9（计算内存 [rbp - 4]-立即数 9），仅影响标志位（CMP）
	jle	.L8                     # 有符号小于等于则跳转（JLE）：.L8
	movl	-8(%rbp), %eax          # 从地址 [rbp - 8] 读取值，存入寄存器 eax（32 位）（MOV，加载）
	movl	%eax, %edi              # 把寄存器 eax（32 位） 复制到寄存器 edi（32 位）（MOV）
	call	_Z8classifyi            # 调用函数 _Z8classifyi（CALL）
	nop                             # 空操作（NOP）
	leave                           # 恢复栈帧（LEAVE：RSP 指向 RBP，再弹出 RBP）
	.cfi_def_cfa 7, 8               # 调用帧/调试信息指令（CFI），不影响程序逻辑
	ret                             # 函数尾声：恢复栈帧并返回
	.cfi_endproc                    # 调用帧/调试信息指令（CFI），不影响程序逻辑
.LFE1:
	.size	main, .-main            # 声明符号大小（.size）
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"  # 记录编译器版本标识（.ident）
	.section	.note.GNU-stack,"",@progbits  # 切换到指定段（.note.GNU-stack）
	.section	.note.gnu.property,"a"  # 切换到指定段（.note.gnu.property）
	.align 8                        # 对齐到指定字节边界（.align）
	.long	1f - 0f                 # 定义 32 位整数数据（.long）
	.long	4f - 1f                 # 定义 32 位整数数据（.long）
	.long	5                       # 定义 32 位整数数据（.long）
0:
	.string	"GNU"                   # 定义字符串字节序列（.string）
1:
	.align 8                        # 对齐到指定字节边界（.align）
	.long	0xc0000002              # 定义 32 位整数数据（.long）
	.long	3f - 2f                 # 定义 32 位整数数据（.long）
2:
	.long	0x3                     # 定义 32 位整数数据（.long）
3:
	.align 8                        # 对齐到指定字节边界（.align）
4:
