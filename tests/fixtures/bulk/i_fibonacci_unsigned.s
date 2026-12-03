	.file	"i_fibonacci_unsigned.cpp"
	.text
	.p2align 4
	.globl	_Z1fj
	.type	_Z1fj, @function
_Z1fj:
.LFB0:
	.cfi_startproc
	endbr64
	testl	%edi, %edi
	je	.L4
	xorl	%edx, %edx
	movl	$1, %eax
	xorl	%ecx, %ecx
	.p2align 4,,10
	.p2align 3
.L3:
	movl	%eax, %r8d
	addl	$1, %edx
	addl	%ecx, %eax
	movl	%r8d, %ecx
	cmpl	%edx, %edi
	jne	.L3
	movl	%r8d, %eax
	ret
	.p2align 4,,10
	.p2align 3
.L4:
	xorl	%r8d, %r8d
	movl	%r8d, %eax
	ret
	.cfi_endproc
.LFE0:
	.size	_Z1fj, .-_Z1fj
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB1:
	.cfi_startproc
	endbr64
	movl	$20, %edx
	movl	$1, %eax
	xorl	%r8d, %r8d
	.p2align 4,,10
	.p2align 3
.L8:
	movl	%eax, %ecx
	addl	%r8d, %eax
	movl	%ecx, %r8d
	subl	$1, %edx
	jne	.L8
	movl	%ecx, %eax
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
