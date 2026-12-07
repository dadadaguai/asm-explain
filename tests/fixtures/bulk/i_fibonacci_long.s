	.file	"i_fibonacci_long.cpp"
	.text
	.p2align 4
	.globl	_Z1fl
	.type	_Z1fl, @function
_Z1fl:
.LFB0:
	.cfi_startproc
	endbr64
	testq	%rdi, %rdi
	jle	.L4
	xorl	%edx, %edx
	movl	$1, %eax
	xorl	%ecx, %ecx
	.p2align 4,,10
	.p2align 3
.L3:
	movq	%rax, %r8
	addq	$1, %rdx
	addq	%rcx, %rax
	movq	%r8, %rcx
	cmpq	%rdx, %rdi
	jne	.L3
	movq	%r8, %rax
	ret
	.p2align 4,,10
	.p2align 3
.L4:
	xorl	%r8d, %r8d
	movq	%r8, %rax
	ret
	.cfi_endproc
.LFE0:
	.size	_Z1fl, .-_Z1fl
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB1:
	.cfi_startproc
	endbr64
	movl	$20, %ecx
	movl	$1, %edx
	xorl	%eax, %eax
	.p2align 4,,10
	.p2align 3
.L8:
	movq	%rdx, %rsi
	addq	%rax, %rdx
	movq	%rsi, %rax
	subq	$1, %rcx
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
