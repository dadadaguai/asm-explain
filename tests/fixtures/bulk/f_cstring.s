	.file	"f_cstring.cpp"
	.text
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB27:
	.cfi_startproc
	endbr64
	subq	$88, %rsp
	.cfi_def_cfa_offset 96
	xorl	%edx, %edx
	pxor	%xmm0, %xmm0
	movq	%fs:40, %rax
	movq	%rax, 72(%rsp)
	movabsq	$478560413032, %rax
	leaq	32(%rsp), %rsi
	movq	%rsp, %rdi
	movq	%rdx, 8(%rsp)
	movl	$1819043176, 32(%rsp)
	movaps	%xmm0, 16(%rsp)
	movq	%rax, (%rsp)
	movl	$111, %eax
	movw	%ax, 36(%rsp)
	call	strcmp@PLT
	addl	$5, %eax
	movq	72(%rsp), %rdx
	subq	%fs:40, %rdx
	jne	.L5
	addq	$88, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L5:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE27:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
	.section	.note.gnu.property,"a"
	.align 8
	.long	1f - 0f
	.long	4f - 1f
	.long	5
0:
	.string	"GNU"
1:
	.align 8
	.long	0xc0000002
	.long	3f - 2f
2:
	.long	0x3
3:
	.align 8
4:
