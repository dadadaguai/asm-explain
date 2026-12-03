	.file	"i_count_bits_long.cpp"
	.text
	.p2align 4
	.globl	_Z1fl
	.type	_Z1fl, @function
_Z1fl:
.LFB0:
	.cfi_startproc
	endbr64
	xorl	%ecx, %ecx
	xorl	%r8d, %r8d
	.p2align 4,,10
	.p2align 3
.L2:
	movq	%rdi, %rax
	sarq	%cl, %rax
	addl	$1, %ecx
	andl	$1, %eax
	addl	%eax, %r8d
	cmpl	$64, %ecx
	jne	.L2
	movl	%r8d, %eax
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
	xorl	%r8d, %r8d
	xorl	%ecx, %ecx
	movl	$21930, %edx
	.p2align 4,,10
	.p2align 3
.L6:
	movq	%rdx, %rax
	sarq	%cl, %rax
	addl	$1, %ecx
	andl	$1, %eax
	addl	%eax, %r8d
	cmpl	$64, %ecx
	jne	.L6
	movl	%r8d, %eax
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
