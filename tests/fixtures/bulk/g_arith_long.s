	.file	"g_arith_long.cpp"
	.text
	.p2align 4
	.globl	_Z1fll
	.type	_Z1fll, @function
_Z1fll:
.LFB0:
	.cfi_startproc
	endbr64
	movq	%rsi, %rax
	leaq	(%rdi,%rsi), %rcx
	imulq	%rdi, %rax
	addq	$1, %rdi
	cqto
	idivq	%rdi
	subq	%rax, %rcx
	movq	%rcx, %rax
	ret
	.cfi_endproc
.LFE0:
	.size	_Z1fll, .-_Z1fll
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB1:
	.cfi_startproc
	endbr64
	movl	$12, %eax
	ret
	.cfi_endproc
.LFE1:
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
