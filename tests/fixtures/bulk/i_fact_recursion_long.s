	.file	"i_fact_recursion_long.cpp"
	.text
	.p2align 4
	.globl	_Z4factl
	.type	_Z4factl, @function
_Z4factl:
.LFB0:
	.cfi_startproc
	endbr64
	movl	$1, %eax
	cmpq	$1, %rdi
	jle	.L4
	.p2align 4,,10
	.p2align 3
.L3:
	movq	%rdi, %rdx
	subq	$1, %rdi
	imulq	%rdx, %rax
	cmpq	$1, %rdi
	jne	.L3
	ret
	.p2align 4,,10
	.p2align 3
.L4:
	ret
	.cfi_endproc
.LFE0:
	.size	_Z4factl, .-_Z4factl
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB1:
	.cfi_startproc
	endbr64
	movl	$1, %eax
	movl	$10, %edx
	.p2align 4,,10
	.p2align 3
.L8:
	movq	%rdx, %rcx
	subq	$1, %rdx
	imulq	%rcx, %rax
	cmpq	$1, %rdx
	jne	.L8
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
